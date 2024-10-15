<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  xmlns:log="http://docdir.esg-gmbh.de/annotation/log"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  version="2.0">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
  <!-- dd:urn:uuid:daf2459a-bf65-4ea1-8a57-fcfd69d7caba?rel=implement -->
  <!-- dd:urn:uuid:03c43958-7bc5-446c-a492-f05356a1e55e?rel=implement -->

  <xsl:key name="urnName" match="dd:fragment" use="dd:name"/>

  <!-- Identity transform -->
  <xsl:template match="@* |node()">
    <xsl:copy>
      <xsl:apply-templates select="@* |node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:fragment">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
      <xsl:variable name="msg">
        <xsl:if test="count(key('urnName', dd:name))>1">
          <xhtml:p> Error: no unique ID </xhtml:p>
        </xsl:if>
      </xsl:variable>

      <xsl:if test="$msg != ''">
        <xsl:apply-templates select="." mode="annotation">
          <xsl:with-param name="text">
            <xsl:copy-of select="$msg"/>
          </xsl:with-param>
        </xsl:apply-templates>
      </xsl:if>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:fragment" mode="annotation">
    <xsl:param name="text" />
    <dda:annotation>
      <dda:alias>@check-ID</dda:alias>
      <dda:name><xsl:value-of select="dd:name" /></dda:name>
      <dda:reference>
        <xsl:text>docdir:///</xsl:text>
        <xsl:value-of select= "dd:name"/>
        <xsl:text>/</xsl:text>
        <xsl:value-of select="local-name()"/>
        <xsl:text>?rev=</xsl:text>
        <xsl:value-of select="@rev"/>
      </dda:reference>
      <dda:text><xsl:copy-of select="$text"/></dda:text>
      <dda:meta>
        <log:severity>alert</log:severity>
        <log:facility>full</log:facility>
      </dda:meta>
    </dda:annotation>
  </xsl:template>

</xsl:stylesheet>