---
project: D/ABC
title: Example Document
number: ABC-DEF-1233
issue: V01.00
date: 2023-03-13
classification: company-internal
lot: true
lof: true
deploy: true
watermark: DRAFT
---

# Section 1

## Subsection 1

This is a paragraph.

## Subsection 2

Lorem ipsum.

### Styled `subsubsection`

*Italic* **bold**

## Subsection 3

### Subsubsection 3.1

# Tables

## With Captions

| Col 1 | Col 2 |
|-------|-------|
| D1    | D2    |
|       |       |
: Foo Fer fuu


| Col 1 | Col 2 |
|-------|-------|
| D1    | D2    |
|       |       |
: Baz bar boo

## Without Caption

| Col 1 | Col 2 |
|-------|-------|
| D1    | D2    |

# Figures

![Styled figure `caption`](./docdir.svg)

# Markdown

**Emphasis**

This is an example Text with some style.

```
**bold** *italic* ***bold italic*** ~~strikethrough~~
```

**bold** *italic* ***bold italic*** ~~strikethrough~~


**Unordered List**

```
* item
* item with *italic* text
```

* item
* item with *italic* text


**Ordered List**

Pandoc allows ordered list items to be marked with uppercase and lowercase letters and roman numerals, in addition to Arabic numerals.
They must be separated from the text that follows by at least one space, and, if the list marker is a capital letter with a period, by at least two spaces.

```
1. first

   with properly indented text.

2. second with **bold** text
3. third with
   a.  sub item 3.a.
       - unordered sub sub item
       + another
   b.  sub item 3.b.
       i.  sub item 3.b.i.
       ii.  sub item 3.b.ii.
4. fourth with
   A.  sub item 4.A.
       I.  sub item 4.A.I.
       II.  sub item 4.A.II
   B.  sub item 4.B.
       a.  sub item 4.B.a
```

1. first

   with properly indented text.

2. second with **bold** text
3. third with
   a.  sub item 3.a.
       - unordered sub sub item
       + another
   b.  sub item 3.b.
       i.  sub item 3.b.i.
       ii.  sub item 3.b.ii.
4. fourth with
   A.  sub item 4.A.
       I.  sub item 4.A.I.
       II.  sub item 4.A.II
   B.  sub item 4.B.
       a.  sub item 4.B.a

**Links**

```
And some text with an [ref][Intro] to Introduction.

[Intro]: https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir
```

And some text with an [ref][Intro] to Introduction.

[Intro]: https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir

**Code and Syntax Highlighting**


    inline: `monospace`

        code
        block 1

    or

    ```
    code
    block 2
    ```

inline: `monospace`

    code
    block 1

```
code
block 2
```


**Blockquotes**

```
> This is a blockquote post.
```

> This is a blockquote post.


**Definition List**

```
Term 1
  ~ Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1

Term 2
  ~ *Definition 2a*
  ~ Definition 2b
```

Term 1
  ~ Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1 Definition 1

Term 2
  ~ *Definition 2a*
  ~ Definition 2b

    - abc
    - def
