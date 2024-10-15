# Text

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

DocDir allows ordered list items to be marked with uppercase and lowercase letters and roman numerals, in addition to Arabic numerals.
They must be separated from the text that follows by at least one space, and, if the list marker is a capital letter with a period, by at least two spaces.

```
1. first

   with properly indented text.

2. second with **bold** text
3. third with
   a. sub item 3.a.
      - unordered sub sub item
      + another
   b. sub item 3.b.
      i.  sub item 3.b.i.
      ii.  sub item 3.b.ii.
4. fourth with
   A.  sub item 4.A.
       I.  sub item 4.A.I.
       II.  sub item 4.A.II
   B.  sub item 4.B.
       a. sub item 4.B.a
```

1. first

   with properly indented text.

2. second with **bold** text
3. third with
   a. sub item 3.a.
      - unordered sub sub item
      + another
   b. sub item 3.b.
      i.  sub item 3.b.i.
      ii.  sub item 3.b.ii.
4. fourth with
   A.  sub item 4.A.
       I.  sub item 4.A.I.
       II.  sub item 4.A.II
   B.  sub item 4.B.
       a. sub item 4.B.a

**Links**

```
And some text with an [ref][Intro] to Introduction.

[Intro]: docdir:///urn:uuid:dfed2f99-412f-4afd-b9d3-c8570850069e
```

And some text with an [ref][Intro] to Introduction.

[Intro]: docdir:///urn:uuid:dfed2f99-412f-4afd-b9d3-c8570850069e

```
Inline link []() with shortcut dd:urn:... works as well:

[Invalid link](dd:urn:uuid:not-valid)
```

Inline link []() with shortcut dd:urn:... works as well:

[Invalid link](dd:urn:uuid:not-valid)

**Inline HTML**

```
Inline HTML like <em>Emphased</em> works as well.
```

Inline HTML like <em>Emphased</em> works as well.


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
