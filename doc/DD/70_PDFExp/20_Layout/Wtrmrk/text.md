# Watermark

Three different kinds of watermarks may appear within a DocDir generated PDF.

"For internal use only"
  ~ Red label on the top of each page that specifies that the current document is for internal use only.
    It appears on all documents that are not generated for deployment.

"Not configured"
  ~ Light blue watermark on right side of each page that specifies that the current document is not configured.
    It appears on all documents that are generated for deployment but with missing build information.

"DRAFT"
  ~ Light blue watermark on right side of each page that specifies that the current document is in draft status.
    This watermark appears on all documents generated for deployment whose revision hash does not correspond with any released version of the document, which is defined as DocDir annotation.
    Note that this feature is optional, as, if no release hash is present, this watermark will not be generated.

Since both watermarks "Not configured" and "DRAFT" are possible in deployed documents, they may appear simultaneously.
