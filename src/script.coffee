$ = (sel) -> document.querySelector sel

# Largest side kept when the source image is huge. Phones easily produce
# 12MP+ photos; laying them out on a canvas at full size blows up memory on
# mobile Safari, so anything above this is downscaled before drawing.
MAX_SIDE = 3200

# Look up a UI string in the dictionary defined by index.html. The active
# language always lives on <html lang>, so switching language at runtime is
# picked up on the next call without any reload.
t = (key) ->
    lang = document.documentElement.lang or 'zh-CN'
    dict = window.SFZ_I18N or {}
    (dict[lang] or dict['zh-CN'] or {})[key] or ''

# True when the string contains Arabic (or other RTL) characters, so the
# canvas can render the watermark with the right bidi direction.
isRTL = (str) -> /[\u0590-\u08FF\uFB1D-\uFDFF\uFE70-\uFEFF]/.test str

inputItems = ['text', 'color', 'alpha', 'angle', 'space', 'size']
input = {}

image = $ '#image'
graph = $ '#graph'
refresh = $ '#refresh'
autoRefresh = $ '#auto-refresh'
file = null
canvas = null
textCtx = null
redraw = null

dataURItoBlob = (dataURI) ->
    binStr = atob (dataURI.split ',')[1]
    len = binStr.length
    arr = new Uint8Array len

    for i in [0..len - 1]
        arr[i] = binStr.charCodeAt i
    new Blob [arr], type: 'image/png'


generateFileName = ->
    pad = (n) -> if n < 10 then '0' + n else n

    d = new Date
    '' + d.getFullYear() + '-' + (pad d.getMonth() + 1) + '-' + (pad d.getDate()) + ' ' + \
        (pad d.getHours()) + '-' + (pad d.getMinutes()) + '-' + (pad d.getSeconds()) + '.png'


readFile = ->
    return if not file?

    fileReader = new FileReader

    fileReader.onload = ->
        img = new Image

        img.onerror = ->
            alert t 'errDecode'

        img.onload = ->
            scale = Math.min 1, MAX_SIDE / Math.max img.width, img.height

            canvas = document.createElement 'canvas'
            canvas.width = Math.round img.width * scale
            canvas.height = Math.round img.height * scale
            textCtx = null

            ctx = canvas.getContext '2d'
            ctx.drawImage img, 0, 0, canvas.width, canvas.height

            redraw = ->
                ctx.clearRect 0, 0, canvas.width, canvas.height
                ctx.drawImage img, 0, 0, canvas.width, canvas.height

            drawText()

            graph.innerHTML = ''
            graph.appendChild canvas

            canvas.addEventListener 'click', ->
                link = document.createElement 'a'
                link.download = generateFileName()
                imageData = canvas.toDataURL 'image/png'
                blob = dataURItoBlob imageData
                link.href = URL.createObjectURL blob
                graph.appendChild link

                setTimeout ->
                    link.click()
                    graph.removeChild link
                , 100


        img.src = fileReader.result

    fileReader.readAsDataURL file


makeStyle = ->
    match = input.color.value.match /^#?([a-f\d]{2})([a-f\d]{2})([a-f\d]{2})$/i

    'rgba(' + (parseInt match[1], 16) + ',' + (parseInt match[2], 16) + ',' \
         + (parseInt match[3], 16) + ',' + input.alpha.value + ')'


drawText = ->
    return if not canvas?
    textSize = input.size.value * Math.max 15, (Math.min canvas.width, canvas.height) / 25

    if textCtx?
        redraw()
    else
        textCtx = canvas.getContext '2d'

    text = input.text.value
    # Nothing to stamp: the image has already been refreshed above, so just
    # leave an empty canvas instead of looping over an empty string.
    return if not text

    textCtx.save()
    textCtx.translate(canvas.width / 2, canvas.height / 2)
    textCtx.rotate (input.angle.value) * Math.PI / 180

    textCtx.fillStyle = makeStyle()
    textCtx.font = 'bold ' + textSize + 'px -apple-system,"Helvetica Neue",Helvetica,Arial,"PingFang SC","Hiragino Sans GB","WenQuanYi Micro Hei",sans-serif'
    textCtx.direction = if isRTL text then 'rtl' else 'ltr'

    width = (textCtx.measureText text).width
    step = Math.sqrt (Math.pow canvas.width, 2) + (Math.pow canvas.height, 2)
    margin = (textCtx.measureText '啊').width

    x = Math.ceil step / (width + margin)
    y = Math.ceil (step / (input.space.value * textSize)) / 2

    for i in [-x..x]
        for j in [-y..y]
            textCtx.fillText text, (width + margin) * i, input.space.value * textSize * j

    textCtx.restore()
    return


image.addEventListener 'change', ->
    file = @files[0]

    return unless file?

    # Allow picking the same file again after a rejection.
    @value = ''

    if file.type and not /^image\//.test file.type
        return alert t 'errNotImage'

    readFile()


inputItems.forEach (item) ->
    el = $ '#' + item
    input[item] = el

    autoRefresh.addEventListener 'change', ->
        if @checked
            refresh.setAttribute 'disabled', 'disabled'
        else
            refresh.removeAttribute 'disabled'

    el.addEventListener 'input', ->
        drawText() if autoRefresh.checked

    refresh.addEventListener 'click', drawText
