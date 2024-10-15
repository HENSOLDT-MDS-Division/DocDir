<xsl:stylesheet
  version="1.1"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  xmlns:log="http://docdir.esg-gmbh.de/annotation/log">

  <xsl:output method="text" />

  <xsl:param name="stage" />

  <xsl:template match="/">
    <xsl:text>dda_annotation_count </xsl:text>
    <xsl:value-of select="count(//dda:annotation[dda:meta/log:facility/text() = $stage])" />
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

</xsl:stylesheet>
