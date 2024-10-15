<!-- implements urn:uuid:b4c8b510-f122-4ec2-b4b6-6404ac31fa83?rel=implement -->

<xsl:stylesheet
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:glo="http://docdir.esg-gmbh.de/glossary"
  version="2.0">

  <xsl:output indent="no"/>

  <xsl:template match="dd:item" mode="glo">
    <term>
      <xsl:value-of select="dd:meta/glo:term"/>
    </term>
    <abbr>
      <xsl:value-of select="dd:meta/glo:abbr"/>
    </abbr>
    <description>
      <xsl:value-of select="dd:meta/glo:desc"/>
    </description>
    <alias-path>
      <xsl:value-of select="alias-path"/>
    </alias-path>
    <urn>
      <xsl:value-of select="dd:name"/>
    </urn>
    <num-ignored>
      <xsl:value-of select="count(dd:relations/dd:relation[ url/query/dir/text() = 'inverse' and url/query/rel/text() = 'glo-ignore'])"/>
    </num-ignored>
  </xsl:template>

  <xsl:template match="/">
    <glo-entries>
      <xsl:for-each-group select="//dd:item[dd:meta/glo:term]" group-by="dd:meta/glo:term">
        <xsl:sort select="current-grouping-key()"/>
        <row>
          <xsl:apply-templates select="." mode="glo" />
        </row>
      </xsl:for-each-group>
    </glo-entries>
  </xsl:template>

</xsl:stylesheet>
