## Blog page
I have tested horizontal and vertical layouts to show each post.

Long articles allow for more content to be shown. However, they can't be displayed like this on mobile and requires a vertical layout.
### Horizontal layouts
#### Horizontal layout with square picture
Good overall, should test with a smaller image size if I want to try this design again.
![](./resources/Blog-posts-long-square.png)
BlogPreview.astro
```typescript
---
import {
    getLangFromUrl,
    useTranslations,
    useTranslatedPath,
    formatDateRespectingLang,
} from "@i18n/utils"

const lang = getLangFromUrl(Astro.url)
const t = useTranslations(lang)
const translatePath = useTranslatedPath(lang)

import Pill from "@components/Pill.astro"
import AnimatedUnderline from "@components/AnimatedUnderline.astro"
import type { CollectionEntry } from "astro:content"
import { Image } from "astro:assets"

interface Props {
    post: CollectionEntry<"blog">
}

const { data, slug } = Astro.props.post
---

<article
    class="group m-1 mx-auto flex w-full max-w-5xl flex-col items-start justify-between transition-all duration-300 ease-in-out"
>
    <a href={translatePath(`/blog/${slug}`)}>
        <div class="flex w-full flex-row gap-8">
            <div class="flex-none">
                <Image
                    src={data.img}
                    alt={data.img_alt}
                    width={256}
                    height={256}
                    class="aspect-square rounded-2xl"
                />
            </div>
            <div>
                <div class="flex items-center gap-x-4 text-sm">
                    <time
                        datetime={data.publishDate.toISOString().split("T")[0]}
                        class="text-gray-500"
                        >{
                            formatDateRespectingLang(data.publishDate, lang)
                        }</time
                    >
                    {
                        data.tags.map((tag) => (
                            <Pill
                                size="sm"
                                class="relative z-10 rounded-full bg-purple-100 px-3 py-1.5 font-medium text-purple-700"
                            >
                                {tag}
                            </Pill>
                        ))
                    }
                </div>
                <div class="relative flex-grow">
                    <AnimatedUnderline size="sm">
                        <h3
                            class="relative mt-3 max-w-fit text-xl font-semibold leading-6 text-gray-900"
                        >
                            <span class="absolute inset-0"></span>
                            {data.title}
                        </h3>
                    </AnimatedUnderline>
                    <p
                        class="mt-6 line-clamp-3 text-sm leading-6 text-gray-600"
                    >
                        {data.description}
                    </p>
                </div>
            </div>
        </div>
    </a>
</article>

```

#### Horizontal layout with rectangle picture
I like the balance it provides in the page.
![Blog-post-long-rectangle.png](./resources/Blog-post-long-rectangle.png)
BlogPreview.astro
```typescript
---
import {
    getLangFromUrl,
    useTranslations,
    useTranslatedPath,
    formatDateRespectingLang,
} from "@i18n/utils"

const lang = getLangFromUrl(Astro.url)
const t = useTranslations(lang)
const translatePath = useTranslatedPath(lang)

import Pill from "@components/Pill.astro"
import AnimatedUnderline from "@components/AnimatedUnderline.astro"
import type { CollectionEntry } from "astro:content"
import { Image } from "astro:assets"

interface Props {
    post: CollectionEntry<"blog">
}

const { data, slug } = Astro.props.post
---

<article
    class="group m-1 mx-auto flex w-full flex-col items-start justify-between transition-all duration-300 ease-in-out"
>
    <a href={translatePath(`/blog/${slug}`)}>
        <div class="flex w-full flex-row gap-8">
            <div class="flex-none">
                <Image
                    src={data.img}
                    alt={data.img_alt}
                    height={150}
                    class="aspect-video rounded-2xl"
                />
            </div>
            <div>
                <div class="flex items-center gap-x-4 text-sm">
                    <time
                        datetime={data.publishDate.toISOString().split("T")[0]}
                        class="text-gray-500"
                        >{
                            formatDateRespectingLang(data.publishDate, lang)
                        }</time
                    >
                    {
                        data.tags.map((tag) => (
                            <Pill
                                size="sm"
                                class="relative z-10 rounded-full bg-purple-100 px-3 py-1.5 font-medium text-purple-700"
                            >
                                {tag}
                            </Pill>
                        ))
                    }
                </div>
                <div class="relative flex-grow">
                    <AnimatedUnderline size="sm">
                        <h3
                            class="relative mt-3 max-w-fit text-xl font-semibold leading-6 text-gray-900"
                        >
                            <span class="absolute inset-0"></span>
                            {data.title}
                        </h3>
                    </AnimatedUnderline>
                    <p
                        class="mt-6 line-clamp-3 text-sm leading-6 text-gray-600"
                    >
                        {data.description}
                    </p>
                </div>
            </div>
        </div>
    </a>
</article>
```

