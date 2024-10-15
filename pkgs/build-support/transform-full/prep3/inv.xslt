<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  xmlns:log="http://docdir.esg-gmbh.de/annotation/log"
  version="1.1">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>

  <xsl:template match="dda:annotation[dda:meta/log:facility/text() = 'prep3']"/>

  <xsl:template match="dda:annotation[contains(dda:alias, 'MORFOLOGIK')]/dda:meta/log:severity[text() = 'debug']">
    <xsl:copy>warning</xsl:copy>
  </xsl:template>

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

</xsl:stylesheet>
