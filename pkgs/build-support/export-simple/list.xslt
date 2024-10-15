<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  xmlns:log="http://docdir.esg-gmbh.de/annotation/log"
  version="2.0">
  <!-- dd:urn:uuid:918bc091-2da7-4719-bbb5-1f2ef845e664?rel=implement -->

  <xsl:output indent="no"/>

  <xsl:template match="@* | node()" priority="-1" />

  <xsl:template match="@*" mode="column">
    <xsl:value-of select="."/>
  </xsl:template>

  <xsl:template match="node()" mode="column">
    <xsl:element name="{translate(name(.),':','-')}">
      <xsl:value-of select="." separator=" "/>
    </xsl:element>
  </xsl:template>

  <xsl:template name="item-index">
    <xsl:value-of select="dd:text/xhtml:*[1]/@data-dd-idx-type" />
    <xsl:value-of select="dd:text/xhtml:*[1]/@data-dd-idx" />
    <xsl:value-of select="dd:object/xhtml:*[1]/@data-dd-idx-type" />
    <xsl:value-of select="dd:object/xhtml:*[1]/@data-dd-idx" />
    <xsl:value-of select="dd:reference/@data-dd-idx-type" />
    <xsl:value-of select="dd:reference/@data-dd-idx" />
  </xsl:template>

  <xsl:template match="dd:relation" mode="column">
    <xsl:value-of select="dest/label"/>
    <xsl:text> &amp;</xsl:text>
    <xsl:value-of select="url/query/rel"/>
    <xsl:text>, &#10;</xsl:text>
  </xsl:template>

  <xsl:template match="dd:item">
    <item>
      <xsl:choose>
        <xsl:when test="not(dd:text/xhtml:article)">
          <index><xsl:call-template name="item-index"/></index>
        </xsl:when>
        <xsl:otherwise>
          <xsl:apply-templates select="dd:alias" mode="column"/>
        </xsl:otherwise>
      </xsl:choose>
      <xsl:apply-templates select="markdown" mode="column"/>
      <relations>
        <xsl:apply-templates select="dd:relations/dd:relation[not(url/query/dir) or url/query/text() != 'inverse']" mode="column"/>
      </relations>
      <xsl:apply-templates select="dd:name" mode="column"/>
      <xsl:apply-templates select="alias-path" mode="column"/>
      <xsl:apply-templates select="dd:meta/*" mode="column"/>
    </item>
  </xsl:template>

  <xsl:template match="dd:fragment[not(dd:item/dd:text/xhtml:article)]">
    <xsl:apply-templates select="dd:item | dd:subfragments/dd:fragment"/>
  </xsl:template>

  <xsl:template match="dd:fragment[dd:item/dd:text/xhtml:article and not(dd:subfragments/dd:fragment/dd:item/dd:text/xhtml:article)]">
    <article name="{dd:item/dd:alias}">
      <xsl:apply-templates select="dd:item | dd:subfragments/dd:fragment"/>
    </article>
  </xsl:template>

  <xsl:template match="dd:fragment[dd:subfragments/dd:fragment/dd:item/dd:text/xhtml:article]">
    <xsl:apply-templates select="dd:subfragments/dd:fragment"/>
  </xsl:template>

  <xsl:template match="document-node()">
    <articles>
      <xsl:apply-templates select="dd:fragment[dd:item/dd:text/xhtml:article]"/>
    </articles>
  </xsl:template>

</xsl:stylesheet>
