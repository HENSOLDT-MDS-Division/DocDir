<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  version="2.0">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes" />

  <!-- traverse -->
  <xsl:template match="@* | node()">
    <xsl:apply-templates select="@* | node()"/>
  </xsl:template>

  <xsl:template match="/">
    <summaries>
      <xsl:apply-templates select="@* | node()"/>
    </summaries>
  </xsl:template>

  <xsl:template match="dd:fragment">
    <summary>
      <name>
        <xsl:value-of select="dd:name" />
      </name>
      <type>
        <xsl:choose>
          <xsl:when test="dd:item/dd:reference">
            <xsl:text>reference</xsl:text>
          </xsl:when>
          <xsl:when test="dd:item/dd:object">
            <xsl:text>object-</xsl:text>
            <xsl:value-of select="dd:item/dd:object/xhtml:*[1]/local-name()" />
          </xsl:when>
          <xsl:when test="dd:item/dd:text">
            <xsl:text>text-</xsl:text>
            <xsl:value-of select="dd:item/dd:text/xhtml:*[1]/local-name()" />
          </xsl:when>
        </xsl:choose>
      </type>
      <fragment-hash>
        <xsl:value-of select="@rev" />
      </fragment-hash>
      <item-hash>
        <xsl:value-of select="dd:item/@rev" />
      </item-hash>
      <subfragments-hash>
        <xsl:value-of select="dd:subfragments/@rev" />
      </subfragments-hash>
      <article-alias>
        <xsl:value-of select="ancestor-or-self::dd:fragment[dd:item/dd:text/xhtml:article][1]/dd:item/dd:alias" />
      </article-alias>
      <alias-path>
        <xsl:value-of select="dd:item/alias-path" />
      </alias-path>
      <text>
        <xsl:choose>
          <xsl:when test="dd:item/dd:reference">
            <xsl:value-of select="dd:item/dd:reference/dest/label" />
          </xsl:when>
          <xsl:when test="dd:item/dd:object">
            <xsl:text>object has no text</xsl:text>
          </xsl:when>
          <xsl:when test="dd:item/dd:text">
            <xsl:value-of select="dd:item/markdown" />
          </xsl:when>
        </xsl:choose>
      </text>
    </summary>
    <xsl:apply-templates select="@* | node()"/>
  </xsl:template>
</xsl:stylesheet>