#### For both
blog.astro
```typescript
---
import { languages } from "@i18n/ui"

export async function getStaticPaths() {
    const paths = Object.keys(languages).map((lang) => {
        return { params: { lang: lang, slug: "blog" } }
    })

    return paths
}

import {
    getLangFromUrl,
    useTranslations,
    useTranslatedPath,
    getSlugWithoutLang,
} from "@i18n/utils"

const lang = getLangFromUrl(Astro.url)
const t = useTranslations(lang)

import { getCollection } from "astro:content"

import BaseLayout from "@layouts/BaseLayout.astro"

import ContactCTA from "@components/ContactCTA.astro"
import BlogPreview from "@components/BlogPreview.astro"
import Hero from "@components/Hero.astro"
import Grid from "@components/Grid.astro"

// Get all articles in the selected language
const posts_current_lang = (await getCollection("blog"))
    .filter((post) => post.slug.startsWith(lang))
    .sort((a, b) => b.data.publishDate.valueOf() - a.data.publishDate.valueOf())
// Get the other articles
const posts_other_langs = (await getCollection("blog"))
    .filter((post) => !post.slug.startsWith(lang))
    .sort((a, b) => b.data.publishDate.valueOf() - a.data.publishDate.valueOf())
// Now, combine both list and filter them.
// If a post is translated into the current language and other language, it will
// be displayed only once and in the currently selected language.
const posts = posts_current_lang
    .concat(...posts_other_langs)
    .reduce((acc, current) => {
        if (
            !acc.find(
                (item) =>
                    getSlugWithoutLang(item.slug) ===
                    getSlugWithoutLang(current.slug)
            )
        ) {
            acc.push(current)
        }
        return acc
    }, [])
    .sort((a, b) => b.data.publishDate.valueOf() - a.data.publishDate.valueOf())
---

<BaseLayout
    title={t("blog.document.title")}
    description={t("blog.document.description")}
>
    <div class="stack gap-20">
        <main class="wrapper stack gap-8">
            <Hero
                title={t("blog.hero.title")}
                tagline={t("blog.hero.tagline")}
                align="start"
            />
            <div class="flex flex-col mt-10 gap-y-10 border-gray-200 m-x-auto">
                {posts.map((post) => <BlogPreview post={post} />)}
            </div>
        </main>
        <ContactCTA />
    </div>
</BaseLayout>
```
### Vertical layouts

#### Vertical layout floating

![Blog-posts-vertical-floating.png](./resources/Blog-posts-vertical-floating.png)
```typescript
---
import {
    getLangFromUrl,
    useTranslatedPath,
    formatDateRespectingLang,
} from "@i18n/utils"

const lang = getLangFromUrl(Astro.url)
const translatePath = useTranslatedPath(lang)

import Pill from "@components/Pill.astro"
import AnimatedUnderline from "@components/AnimatedUnderline.astro"
import type { CollectionEntry } from "astro:content"
import { Image } from "astro:assets"

interface Props {
    post: CollectionEntry<"blog">
}

const { data, slug } = Astro.props.post
---

<article class="group w-full transition-all duration-300 ease-in-out">
    <a href={translatePath(`/blog/${slug}`)}>
        <div class="flex w-full flex-col items-start justify-between gap-8">
            <div class="relative w-full">
                <Image
                    src={data.img}
                    alt={data.img_alt}
                    width={380}
                    class="aspect-[2] w-full rounded-2xl bg-gray-100 object-cover lg:aspect-[3/2]"
                />
                <div
                    class="absolute inset-0 rounded-2xl ring-1 ring-inset ring-gray-900 ring-opacity-10"
                >
                </div>
            </div>
            <div>
                <div class="flex flex-wrap items-center gap-4 text-xs">
                    <time
                        datetime={data.publishDate.toISOString().split("T")[0]}
                        class="text-gray-500"
                        >{
                            formatDateRespectingLang(data.publishDate, lang)
                        }</time
                    >
                    <div class="flex flex-wrap items-start">
                        {
                            data.tags.map((tag) => (
                                <Pill
                                    size="xs"
                                    class="bg-gray-50 text-gray-600"
                                    noColor={true}
                                >
                                    {tag}
                                </Pill>
                            ))
                        }
                    </div>
                </div>
                <div class="relative flex-grow">
                    <AnimatedUnderline size="sm">
                        <h3
                            class="relative mt-3 max-w-fit text-xl font-semibold leading-6 text-gray-900"
                        >
                            <span class="absolute inset-0"></span>
                            {data.title}
                        </h3>
                    </AnimatedUnderline>
                    <p
                        class="mt-6 line-clamp-3 text-sm leading-6 text-gray-600"
                    >
                        {data.description}
                    </p>
                </div>
            </div>
        </div>
    </a>
</article>
```

#### Vertical layout cards
![Blog-posts-vertical-cards.png](./resources/Blog-posts-vertical-cards.png)

```typescript
---
import {
    getLangFromUrl,
    useTranslatedPath,
    formatDateRespectingLang,
} from "@i18n/utils"

const lang = getLangFromUrl(Astro.url)
const translatePath = useTranslatedPath(lang)

import Pill from "@components/Pill.astro"
import AnimatedUnderline from "@components/AnimatedUnderline.astro"
import type { CollectionEntry } from "astro:content"
import { Image } from "astro:assets"

interface Props {
    post: CollectionEntry<"blog">
}

const { data, slug } = Astro.props.post
---

<article
    class="group w-full overflow-hidden rounded-lg shadow transition hover:shadow-lg"
>
    <a href={translatePath(`/blog/${slug}`)}>
        <Image
            src={data.img}
            alt={data.img_alt}
            height={254}
            class="aspect-[2] w-full bg-gray-100 object-cover"
        />
        <div class="p-4 sm:p-6">
            <div class="flex flex-wrap items-center gap-4 text-xs">
                <time
                    datetime={data.publishDate.toISOString().split("T")[0]}
                    class="text-gray-500"
                    >{formatDateRespectingLang(data.publishDate, lang)}</time
                >
                <div class="flex flex-wrap items-start">
                    {
                        data.tags.map((tag) => (
                            <Pill
                                size="xs"
                                class="bg-gray-50 text-gray-600"
                                noColor={true}
                            >
                                {tag}
                            </Pill>
                        ))
                    }
                </div>
            </div>
            <div class="relative flex-grow">
                <h3
                    class="mt-2 max-w-fit font-serif text-lg leading-6 text-gray-900"
                >
                    {data.title}
                </h3>
                <p
                    class="mt-2 line-clamp-3 font-sans text-sm/relaxed text-gray-600"
                >
                    {data.description}
                </p>
            </div>
        </div>
    </a>
</article>

```
