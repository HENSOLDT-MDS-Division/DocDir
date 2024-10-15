<xsl:stylesheet
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  version="2.0">
  <xsl:output method="xml" indent="no" />

  <xsl:template match="dd:fragment">
    <children>
      <name><xsl:value-of select="dd:item/dd:alias" /></name>
      <count>
        <fragment type="integer">
          <xsl:value-of select="1" />
        </fragment>
        <reference type="integer">
          <xsl:value-of select="count(dd:item/dd:reference)" />
        </reference>
        <object type="integer">
          <xsl:value-of select="count(dd:item/dd:object)" />
        </object>
        <text type="integer">
          <xsl:value-of select="count(dd:item/dd:text)" />
        </text>
        <text-article type="integer">
          <xsl:value-of select="count(dd:item/dd:text//xhtml:article)" />
        </text-article>
        <text-section type="integer">
          <xsl:value-of select="count(dd:item/dd:text//xhtml:section)" />
        </text-section>
        <text-table type="integer">
          <xsl:value-of select="count(dd:item/dd:text//xhtml:table)" />
        </text-table>
        <text-figure type="integer">
          <xsl:value-of select="count(dd:item/dd:text//xhtml:figure)" />
        </text-figure>
        <relation-relations type="integer">
          <xsl:value-of select="count(dd:item/dd:relations/dd:relation[@ddsrc='relations' and not(url/query/dir/text() = 'inverse')])" />
        </relation-relations>
        <relation-text type="integer">
          <xsl:value-of select="count(dd:item/dd:relations/dd:relation[@ddsrc='text' and not(url/query/dir/text() = 'inverse')])" />
        </relation-text>
        <annotation type="integer">
          <xsl:value-of select="count(dda:annotation) + count(dd:item/dda:annotation)" />
        </annotation>
      </count>
      <xsl:apply-templates select="dd:subfragments/dd:fragment" />
    </children>
  </xsl:template>

</xsl:stylesheet>
