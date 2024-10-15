<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  xmlns:origin="http://docdir.esg-gmbh.de/annotation/origin"
  version="1.0">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
  <!-- dd:urn:uuid:daf2459a-bf65-4ea1-8a57-fcfd69d7caba?rel=implement -->
  <!-- dd:urn:uuid:03c43958-7bc5-446c-a492-f05356a1e55e?rel=implement -->

  <xsl:key name="urnName" match="dd:fragment" use="dd:name"/>
  <xsl:template match="dd:fragment">
    <xsl:variable name="URNs">
    <xsl:for-each select="//dd:fragment">
      <xsl:if test="count(key('urnName', dd:name))>1">
        <xsl:value-of select="dd:name"/>
        <xsl:text> (</xsl:text>
        <xsl:value-of select="dda:annotation/dda:meta/origin:url"/>
        <xsl:text>)</xsl:text>
        <xsl:text>
        </xsl:text>
      </xsl:if>
    </xsl:for-each>
    </xsl:variable>
    <xsl:if test="$URNs != ''">
      <xsl:message terminate="yes">
        Error: Not unique ID(s).
        <xsl:value-of select="$URNs"/>
      </xsl:message>
     </xsl:if>
  </xsl:template>
</xsl:stylesheet>
