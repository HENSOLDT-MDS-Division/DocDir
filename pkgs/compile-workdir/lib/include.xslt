<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  version="2.0">
  <xsl:output method="xml" indent="no"/>

  <xsl:param name="entities" />
  <xsl:param name="annotations" />
  <xsl:param name="tgts" />

  <xsl:key name="lookup" match="tgt" use="@rev" />

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:include">
    <xsl:variable name="rev" select="text()" />
    <!-- XSLT 2.0 document changed behaviour, we have to select one base-node -->
    <xsl:variable name="ifile" select="document($rev,$entities[1])" />
    <xsl:if test="count($ifile/*) = 0">
      <xsl:message terminate="yes">
        <xsl:text>Empty file inculded while processing: </xsl:text>
        <xsl:copy-of select="parent::dd:*/dd:name"/>
      </xsl:message>
    </xsl:if>
    <xsl:element name="{name($ifile/node())}" namespace="http://docdir.esg-gmbh.de">
      <xsl:copy-of select="$ifile/*/namespace::*" />
      <xsl:apply-templates select="$ifile/*/@*" />
      <xsl:attribute name="rev">
        <xsl:value-of select="$rev" />
      </xsl:attribute>
      <xsl:apply-templates select="$ifile/*/node()" />
      <!-- check if we have annotations pointing to the current include -->
      <xsl:apply-templates select="key('lookup', $rev, $tgts)" />
    </xsl:element>
  </xsl:template>

  <!-- Copy annotations via indirection -->
  <xsl:template match="tgt">
    <xsl:variable name="rev" select="text()" />
    <!-- XSLT 2.0 document changed behaviour, we have to select one base-node -->
    <xsl:variable name="ifile" select="document($rev, $annotations[1])" />
    <xsl:element name="{name($ifile/node())}" namespace="http://docdir.esg-gmbh.de/annotation">
      <xsl:copy-of select="$ifile/*/namespace::*" />
      <xsl:apply-templates select="$ifile/*/@*" />
      <xsl:attribute name="rev">
        <xsl:value-of select="$rev" />
      </xsl:attribute>
      <xsl:apply-templates select="$ifile/*/node()" />
      <!-- check if we have annotations pointing to the current annotation -->
      <xsl:apply-templates select="key('lookup', $rev, $tgts)" />
    </xsl:element>
  </xsl:template>
</xsl:stylesheet>
