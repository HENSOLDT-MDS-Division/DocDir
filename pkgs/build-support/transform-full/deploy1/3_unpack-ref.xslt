<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  version="1.1">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
  <!-- dd:urn:uuid:6fee46b4-34df-47b4-a99e-131280567647?rel=implement -->

  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:fragment[count(dd:subfragments/dd:fragment) > 0 and dd:item/dd:reference/raw/text() != '']" priority="1">
    <xsl:apply-templates select="dd:subfragments/*" />
  </xsl:template>

  <xsl:template match="dd:fragment[ancestor::dd:fragment/dd:item/dd:reference/raw/text() != '']">
    <xsl:copy>
      <xsl:attribute name="referenced">
        <xsl:value-of select="ancestor::dd:fragment/dd:item[dd:reference/raw/text() != ''][1]/dd:name" />
      </xsl:attribute>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
