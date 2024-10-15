<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns="http://www.w3.org/1999/xhtml"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:bib="http://docdir.esg-gmbh.de/bibliography"
  version="2.0">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>

  <xsl:template match="dd:text//*[local-name()='a' and contains(@href,'def=implicit')]">
    <xsl:copy-of select="./text()"/>
  </xsl:template>

  <xsl:template match="dd:relation[not(@ddsrc='relations') or contains(text(), 'dir=inverse')]"/>

  <xsl:template match="@ddsrc[../local-name()='relation']"/>

  <xsl:template match="bib:*[@ddsrc='auto-bib']" />

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

</xsl:stylesheet>
