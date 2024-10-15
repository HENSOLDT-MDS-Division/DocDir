# References

DocDir references are used to include the content of other DocDir fragments or subfragments into *deployed* documents.

To use such references, create a file called
*reference.txt*
instead of the *text.md* file.

In this file, specify the DocDir link of the fragment to be included.

There are two possible suffixes for this link:

* */fragment* will include the whole fragment, the link points to. Since it is the default, it may also be ommitted.
* */subfragments* will include the subfragments only.

Examples:

```
dd:urn:some-where/fragment
```

```
dd:urn:some-where/subfragments
```

There are two types of parameters, that may be manually added to the DocDir link in the way described in the [url parameter][URLP] definition.
They are described in [][URI].

[URLP]: https://wiki.selfhtml.org/wiki/URL-Parameter
[URI]: dd:urn:uuid:42436923-e33f-42a1-bfe9-1ed3f4e3b173
