# Generic YAML

The author can set arbitrary meta data by defining a text attribute `DD_Meta_Yaml`.
The content must be written in valid YAML code and behaves similar to a `meta.yaml` file in a DocDir WorkDir.
The YAML code is transformed to JSON and merged with other existing meta data originating from other attributes of the same object.

For example, instead of setting the `DD_Language` attribute to `en_US` you can achieve the same by putting `language: en_US` into the `DD_Meta_Yaml` attribute.
