# Site Content

All DocDir fragments are rendered according to their order of occurrence within the incoming XML.
The fragments are rendered according to their `type` field and interpreted as the XHTML standard defines.
In the context of DocDir we interpret the `type` _article_ and _section_ hierarchically: _article_ \> _section_.

The `alias` or if present the `shortName` are rendered in the left margin of each fragment.
Fragments of `type` _section_ are rendered with a number within an _article_.
