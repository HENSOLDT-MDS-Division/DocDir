# Images

An external image reference within DOORS can be established by a new DOORS text object with the following content:
```
IMG <URL>
```
The image is defined by the key word `'IMG '` followed by an arbitrary URL.

The DOORS importer replaces external image references by an internal DocDir reference as `'dd:urn:hash:sha256:<sha256 DOORS object text>?extObj=<URL>'`.

Additional parameters, established in the DOORS object as `'IMG <URL> opt=abc'` are added as parameters to the DocDir link as `'dd:urn:hash:sha256:<sha256 URL>?extObj=<URL>&opt=abc'`.

See also the description of [references][REF].

[REF]: dd:urn:uuid:844d96f1-3020-4361-9f05-0dc9f718ccec

