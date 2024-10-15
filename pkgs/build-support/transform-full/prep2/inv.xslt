<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  xmlns:log="http://docdir.esg-gmbh.de/annotation/log"
  version="1.1">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>

  <xsl:template match="identifier"/>

  <xsl:template match="language"/>

  <xsl:template match="alias-path"/>

  <xsl:template match="dd:reference|dd:relation">
    <xsl:copy>
      <xsl:apply-templates select="@*"/>
      <xsl:copy-of select="raw/text()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:item/glossary|dd:item/warnings"/>

  <xsl:template match="dda:annotation[dda:alias='@auto-glo']"/>
  
  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

</xsl:stylesheet>
