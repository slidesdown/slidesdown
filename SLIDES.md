---
# This is a Slidesdown presentation. Learn about Slidesdown at https://slidesdown.github.io

# Metadata about the presentation:
title: Slidesdown
subject: Showcasing slidesdown
author: Jan Christoph Ebersbach
date: 2023-01-20
keywords: slides slideshow slidesdown presentation presentations markup markdown revealjs fontawesome pdf

# Presentation settings:
# URL to favicon
favicon: /favicon.svg
# Theme, list of supported themes: https://github.com/slidesdown/slidesdown.github.io/tree/main/vendor/reveal.js/dist/theme
theme: white
# URL to JSON file that contains a UnoCSS theme configuration https://unocss.dev/config/theme
# unocss: /unocss.json
# Code highlighting theme, list of supported themes: https://github.com/slidesdown/slidesdown.github.io/tree/main/vendor/highlight.js
highlight-theme: tokyo-night-dark

# Show progress bar
progress: true
# Show controls
controls: true
# Center presentation
center: true
# Create separate pages for fragments
pdfSeparateFragments: false
# Loop the presentation
loop: false
# Controls automatic progression to the next slide
# - 0:      Auto-sliding only happens if the data-autoslide HTML attribute
#           is present on the current slide or fragment
# - 1+:     All slides will progress automatically at the given interval in milliseconds
# - false:  No auto-sliding, even if data-autoslide is present
autoSlide: 0
# Activate the scroll view (disables 3d navigation), see https://revealjs.com/scroll-view/
# view: scroll
# Full list of supported settings:
# - https://revealjs.com/config/
# - https://github.com/hakimel/reveal.js/blob/master/js/config.js
# - https://github.com/slidesdown/slidesdown/blob/main/public/plugin/slidesdown.js#L758
# UnoCSS styling: https://unocss.dev/interactive/ and https://tailwindcss.com/docs
# Icons: https://icones.js.org and https://unocss.dev/presets/icons
---

# <img src="/logo.svg" alt="logo" height="0.8em" style="height: 0.8em; margin: 0" /> Slidesdown<sup><a href="https://github.com/slidesdown/slidesdown"><div class="bg-blue-500 size-6 i-fa6-brands-github"></div></a></sup>

<!-- .slide: data-background-gradient="radial-gradient(#ccfbf1, #ffe4e6)" -->

> Presentations at the speed of Markdown<br /><small>Powered by
> <a href="https://revealjs.com/">reveal.js</a></small>

<!-- .element: class="bg-white/60 backdrop-blur-sm rounded-xl px-6 py-3 shadow-sm" -->

<img
src="https://analytics.41ppl.com/backend/log/noscript?pid=1a0Noy8x1J6H"
alt=""
referrerpolicy="no-referrer-when-downgrade"
/>

<style>
/* Clean pill backdrop so headings remain legible over background images */
h2, h3 {
  border-radius: 0.35em;
  background-color: rgb(255 255 255 / 0.82);
  backdrop-filter: blur(6px);
  padding: 0.15em 0.7em;
  box-shadow: 0 4px 20px rgb(0 0 0 / 0.08);
}
h1, h2, h3 {
  width: fit-content;
  margin: 0 auto 1.75rem auto !important;
}
kbd {
  display: inline-block;
  padding: 0.1em 0.45em;
  font-size: 0.8em;
  font-family: monospace;
  background: rgb(248 250 252);
  border: 1px solid rgb(203 213 225);
  border-radius: 0.3em;
  box-shadow: 0 1px 0 rgb(148 163 184);
}
</style>

## Welcome

<!-- .slide: data-background-image="https://unsplash.com/photos/kfDHPpCQEBQ/download?ixid=M3wxMjA3fDB8MXxzZWFyY2h8MTF8fHNpbXBsZSUyMHBhcGVyfGVufDB8fHx8MTcyMzk5NjQ5OHwy&force=true&w=1920" -->

