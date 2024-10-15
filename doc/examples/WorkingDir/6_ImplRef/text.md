# Implicit Reference

DocDir can find a `shortName` within an text object and renders it as an implicit link (e.g. Test-Table).

This `shortName` can also be printed in bold (e.g. **Test-Table**).

An implicit link does match the complete `shortName` only: Test-Table-1, Test-Table 1, Test-Table1.

DocDir does not render a `shortName` that are already referred within an explicit link (e.g. [Test-Table](dd:urn:uuid:b52bdc5b-9f25-4e40-8b9d-fe91577b4ecd)).
