<xsl:stylesheet
  version="2.0"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  xmlns:lnk-label-maker="http://lnk-label-maker"
  xmlns:self-path-maker="http://self-path-maker"
  exclude-result-prefixes="self-path-maker">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
  <xsl:include href="self-path-maker.xslt"/>

  <!-- dd:urn:uuid:37bc93ba-44d6-4e70-b790-1d329f90807f?rel=implement -->
  <xsl:function name="lnk-label-maker:mkLnkLabel">
    <xsl:param name="toFrag" as="item()*" />
    <xsl:param name="isLocal" as="xs:boolean" />
    <xsl:choose>
      <xsl:when test="$toFrag/dd:item/dd:meta/dd:shortName/text() != ''">
        <xsl:value-of select="$toFrag/dd:item/dd:meta/dd:shortName"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:if test="not($isLocal)">
          <xsl:variable name="src" select="$toFrag/ancestor-or-self::dd:fragment[dd:item/dd:text/xhtml:article][1]/dd:item/dd:alias"/>
          <xsl:value-of select="concat('[',$src,']',if ($toFrag/dd:item/dd:text/xhtml:article) then '' else ' ')"/>
        </xsl:if>
        <xsl:if test="$toFrag/dd:item/dd:text/xhtml:article and $isLocal">
          <xsl:value-of select="$toFrag/dd:item/dd:alias"/>
        </xsl:if>
        <xsl:if test="not($toFrag/dd:item/dd:text/xhtml:article)">
          <xsl:variable name="type">
            <xsl:value-of select="$toFrag/dd:item/dd:text/xhtml:*[1]/@data-dd-idx-type"/>
            <xsl:value-of select="$toFrag/dd:item/dd:object/xhtml:*[1]/@data-dd-idx-type"/>
            <xsl:value-of select="$toFrag/dd:item/dd:reference/xhtml:*[1]/@data-dd-idx-type"/>
          </xsl:variable>
          <xsl:choose>
            <xsl:when test="$toFrag/dd:item/dd:aliasScope = 'article'">
              <xsl:value-of select="$toFrag/dd:item/dd:alias/text()"/>
            </xsl:when>
            <xsl:when test="$type='T'">
              <xsl:variable name="tableIdx" select="$toFrag/dd:item/dd:text/xhtml:*[1]/@data-dd-idx"/>
              <xsl:value-of select="if (contains($tableIdx,'-')) then 'T' else 'Table '"/>
              <xsl:value-of select="$tableIdx"/>
            </xsl:when>
            <xsl:when test="$type='F'">
              <xsl:text>Figure </xsl:text>
              <xsl:value-of select="$toFrag/dd:item/dd:text/xhtml:*[1]/@data-dd-figure-idx"/>
              <xsl:value-of select="$toFrag/dd:item/dd:object/xhtml:*[1]/@data-dd-figure-idx"/>
            </xsl:when>
            <xsl:when test="$type='R'">
              <xsl:text>R</xsl:text>
              <xsl:value-of select="$toFrag/dd:item/dd:text/xhtml:*[1]/@data-dd-reference-idx"/>
              <xsl:value-of select="$toFrag/dd:item/dd:object/xhtml:*[1]/@data-dd-reference-idx"/>
              <xsl:value-of select="$toFrag/dd:item/dd:reference/xhtml:*[1]/@data-dd-reference-idx"/>
            </xsl:when>
            <xsl:when test="$type='P'">
              <xsl:text>P</xsl:text>
              <xsl:value-of select="$toFrag/dd:item/dd:text/xhtml:*[1]/@data-dd-prelim-idx"/>
              <xsl:value-of select="$toFrag/dd:item/dd:object/xhtml:*[1]/@data-dd-prelim-idx"/>
              <xsl:value-of select="$toFrag/dd:item/dd:reference/xhtml:*[1]/@data-dd-prelim-idx"/>
            </xsl:when>
            <xsl:otherwise>
              <xsl:text>§ </xsl:text>
              <xsl:value-of select="$toFrag/dd:item/dd:text/xhtml:*[1]/@data-dd-idx"/>
              <xsl:value-of select="$toFrag/dd:item/dd:object/xhtml:*[1]/@data-dd-idx"/>
              <xsl:value-of select="$toFrag/dd:item/dd:reference/xhtml:*[1]/@data-dd-idx"/>
              <xsl:if test="$toFrag/dd:item/dd:text/xhtml:section/xhtml:h1">
                <xsl:text> </xsl:text>
                <xsl:value-of select="$toFrag/dd:item/dd:text/xhtml:section/xhtml:h1"/>
              </xsl:if>
            </xsl:otherwise>
          </xsl:choose>
          <xsl:if test="contains($toFrag/dd:item/dd:text/xhtml:*[1]/@data-dd-idx,'-') and not($toFrag/dd:item/dd:aliasScope = 'article')">
            <xsl:text> </xsl:text>
            <xsl:value-of select="$toFrag/dd:item/dd:alias/text()"/>
          </xsl:if>
        </xsl:if>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:function>

</xsl:stylesheet>
