A record can link to another record by using following URI format:

```
docdir:///<name>/<record type>?rev=<sha256 hex>&rel=<type>&def=implicit
```

The `name` contains a _URN_.
The `record type` contains _fragment_, _sub-fragments_, _item_ or _annotation_.
The URL query parameters are optional.
