<?xml version ="1.0" encoding="UTF-8"?>
<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  version="2.0">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>

  <!-- Identity transform -->
  <xsl:template match ="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select ="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dda:annotation[contains(dda:alias, '@check-ID')] "/>
  <xsl:template match="dda:annotation[contains(dda:alias, '@check-alias')] "/>
</xsl:stylesheet>