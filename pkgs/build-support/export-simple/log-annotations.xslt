<!--
must select all /fragment/*/annotation/meta/log
  if such an element exists, store also informations from
  enclosing annotation
-->

<!-- implements urn:uuid:b7c70d08-7ea2-4b61-91d9-784dbe3e5996?rel=implement -->

<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:an="http://docdir.esg-gmbh.de/annotation"
  xmlns:log="http://docdir.esg-gmbh.de/annotation/log"
  version="2.0">

  <xsl:output indent="no"/>

  <xsl:template match="an:annotation">

    <xsl:variable name="item" select="./ancestor::dd:fragment[1]/dd:item" />
    <xsl:element name="an">
      <xsl:copy-of select="$item/dd:name"/>
      <xsl:copy-of select="reference"/>
      <xsl:copy-of select="$item/alias-path"/>                                  
      <xsl:element name="item">
        <xsl:attribute name="rev">                                                  
          <xsl:value-of select="$item/@rev"/>                                             
        </xsl:attribute>  
      </xsl:element>
      <xsl:copy-of select="an:alias"/>
      <xsl:copy-of select="an:meta/log:severity"/>
      <xsl:copy-of select="an:meta/log:facility"/>
      <xsl:copy-of select="an:reference"/>
      <xsl:element name="text">
        <xsl:apply-templates select="an:text/node()"/>
      </xsl:element>
      <xsl:element name="shortname">
        <xsl:apply-templates select="$item/dd:meta/dd:shortName"/>
      </xsl:element>
    </xsl:element>
  </xsl:template>

  <xsl:template match="/">
    <annos>
      <xsl:apply-templates select="//an:annotation[an:meta/log:severity]"/>
    </annos>
  </xsl:template>

</xsl:stylesheet>
