The website must support two languages: French and English.

Internationalization was setup using the [official Astro recipe.](https://docs.astro.build/en/recipes/i18n/)

## Issue #21: Have a single file to handle languages
Link to the issue: https://github.com/JoffreyLGT/joffreylgt.github.io/issues/21 

### POC
Before reworking the project, I built a POC by starting with the [official Astro recipe for internationalization support](https://docs.astro.build/en/recipes/i18n/), then explored to find a way to have a single file to generate one page per language. Bellow is the result :

`src/pages/[lang]/index.astro`
```typescript
---
import { languages, ui } from "../../i18n/ui";
import Base from "../../layouts/Base.astro"

export async function getStaticPaths() {
  const paths = Object.keys(languages).map(lang => {
    return { params: { lang: lang, slug: "index"}, props: lang }
  })

  return paths;
}
const { lang } = Astro.params;
---
<Base>
    <h1>Index {lang}</h1>
</Base> 
```

### Implementation
First, I need to remove the default language feature. I don't care about the default language not being displayed in the url.

Below are all the pages : 
``` shell
❯ tree src/pages
src/pages
├── [lang]
│   ├── 404.astro
│   ├── about.astro
│   ├── blog.astro
│   ├── index.astro
│   ├── work
│   │   └── [...slug].astro
│   └── work.astro
└── index.astro
```
One file per page, no matter the language.

Regarding the project, the approach is different since we only want projects written with the currently displayed language to be listed. Therefore, they are separated in different directories:
``` Shell
❯ tree src/content
src/content
├── config.ts
└── work
    ├── en
    │   ├── ds-product-classification.md
    │   └── mlops-product-classification.md
    └── fr
        ├── ds-product-classification.md
        └── mlops-product-classification.md
```
File names are matching between the languages to allow the user to switch language and not get a 404. While not mandatory, it's still better.
### Snippets
Function I did to have all projects displayed without restriction on the language. This function is not useful for projects, since they will need to be translated. However, it could be good to keep the snippet here to be reused for blog posts.

``` Typescript
import { languages } from "@i18n/ui"

// This is a dynamic route that generates a page for every Markdown file in src/content/
// Read more about dynamic routes and this `getStaticPaths` function in the Astro docs:
// https://docs.astro.build/en/core-concepts/routing/#dynamic-routes
export async function getStaticPaths() {
    const work = await getCollection("work")

    var paths: { params: { lang: string; slug: string }; props: any }[] = []
    Object.keys(languages).map((lang) => {
        work.map((entry) =>
            paths.push({
                params: { lang, slug: entry.slug },
                props: { entry },
            })
        )
    })
    return paths
}
```