# Implicit Links

DocDir can find a `shortName` defined in the meta information of an arbitrary item within a text object and renders it as an implicit link to the item, where the shortName is defined.

An implicit link does match the complete `shortName` only, no prefix, no postfix.

DocDir does not render a `shortName` that is already linked within an explicit link, see [doc/examples/WorkingDir/6_ImplRef/text.md?useDefaultHandler=true](https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir/blob/main/doc/examples/WorkingDir/6_ImplRef/text.md?useDefaultHandler=true).

It is not recommended to use shortNames, as the usage can be error prone and lead to wrongly detected implicit links.