> Turn a plain [Markdown file](https://slidesdown.github.io/learn.html) into a
> polished presentation in seconds.
>
> Press <kbd>Space</kbd> to advance, or <kbd>Esc</kbd> for slide overview.

<!-- .element: class="bg-white/75 backdrop-blur-sm rounded-xl px-6 py-4 shadow-sm" -->

<!-- generated with
!deno run --allow-read --allow-write https://deno.land/x/remark_format_cli@0.4.0/remark-format.js --maxdepth 2 %
-->

## Agenda

<!-- .slide: data-background-image="https://unsplash.com/photos/p_bcKiZDKyk/download?ixid=M3wxMjA3fDB8MXxzZWFyY2h8MTQwfHxmcmFtZXxlbnwwfHx8fDE3MjM5NzY5Njh8Mg&force=true&w=1920" -->

1. [Introduction](#introduction)
2. [Basics](#basics)
3. [Layouts](#layouts)
4. [Backgrounds](#backgrounds)
5. [Pictures & Icons](#pictures--icons)
6. [Styling](#styling)
7. [Animations](#animations)
8. [Charts](#charts)
9. [Diagrams](#diagrams)
10. [Thank you](#thank-you)

<!-- .element: class="grid grid-cols-2 gap-6 text-left bg-white/80 backdrop-blur-sm rounded-2xl m-0 py-8 pl-24 pr-8 shadow-md" style="column-count: 2;  column-gap: 100px;"  -->

## Introduction

<!-- .slide: data-background-image="https://unsplash.com/photos/1_CMoFsPfso/download?force=true&w=1920" -->

### Why Slidesdown?

- **Zero Setup** — Write Markdown, present immediately
- **Shareable** — [Load public slides](https://slidesdown.github.io/loader.html)
  or embed decks in a URL
- **Offline First** — Local
  [CLI available](https://github.com/slidesdown/slidesdown)
- **Multiplex Mode** — Sync audiences live via a generated URL
- **Design Ready** — PDF export, themes, and UnoCSS utilities
- **Rich Visuals** — Native [Apache ECharts](https://echarts.apache.org/) and
  [Mermaid](https://mermaid.js.org/)

<!-- .element: class="text-3xl space-y-2 bg-white/80 backdrop-blur-sm rounded-2xl p-8 shadow-sm" -->

### Keyboard Shortcuts

<div class="bg-white/85 backdrop-blur-sm rounded-2xl p-6 shadow-sm text-2xl">

| Key                                                  | Action                |
| ---------------------------------------------------- | --------------------- |
| <kbd>Space</kbd> / <kbd>Shift</kbd>+<kbd>Space</kbd> | Next / previous slide |
| <kbd>F</kbd>                                         | Toggle fullscreen     |
| <kbd>S</kbd>                                         | Open speaker notes    |
| <kbd>E</kbd>                                         | Toggle PDF print view |
| <kbd>Esc</kbd>                                       | Slide overview        |
| <kbd>.</kbd>                                         | Pause presentation    |
| <kbd>Alt</kbd>+Click / <kbd>Ctrl</kbd>+Click         | Zoom into slide       |

</div>

notes:

- Speaker notes appear when pressing `s`.
- Great for keeping cues off-screen while presenting.

### Interactive Canvas

<div class="grid grid-cols-2 gap-6 items-center">
  <figure class="bg-white/80 rounded-xl p-3 shadow-sm">
    <img src="./figures/draw.webp" alt="Draw on slides" class="rounded-lg m-auto" />
    <figcaption class="text-xl mt-2">Annotate directly on slides</figcaption>
  </figure>
  <figure class="bg-white/80 rounded-xl p-3 shadow-sm">
    <img src="./figures/blackboard.webp" alt="Open blackboard" class="rounded-lg m-auto" />
    <figcaption class="text-xl mt-2">Switch to a full blackboard</figcaption>
  </figure>
</div>

### Learn More

- [Slidesdown Guide](https://slidesdown.github.io/learn.html)
- [Example Presentations](https://github.com/slidesdown/slidesdown/blob/main/examples)

<!-- .element: class="bg-white/80 backdrop-blur-sm rounded-2xl p-8 shadow-sm" -->

## Basics

<!-- .slide: data-background-image="https://unsplash.com/photos/nDd3dIkkOLo/download?force=true&w=1920" -->

### Slide Structure

<div class="grid grid-cols-2 gap-6 items-center">
<div class="text-left text-2xl space-y-3">

- `##` or `---` creates a **horizontal** slide
- `###` or `|||` creates a **vertical** slide
- `data-visibility="hidden"` hides a slide from the deck

</div>

```markdown
<!-- Horizontal slide -->

---

Content

<!-- Vertical slide -->

||| Content

<!-- Hidden slide -->

### Draft Slide

<!-- .slide: data-visibility="hidden" -->
```

</div>

### Hidden Slide

<!-- .slide: data-visibility="hidden" -->

This slide is hidden during presentation.

### Headings & Text

<div class="grid grid-cols-2 gap-6 items-center">
<div class="text-left text-3xl">
  <h1 class="!m-0 !mb-2">Heading 1</h1>
  <h2 class="!m-0 !mb-2 !bg-transparent !shadow-none !p-0">Heading 2</h2>
  <h3 class="!m-0 !mb-4 !bg-transparent !shadow-none !p-0">Heading 3</h3>
  <p>Regular, <em>italic</em>, <strong>bold</strong>, <u>underlined</u>, and <code>code</code>.</p>
  <blockquote>A famous quote</blockquote>
</div>

```markdown
# Heading 1

## Heading 2

### Heading 3

Regular, _italic_, **bold**,
<u>underlined</u>, and `code`.

> A famous quote
```

</div>

### Lists

<div class="grid grid-cols-2 gap-6 items-center">
<div class="text-left text-2xl">

- Unordered item
  - Nested item
- Second item

1. Ordered item
   1. Nested ordered
2. Second item
   - Mixed nested

</div>

```markdown
- Unordered item
  - Nested item
- Second item

1. Ordered item
   1. Nested ordered
2. Second item
   - Mixed nested
```

</div>

### Links

<div class="grid grid-cols-2 gap-6 items-center">
<div class="flex flex-col items-center gap-4">

[Text link](https://github.com/slidesdown/slidesdown)

<figure>

[![A picture](https://images.unsplash.com/photo-1595503240812-7286dafaddc1?ixlib=rb-1.2.1\&q=80\&fm=jpg\&crop=entropy\&cs=tinysrgb\&w=640) <!-- .element: class="w-36 rounded-lg shadow-md m-auto" -->](https://unsplash.com/photos/x9yfTxHpj5w)

<figcaption class="text-xl mt-1">Image link</figcaption>
</figure>

</div>

```markdown
[Text link](https://github.com/slidesdown/slidesdown)

[![Image link](https://...)](https://...)
```

</div>

### Code & Line Highlighting

<div class="grid grid-cols-2 gap-6 items-center">

```javascript[2]
function hello(msg) {
  alert(`Hello ${msg}`);
}

hello("world!");
```

````markdown
```javascript[2]
function hello(msg) {
  alert(`Hello ${msg}`);
}

hello("world!");
```
````

</div>

### Math Formulas

<div class="grid grid-cols-2 gap-6 items-center">
<div>

$$ \sum\_{n=1}^{\infty}\frac{1}{n^2}=\frac{\pi^2}{6} $$

$$ e^{\pi i}=-1 $$

</div>

```markdown
$$ \sum_{n=1}^{\infty}\frac{1}{n^2}=\frac{\pi^2}{6} $$

$$ e^{\pi i}=-1 $$
```

</div>

### Tables

<div class="grid grid-cols-2 gap-6 items-center">
<div class="text-2xl">

| Column | Alignment |  Value |
| ------ | :-------: | -----: |
| Left   |  Center   | $1,600 |
| Row 2  |  Center   |    $12 |
| Row 3  |  Center   |     $1 |

</div>

```markdown
| Column | Alignment |  Value |
| ------ | :-------: | -----: |
| Left   |  Center   | $1,600 |
| Row 2  |  Center   |    $12 |
| Row 3  |  Center   |     $1 |
```

</div>

## Layouts

<!-- .slide: data-background-image="https://unsplash.com/photos/WaWSbX44KIo/download?ixid=M3wxMjA3fDB8MXxzZWFyY2h8OHx8bGF5b3V0fGVufDB8fHx8MTcyMzk5NDY5OHwy&force=true&w=1920" -->

### Column Grids

<div class="grid grid-cols-2 gap-6 items-center">
<div class="space-y-4 text-xl text-left">
<div class="grid grid-cols-2 gap-3">
  <div class="bg-slate-100 rounded-lg p-3"><strong>Col 1</strong><br />Bread, Milk</div>
  <div class="bg-slate-100 rounded-lg p-3"><strong>Col 2</strong><br />Sleep, Work</div>
</div>
<div class="grid grid-cols-3 gap-3">
  <div class="bg-sky-100 rounded-lg p-3"><strong>1</strong><br />Bread</div>
  <div class="bg-sky-100 rounded-lg p-3"><strong>2</strong><br />Sleep</div>
  <div class="bg-sky-100 rounded-lg p-3"><strong>3</strong><br />Travel</div>
</div>
</div>

```markdown
<div class="grid grid-cols-2 gap-3">
  <div>Col 1</div>
  <div>Col 2</div>
</div>

<div class="grid grid-cols-3 gap-3">
  <div>1</div>
  <div>2</div>
  <div>3</div>
</div>
```

</div>

### Named Grid Areas

<div class="grid grid-cols-2 gap-6 items-center">
<div class="grid gap-3 text-xl text-white [grid-template:_'header_header'_'sidebar_main'_/_40%_60%]">
  <div class="grid-area-[header] bg-emerald-600 rounded-lg p-3">
    <strong>Header</strong> — Shopping: Bread, Milk
  </div>
  <div class="grid-area-[sidebar] bg-sky-600 rounded-lg p-3">
    <strong>Sidebar</strong> — Tasks: Sleep, Work
  </div>
  <div class="grid-area-[main] bg-rose-600 rounded-lg p-3">
    <strong>Main</strong> — Bucket: NYC, Tokyo
  </div>
</div>

```markdown
<div class="grid gap-3 [grid-template:_'header_header'_'sidebar_main'_/_40%_60%]">
  <div class="grid-area-[header] bg-emerald-600">Header</div>
  <div class="grid-area-[sidebar] bg-sky-600">Sidebar</div>
  <div class="grid-area-[main] bg-rose-600">Main</div>
</div>
```

</div>

### Full-Slide Grid

<!-- .element: class="grid-area-[header] bg-sky-600 text-white! rounded-lg before-content-['Heading:_']" -->

<!-- .slide: class="grid! [grid-template:_'aside_main'_'aside_header'_'code_code'] gap-3" -->

<aside class="grid-area-[aside] bg-emerald-600 text-white rounded-lg p-4 text-left text-2xl">

- Aside section

</aside>

<main class="grid-area-[main] bg-rose-600 text-white rounded-lg p-4 text-left text-2xl">

- Main section
- Freely arrange elements across the entire slide

</main>

<div class="grid-area-[code] text-xl">

```markdown
<!-- .element: class="grid-area-[header] bg-sky-600 text-white!" -->
<!-- .slide: class="grid! [grid-template:_'aside_main'_'aside_header'] gap-3" -->

<aside class="grid-area-[aside] bg-emerald-600">Aside</aside>
<main class="grid-area-[main] bg-rose-600">Main</main>
```

</div>

## Backgrounds

<!-- .slide: data-background-image="https://unsplash.com/photos/QMDap1TAu0g/download?ixid=M3wxMjA3fDB8MXxzZWFyY2h8NTh8fHNpbXBsZXxlbnwwfHx8fDE3MjM5MjkxOTh8Mg&force=true&w=1920" -->

### Solid Color

<!-- .slide: data-background-color="#78a5e9" -->

```markdown
<!-- .slide: data-background-color="#78a5e9" -->
```

### Gradient

<!-- .slide: data-background-gradient="linear-gradient(to right, rgb(59, 130, 246), rgb(168, 85, 247), rgb(236, 72, 153))" -->

```markdown
<!-- .slide: data-background-gradient="linear-gradient(to right, rgb(59, 130, 246), rgb(168, 85, 247), rgb(236, 72, 153))" -->
```

Explore gradients at [gradienty.codes](https://gradienty.codes/).

<!-- .element: class="bg-white/75 rounded-lg px-4 py-1 w-fit m-auto text-2xl" -->

### Background Image

<!-- .slide: data-background-image="https://images.unsplash.com/photo-1499892477393-f675706cbe6e?ixlib=rb-1.2.1\&q=80\&fm=jpg\&crop=entropy\&cs=tinysrgb\&w=640" -->

```markdown
<!-- .slide: data-background-image="https://..." -->
```

## Pictures & Icons

<!-- .slide: data-background-image="https://unsplash.com/photos/iCx-ANNHyDo/download?ixid=M3wxMjA3fDB8MXxzZWFyY2h8OHx8cGljdHVyZXN8ZW58MHx8fHwxNzIzOTE2NjYwfDI&force=true&w=1920" -->

### Images & Frames

<div class="grid grid-cols-2 gap-6 items-center">
<div class="grid grid-cols-2 gap-4 items-center">
  <img src="https://images.unsplash.com/photo-1595435934249-5df7ed86e1c0?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=640" alt="tennis" class="rounded-lg" />
  <img src="https://images.unsplash.com/photo-1555983341-918bc5fa8495?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=640" alt="prize" class="r-frame" />
</div>

```markdown
![tennis](https://...)

![prize](https://...)

<!-- .element: class="r-frame" -->
```

</div>

### Lightbox

<div class="grid grid-cols-2 gap-6 items-center">
<div>
  <p class="text-xl mb-2">Click the image to expand</p>
  <img class="h-56 rounded-lg shadow-md m-auto cursor-pointer" src="https://images.unsplash.com/photo-1555983341-918bc5fa8495?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=640" data-preview-image="https://images.unsplash.com/photo-1555983341-918bc5fa8495?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=1920" />
</div>

```markdown
<img
  src="thumb.jpg"
  data-preview-image="full.jpg"
/>
```

</div>

### Embedded Video

<div class="grid grid-cols-2 gap-6 items-center">

<iframe class="w-full aspect-video rounded-lg shadow-md" src="https://www.youtube.com/embed/_PPWWRV6gbA?si=UkozGC82h2hs2wJ3" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

```markdown
<iframe
  src="https://www.youtube.com/embed/_PPWWRV6gbA"
  title="YouTube video player"
  allowfullscreen
></iframe>
```

</div>

### Icons

<div class="grid grid-cols-2 gap-6 items-center">
<div class="flex items-center justify-center gap-10">
  <div class="i-fa6-solid-face-smile"></div>
  <div class="i-fa6-solid-face-smile w-24 h-24 text-purple-600"></div>
</div>

```markdown
<div class="i-fa6-solid-face-smile"></div>

<div class="i-fa6-solid-face-smile w-24 h-24 text-purple-600"></div>
```

</div>

Browse thousands of icons at [icones.js.org](https://icones.js.org/).

### Stacked Icons

<div class="grid grid-cols-2 gap-6 items-center">
<div class="flex justify-center gap-10">
  <div class="grid grid-cols-5 grid-rows-5 w-24 h-24">
    <div class="i-fa6-solid-circle grid-area-[1/1/-1/-1] w-full h-full"></div>
    <div class="i-fa6-solid-flag invert grid-area-[2/2/-2/-2] w-full h-full"></div>
  </div>
  <div class="grid grid-cols-5 grid-rows-5 w-24 h-24">
    <div class="i-fa6-solid-camera grid-area-[2/2/-2/-2] w-full h-full"></div>
    <div class="i-fa6-solid-ban c-[tomato] grid-area-[1/1/-1/-1] w-full h-full"></div>
  </div>
</div>

```markdown
<div class="grid grid-cols-5 grid-rows-5 w-24 h-24">
  <div class="i-fa6-solid-camera grid-area-[2/2/-2/-2] w-full h-full"></div>
  <div class="i-fa6-solid-ban c-[tomato] grid-area-[1/1/-1/-1] w-full h-full"></div>
</div>
```

</div>

### Icon Bullet Lists

<div class="grid grid-cols-2 gap-6 items-center">
<ul class="text-left space-y-2 text-4xl">
  <li class="list-none flex gap-3 items-center">
    <div class="i-fa6-solid-id-badge text-sky-600 shrink-0"></div>
    ID Badge icon
  </li>
  <li class="list-none flex gap-3 items-center">
    <div class="i-fa6-solid-recycle text-emerald-600 shrink-0"></div>
    Recycle icon
  </li>
  <li class="list-none flex gap-3 items-center">
    <div class="grid grid-cols-5 grid-rows-5 w-7 h-7 shrink-0">
      <div class="i-fa6-solid-person-digging grid-area-[2/2/-2/-2] w-full h-full"></div>
      <div class="i-fa6-solid-ban c-[tomato] grid-area-[1/1/-1/-1] w-full h-full"></div>
    </div>
    Stacked icon
  </li>
</ul>

```markdown
<li class="list-none flex gap-3 items-center">
  <div class="i-fa6-solid-id-badge text-sky-600"></div>
  ID Badge icon
</li>
```

</div>

## Styling

<!-- .slide: data-background-image="https://unsplash.com/photos/gxdctlHPVYk/download?ixid=M3wxMjA3fDB8MXxzZWFyY2h8NXx8YWR2YW5jZWQlMjBza2lsbHxlbnwwfHx8fDE3MjM5OTQ5NDJ8Mg&force=true&w=1920" -->

### Text Colors & Gradients

<div class="grid grid-cols-2 gap-6 items-center">
<div class="space-y-4">
  <p>Colored <span class="text-rose-500 font-semibold">text</span></p>
  <p class="font-bold bg-gradient-to-r bg-clip-text !text-transparent from-emerald-500 via-indigo-500 to-sky-500">
    Gradient Text Color
  </p>
</div>

```markdown
Colored <span class="text-rose-500">text</span>

<span class="bg-gradient-to-r bg-clip-text !text-transparent from-emerald-500 via-indigo-500 to-sky-500">
  Gradient Text Color
</span>
```

</div>

### Box Shadows

<div class="grid grid-cols-2 gap-6 items-center">
<div class="grid grid-cols-2 gap-6 text-xl">
  <div class="bg-white rounded-lg p-4 shadow">shadow</div>
  <div class="bg-white rounded-lg p-4 shadow-md">shadow-md</div>
  <div class="bg-white rounded-lg p-4 shadow-lg">shadow-lg</div>
  <div class="bg-white rounded-lg p-4 shadow-xl">shadow-xl</div>
</div>

```markdown
<div class="shadow">shadow</div>
<div class="shadow-md">shadow-md</div>
<div class="shadow-lg">shadow-lg</div>
<div class="shadow-xl">shadow-xl</div>
```

</div>

### Shapes & Colored Boxes

<div class="grid grid-cols-2 gap-6 items-center">
<div class="flex items-center justify-center gap-4 text-white text-xl font-semibold">
  <div class="flex items-center justify-center size-24 rounded-xs bg-sky-500">Box 1</div>
  <div class="flex items-center justify-center size-32 rounded-lg bg-rose-500">Box 2</div>
  <div class="flex items-center justify-center size-40 rounded-full bg-emerald-500">Circle</div>
</div>

```markdown
<div class="size-24 rounded-xs bg-sky-500">Box 1</div>
<div class="size-32 rounded-lg bg-rose-500">Box 2</div>
<div class="size-40 rounded-full bg-emerald-500">Circle</div>
```

</div>

### Icon Buttons

<div class="grid grid-cols-2 gap-6 items-center">
<div class="flex items-center justify-center gap-5 text-white">
  <div class="flex items-center justify-center size-24 rounded-xs shadow-sm bg-sky-500">
    <div class="i-fa6-solid-thumbs-up"></div>
  </div>
  <div class="text-4xl flex items-center justify-center size-32 rounded-lg shadow-lg bg-rose-500">
    <div class="i-fa6-solid-thumbtack"></div>
  </div>
  <div class="text-5xl flex items-center justify-center size-40 rounded-full shadow-xl bg-emerald-500">
    <div class="i-fa6-solid-headphones"></div>
  </div>
</div>

```markdown
<div class="flex items-center justify-center size-24 rounded-xs shadow-sm bg-sky-500">
  <div class="i-fa6-solid-thumbs-up"></div>
</div>
```

</div>

### Picture Buttons

<div class="grid grid-cols-2 gap-6 items-center">
<div class="flex items-center justify-center gap-3">
  <div class="size-20 rounded-xs overflow-hidden bg-cover shadow-xs" style='background-image: url("https://images.unsplash.com/photo-1595537725181-0f127e2feeb2?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=640");'></div>
  <div class="size-24 rounded-lg overflow-hidden bg-cover shadow-md" style='background-image: url("https://images.unsplash.com/photo-1595589982168-77b64bc1b485?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=640");'></div>
  <div class="size-28 rounded-xl overflow-hidden bg-cover shadow-lg" style='background-image: url("https://images.unsplash.com/photo-1595586964632-b215dfbc064a?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=640");'></div>
  <div class="size-32 rounded-full overflow-hidden bg-cover shadow-xl" style='background-image: url("https://images.unsplash.com/photo-1595508064774-5ff825ff0f81?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=640");'></div>
</div>

```markdown
<div
  class="size-32 rounded-full bg-cover shadow-xl"
  style='background-image: url("https://...");'
></div>
```

</div>

## Animations

<!-- .slide: data-background-image="https://unsplash.com/photos/KHipnBn7sdY/download?ixid=M3wxMjA3fDB8MXxzZWFyY2h8MTR8fG1vdmVtZW50fGVufDB8fHx8MTcyMzk5NDgyNnwy&force=true&w=1920" -->

### Incremental Lists

<div class="grid grid-cols-2 gap-6 items-center">
<div class="text-left">

- First point <!-- .element: class="fragment" -->
- Second point <!-- .element: class="fragment" -->
- Third point <!-- .element: class="fragment" -->

</div>

```markdown
- First point <!-- .element: class="fragment" -->
- Second point <!-- .element: class="fragment" -->
- Third point <!-- .element: class="fragment" -->
```

</div>

### Fragment Elements

<div class="grid grid-cols-2 gap-6 items-center">
<div class="grid grid-cols-2 gap-4 items-center">
  <img src="https://images.unsplash.com/photo-1593642702821-c8da6771f0c6?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=640" class="rounded-lg shadow-md" />
  <img src="https://images.unsplash.com/photo-1587613864521-9ef8dfe617cc?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=640" class="rounded-lg shadow-md" />
  <!-- .element: class="fragment" -->
</div>

```markdown
<img src="first.jpg" />
<img src="second.jpg" />
<!-- .element: class="fragment" -->
```

</div>

### Auto-Animate List (Step 1)

<!-- .slide: data-auto-animate="1" -->

<div class="grid grid-cols-2 gap-6 items-center">
<div class="text-left">

- Item 1
- Item 3
- Item 4

</div>

```markdown
<!-- .slide: data-auto-animate="1" -->

- Item 1
- Item 3
- Item 4
```

</div>

### Auto-Animate List (Step 2)

<!-- .slide: data-auto-animate="1" -->

<div class="grid grid-cols-2 gap-6 items-center">
<div class="text-left">

- Item 1
- Item 2
- Item 3
- Item 4

</div>

```markdown
<!-- .slide: data-auto-animate="1" -->

- Item 1
- Item 2
- Item 3
- Item 4
```

</div>

### Auto-Animate Shapes (Step 1)

<!-- .slide: data-auto-animate="1" -->

<div class="grid grid-cols-2 gap-6 items-center">
<div class="flex items-center justify-center gap-4 text-white text-xl font-semibold">
  <div data-id="1" class="flex items-center justify-center size-24 rounded-xs bg-sky-500">Box 1</div>
  <div data-id="2" class="flex items-center justify-center size-32 rounded-lg bg-rose-500">Box 2</div>
  <div data-id="3" class="flex items-center justify-center size-40 rounded-full bg-emerald-500">Circle</div>
</div>

```markdown
<!-- .slide: data-auto-animate="1" -->

<div data-id="1" class="size-24 bg-sky-500">Box 1</div>
<div data-id="2" class="size-32 bg-rose-500">Box 2</div>
<div data-id="3" class="size-40 bg-emerald-500">Circle</div>
```

</div>

### Auto-Animate Shapes (Step 2)

<!-- .slide: data-auto-animate="1" -->

<div class="grid grid-cols-2 gap-6 items-center">
<div class="flex items-center justify-center gap-4 text-white text-xl font-semibold">
  <div data-id="3" class="flex items-center justify-center size-40 rounded-full bg-emerald-500">Circle</div>
  <div data-id="2" class="flex items-center justify-center size-32 rounded-lg bg-rose-500">Box 2</div>
  <div data-id="1" class="flex items-center justify-center size-24 rounded-xs bg-sky-500">Box 1</div>
</div>

```markdown
<!-- .slide: data-auto-animate="1" -->

<div data-id="3" class="size-40 bg-emerald-500">Circle</div>
<div data-id="2" class="size-32 bg-rose-500">Box 2</div>
<div data-id="1" class="size-24 bg-sky-500">Box 1</div>
```

</div>

## Charts

<!-- .slide: data-background-image="https://unsplash.com/photos/IrRbSND5EUc/download?force=true&w=1920" -->

Powered by [Apache ECharts](https://echarts.apache.org)

### Line Chart

<div class="grid grid-cols-2 gap-6 items-center">

```echarts
{
  "toolbox": {
    "feature": {
      "dataZoom": {},
      "restore": {},
      "saveAsImage": {}
    }
  },
  "xAxis": {
    "type": "category",
    "data": ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
  },
  "yAxis": { "type": "value" },
  "series": [{
    "data": [150, 230, 224, 218, 135, 147, 260],
    "type": "line"
  }]
}
```

````markdown
```echarts
{
  "toolbox": {
    "feature": { "dataZoom": {}, "restore": {}, "saveAsImage": {} }
  },
  "xAxis": { "type": "category", "data": ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"] },
  "yAxis": { "type": "value" },
  "series": [{ "data": [150, 230, 224, 218, 135, 147, 260], "type": "line" }]
}
```
````

</div>

### Bar Chart

<div class="grid grid-cols-2 gap-6 items-center">

```echarts
{
  "xAxis": {
    "data": ["Shirt", "Cardigan", "Chiffon"]
  },
  "yAxis": {},
  "series": [{
    "name": "Sales",
    "type": "bar",
    "data": [5, 20, 36]
  }]
}
```

````markdown
```echarts
{
  "xAxis": { "data": ["Shirt", "Cardigan", "Chiffon"] },
  "yAxis": {},
  "series": [{ "name": "Sales", "type": "bar", "data": [5, 20, 36] }]
}
```
````

</div>

### Stacked Area Chart

<div class="grid grid-cols-2 gap-6 items-center">

```echarts
{
  "tooltip": { "trigger": "axis" },
  "legend": { "data": ["Email", "Ads", "Direct", "Search"] },
  "xAxis": {
    "type": "category",
    "boundaryGap": false,
    "data": ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
  },
  "yAxis": { "type": "value" },
  "series": [
    { "name": "Email", "type": "line", "stack": "Total", "areaStyle": {}, "data": [120, 132, 101, 134, 90, 230, 210] },
    { "name": "Ads", "type": "line", "stack": "Total", "areaStyle": {}, "data": [220, 182, 191, 234, 290, 330, 310] },
    { "name": "Direct", "type": "line", "stack": "Total", "areaStyle": {}, "data": [320, 332, 301, 334, 390, 330, 320] },
    { "name": "Search", "type": "line", "stack": "Total", "areaStyle": {}, "data": [820, 932, 901, 934, 1290, 1330, 1320] }
  ]
}
```

````markdown
```echarts
{
  "tooltip": { "trigger": "axis" },
  "legend": { "data": ["Email", "Ads", "Direct", "Search"] },
  "xAxis": { "type": "category", "boundaryGap": false, "data": ["Mon", "Tue", ...] },
  "yAxis": { "type": "value" },
  "series": [
    { "name": "Email", "type": "line", "stack": "Total", "areaStyle": {}, "data": [...] },
    { "name": "Ads", "type": "line", "stack": "Total", "areaStyle": {}, "data": [...] }
  ]
}
```
````

</div>

### More Chart Examples

Explore the
[Apache ECharts Gallery](https://echarts.apache.org/examples/en/index.html) for
more chart types.

## Diagrams

<!-- .slide: data-background-image="https://unsplash.com/photos/lFtttcsx5Vk/download?force=true&w=1920" -->

Powered by [mermaid.js](https://mermaid.js.org/)

### Flowchart

<div class="grid grid-cols-2 gap-6 items-center">

```mermaid
graph LR
  A --- B
  B --> C
  B --> D
```

````markdown
```mermaid
graph LR
  A --- B
  B --> C
  B --> D
```
````

</div>

### Decision Flowchart

<div class="grid grid-cols-2 gap-6 items-center">

```mermaid
graph TD
  A[Draft] --> B(Preview)
  B --> C{Approve?}
  C -->|Yes| D[Publish]
  C -->|No| E[Edit]
  E --> B
```

````markdown
```mermaid
graph TD
  A[Draft] --> B(Preview)
  B --> C{Approve?}
  C -->|Yes| D[Publish]
  C -->|No| E[Edit]
  E --> B
```
````

</div>

### Sequence Diagram

<div class="grid grid-cols-2 gap-6 items-center">

```mermaid
sequenceDiagram
  Alice->>John: Hello John, how are you?
  John-->>Alice: Great!
  Alice-)John: See you later!
```

````markdown
```mermaid
sequenceDiagram
  Alice->>John: Hello John, how are you?
  John-->>Alice: Great!
  Alice-)John: See you later!
```
````

</div>

### State Diagram

<div class="grid grid-cols-2 gap-6 items-center">

```mermaid
stateDiagram-v2
  [*] --> Still
  Still --> Moving
  Moving --> Still
  Moving --> Crash
  Crash --> [*]
```

````markdown
```mermaid
stateDiagram-v2
  [*] --> Still
  Still --> Moving
  Moving --> Still
  Moving --> Crash
  Crash --> [*]
```
````

</div>

### Entity Relationship Diagram

<div class="grid grid-cols-2 gap-6 items-center">

```mermaid
erDiagram
  CUSTOMER ||--o{ ORDER : places
  ORDER ||--|{ LINE-ITEM : contains
  CUSTOMER }|..|{ DELIVERY-ADDRESS : uses
```

````markdown
```mermaid
erDiagram
  CUSTOMER ||--o{ ORDER : places
  ORDER ||--|{ LINE-ITEM : contains
  CUSTOMER }|..|{ DELIVERY-ADDRESS : uses
```
````

</div>

### User Journey

<div class="grid grid-cols-2 gap-6 items-center">

```mermaid
journey
  title My working day
  section Morning
    Make tea: 5: Me
    Start work: 3: Me
  section Evening
    Relax: 5: Me, Cat
```

````markdown
```mermaid
journey
  title My working day
  section Morning
    Make tea: 5: Me
    Start work: 3: Me
  section Evening
    Relax: 5: Me, Cat
```
````

</div>

### Git Graph

<div class="grid grid-cols-2 gap-6 items-center">

```mermaid
gitGraph
  commit
  branch develop
  checkout develop
  commit
  commit
  checkout main
  merge develop
  commit
```

````markdown
```mermaid
gitGraph
  commit
  branch develop
  checkout develop
  commit
  commit
  checkout main
  merge develop
  commit
```
````

</div>

## Thank you

<!-- .slide: data-background-image="https://unsplash.com/photos/h4KYT7X1HM4/download?ixid=M3wxMjA3fDB8MXxzZWFyY2h8MTN8fHRoYW5rJTIweW91fGVufDB8fHx8MTcyMzk2ODcwMHwy&force=true&w=1920" -->

<div class="bg-white/80 backdrop-blur-sm rounded-2xl px-8 py-4 shadow-sm w-fit m-auto">
  for using <a href="https://github.com/slidesdown/slidesdown"><strong>Slidesdown</strong></a>
</div>
