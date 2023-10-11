## UML representation

```mermaid
classDiagram
    direction LR
    class Article{
        string slug
        string title
        string description
        string publishdate
        string img
        string img_alt
        string content
        list(string) main_tags
        list(string) extra_tags
    }
    class Project{
        string slug
        string title
        string description
        string publishdate
        string img
        string img_alt
        string content
        list(string) main_tags
        list(string) extra_tags
        list(string) articles
    }
    class Tag{
        string slug
        string title
        string content
        bool isSkill
    }
    Article "1" --> "*" Tag
    Project "1" --> "*" Tag
    Project "0" --> "*" Article
```

## Explanation

The property *slug* represents the identification of an item. It is used to generate the content URL.

A **Tag** is a set of keywords used to link content together, being **Articles** or **Projects**. It can be flagged as a skill with the property *isSkill*, and then be retrieved to be displayed on the website using a request.

**Projects** and **Articles** have the same properties and methods, with **Projects** having an extra method called articles(), which is a list of references (slugs) to **Articles** related to it.
*main_tags()* contains a list of references (slugs) to **Tags**. They will be displayed in the main views to give a general idea of the topic.
*extra_tags()* also contains a list of references (slugs) to **Tags**, but will be displayed when displaying the content. Those **Tags** could also be used as filters to allow users to find the content they are looking for more easily.

Since each element of the collection is a markdown file, all properties except content will be included in the front matter. Content represent the part outside of the front matter.
## Implementation in the code

Collections are defined in `src/content/config.ts`.