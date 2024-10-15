# Footer

The footer of the HTML document gives information about document configuration.

The following possible informations may be visible within the footer of a HTML document:

"For internal use only; Not configured"
  ~ Red label that specifies that the current document is for internal use only.
    It appears on all documents that are not generated for deployment.
    As the current document has no specified version, it is additionally labeled as not configured.

"For internal use only; Version: XXX"
  ~ Red label that specifies that the current document is for internal use only.
    It appears on all documents that are not generated for deployment.
    Additionally the version of the document is shown.

"Not configured"
  ~ As the current document has no specified version, it is labeled as not configured.
    It appears on all documents that are generated for deployment but with missing build information.

"Build Id.: XXX"
  ~ The build identification is shown on all configured documents that are generated for deployment.

"-- DRAFT --"
  ~ The revision hash of the document does not correspond with a revision hash of a released version of the document, which is defined as DocDir annotation.
    Note that this feature is optional, as, if no release hash is present, this footer will not be generated.
