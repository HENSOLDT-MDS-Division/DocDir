<xsl:stylesheet
  version="2.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"

  xmlns:url-parser="http://url-parser"
  exclude-result-prefixes="url-parser">
  <xsl:output method="xml" indent="no"/>
  <xsl:include href="url-parser.xslt"/>

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="case">
    <xsl:sequence select="url-parser:parseURL(.)"/>
  </xsl:template>
</xsl:stylesheet>
