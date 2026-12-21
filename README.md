# sfz - 图片水印打码工具 / Image Watermark Tool

[中文](#中文) · [English](#english) · [日本語](#日本語) · [العربية](#العربية) · [Русский](#Русский)

---

## 中文

专门用于给身份证等敏感证件打码的工具，完全基于浏览器本地 API，无任何网络请求。

### 在线使用

https://eloco.github.io/sfz/

### 这个分支（Eloco/sfz）相对上游的改动

- **五语界面**：中文 / English / 日本語 / العربية / Русский，切换按钮在页面右上角；阿拉伯语界面自动切换为 RTL 排版，语言选择会记录在浏览器本地（`localStorage`），下次打开保持上次的选择。
- **阿拉伯语水印方向**：水印文字包含阿拉伯文时，canvas 按 RTL 方向绘制，避免字母顺序错乱。
- **大图保护**：长边超过 3200px 的原图会先等比缩小再绘制，避免手机原图在移动版 Safari 上把内存打爆（打码图案依旧满铺，肉眼看不出差别，但导出图会小一些）。
- **更宽容的格式支持**：文件选择改为 `accept="image/*"`，不再只认 png/jpg/gif；遇到浏览器真解不开的格式（例如 iPhone 的 HEIC）会给出可读提示，而不是静默失败。
- **下载文件名**补上了时分秒之间的分隔符：`2021-03-15 09-53-17.png`（旧版是 `2021-03-15 095317.png`）。
- **HTML 结构修复**：补上 `<body>`，修掉两处重复指向 `#text` 的 `<label for>`；「第三步：点击图片下载」不再是错误绑定的 label。
- 同一张图片可以被重复选择（选错格式后不必刷新页面）。

> 全部逻辑仍在本机浏览器内完成，页面不发起任何网络请求，也没有任何统计或上报。

## English

A tool for watermarking sensitive documents such as ID cards. It runs entirely on browser-local APIs — there are zero network requests.

### Live demo

https://eloco.github.io/sfz/

### Changes in this fork (`Eloco/sfz`) on top of upstream

- **Five-language UI**: Chinese / English / Japanese / Arabic / Russian, switcher in the top-right corner. The Arabic UI flips to RTL layout automatically, and the choice is remembered in `localStorage`.
- **Arabic watermark direction**: when the watermark text contains Arabic script, the canvas draws it RTL so the letters join correctly.
- **Large-image guard**: anything with a side longer than 3200px is downscaled proportionally before drawing, which keeps phone-sized photos from exhausting memory on mobile Safari. The watermark still tiles the whole image; only the exported file gets smaller.
- **More permissive input**: the file picker accepts `image/*` instead of only png/jpg/gif, and formats the browser genuinely cannot decode (e.g. HEIC from an iPhone) produce a readable message instead of failing silently.
- **Download filename** now separates hours/minutes/seconds: `2021-03-15 09-53-17.png` (was `2021-03-15 095317.png`).
- **HTML fixes**: added the missing `<body>`, removed the duplicate `<label for="text">` binding, and the "step 3" line is no longer a mis-bound label.
- The same file can be re-selected without reloading the page.

> Everything still happens inside your browser. The page makes no network requests and contains no analytics or telemetry.

## العربية

أداة لوضع علامة مائية على المستندات الحساسة مثل بطاقة الهوية. تعمل بالكامل عبر واجهات المتصفح المحلية، دون أي طلب عبر الشبكة.

### الاستخدام المباشر

https://eloco.github.io/sfz/

### التغييرات في هذا الفرع (`Eloco/sfz`) مقارنةً بالمشروع الأصلي

- **واجهة بخمس لغات**: الصينية والإنجليزية واليابانية والعربية والروسية، مع زر التبديل في أعلى الصفحة. تتحول الواجهة العربية تلقائيًا إلى التخطيط من اليمين إلى اليسار، ويُحفظ اختيارك محليًا في `localStorage`.
- **اتجاه العلامة المائية العربية**: إذا احتوى النص على حروف عربية، يرسمه العنصر النقطي (canvas) باتجاه من اليمين إلى اليسار لتظهر الحروف متصلة بشكل صحيح.
- **حماية الصور الكبيرة**: تُصغَّر أي صورة يتجاوز طول ضلعها 3200 بكسل بشكل متناسب قبل الرسم، لتجنّب نفاد الذاكرة على سفاري في الأجهزة المحمولة. تبقى العلامة المائية مغطّية للصورة كاملة، لكن الملف المُنزَّل أصغر.
- **دعم أوسع للتنسيقات**: يقبل منتقي الملفات `image/*` بدلًا من png/jpg/gif فقط، وإذا كان التنسيق غير مدعوم فعلًا (مثل HEIC من آيفون) تظهر رسالة واضحة بدل الفشل الصامت.
- **اسم الملف المُنزَّل** يفصل بين الساعات والدقائق والثواني: `2021-03-15 09-53-17.png`.
- **إصلاحات في بنية HTML**: إضافة `<body>` المفقود، وإزالة التكرار في ربط `<label for="text">`، وسطر «الخطوة ٣» لم يعد تسمية مرتبطة بحقل خاطئ.

> كل شيء يحدث داخل متصفحك؛ لا تُرسَل أي بيانات إلى أي خادم، ولا توجد أدوات تتبّع.

## Русский

Инструмент для нанесения водяных знаков на чувствительные документы: удостоверение, водительские права, паспорт. Работает полностью на локальных API браузера — никаких сетевых запросов.

### Демо

https://eloco.github.io/sfz/

### Что изменено в этом форке (`Eloco/sfz`) по сравнению с оригиналом

- **Интерфейс на пяти языках**: китайский, английский, японский, арабский и русский; переключатель в правом верхнем углу. Арабский интерфейс автоматически становится RTL, выбор запоминается в `localStorage`.
- **Направление арабского текста**: если текст водяного знака содержит арабскую графику, canvas рисует его справа налево, чтобы буквы корректно соединялись.
- **Защита от больших изображений**: всё, у чего сторона длиннее 3200 px, предварительно пропорционально уменьшается — так фотография с телефона не исчерпывает память в мобильном Safari. Водяной знак по-прежнему покрывает всё изображение, просто итоговый файл меньше.
- **Более широкий набор форматов**: выбор файла принимает `image/*`, а не только png/jpg/gif; если формат действительно не поддерживается (например, HEIC с iPhone), выводится понятное сообщение вместо молчаливого отказа.
- **Имя скачиваемого файла** теперь разделяет часы, минуты и секунды: `2021-03-15 09-53-17.png`.
- **Исправления HTML**: добавлен пропущенный `<body>`, убрано дублирующее связывание `<label for="text">`, строка «Шаг 3» больше не является ошибочно привязанной меткой.

> Всё выполняется в вашем браузере: данные никуда не отправляются, счётчиков и телеметрии нет.

## 日本語

機密書類（身分証など）にウォーターマークを入れるためのツールです。ブラウザ内の API だけで動作し、通信は一切ありません。

### オンラインで使う

https://eloco.github.io/sfz/

### このフォーク（`Eloco/sfz`）が上流に加えたもの

- **五言語の界面**：中文 / English / 日本語 / العربية / Русский。切り替えボタンはページ右上にあり、アラビア語では自動的に RTL レイアウトになります。選択は `localStorage` に保存され、次回も維持されます。
- **アラビア語のウォーターマーク方向**：ウォーターマークにアラビア文字が含まれる場合、canvas は RTL 方向で描画し、文字の並びが崩れないようにします。
- **大きな画像の保護**：長辺が 3200px を超える画像は描画前に比例縮小します。スマートフォンの原寸写真がモバイル Safari のメモリを食い尽くすのを避けるためです（ウォーターマークは画像全体に敷かれ、書き出しファイルだけが小さくなります）。
- **対応形式を拡大**：ファイル選択は `image/*` を受け付け、png/jpg/gif に限定しません。ブラウザが本当に開けない形式（iPhone の HEIC など）では、黙って失敗せず読めるメッセージを出します。
- **ダウンロードのファイル名**に時分秒の区切りを追加：`2021-03-15 09-53-17.png`（旧版は `2021-03-15 095317.png`）。
- **HTML 構造の修正**：欠けていた `<body>` を補い、`<label for="text">` の重複を削除。「ステップ3」は誤って紐付いたラベルではなくなりました。
- 同じ画像を選び直せます（形式を間違えても再読み込みは不要）。

> 処理はすべてお使いのブラウザ内で完結します。ページは一切の通信を行わず、計測や送信もありません。

---

## 开发 / Development

```bash
pnpm install
pnpm build   # coffee -c -o public src
```

`public/index.html` 中的 `<!-- placeholder -->` 是 CI 注入统计脚本的占位符，请保留。

原始项目 / Upstream: [joyqi/sfz](https://github.com/joyqi/sfz) · License: GPL-3.0
