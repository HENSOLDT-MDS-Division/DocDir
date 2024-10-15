<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  exclude-result-prefixes="dda"
  version="1.0">
  <xsl:output method="xml" indent="no"/>

  <xsl:param name="annotations" />

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="file">
    <xsl:variable name="rev" select="text()" />
    <xsl:variable name="ifile" select="document($rev,$annotations)" />
    <tgt>
      <xsl:attribute name="rev">
        <xsl:value-of select="substring(substring-after($ifile//dda:reference/text(), 'rev='), 0, 65)" />
      </xsl:attribute>
      <xsl:value-of select="$rev" />
    </tgt>
  </xsl:template>

</xsl:stylesheet>
