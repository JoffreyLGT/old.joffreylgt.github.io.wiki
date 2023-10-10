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
        main_tags()
        extra_tags()
    }
    class Project{
        string slug
        int sizeInFeet
        articles()
        main_tags()
        extra_tags()
    }
    class Tag{
        string slug
        string title
        string description
        bool isSkill
    }
    Article "1" --> "*" Tag
    Project "1" --> "*" Tag
    Project "0" --> "*" Article
```

## In the code

They are defined in `src/content/config.ts`.

## 📝 Changelog

- 2023-10-10 - Remove file front matter.
- 2023-10-10 - Page creation