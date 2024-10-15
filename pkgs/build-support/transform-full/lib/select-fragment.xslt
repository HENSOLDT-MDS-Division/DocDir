<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  version="1.1">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
  <xsl:param name='urn'/>
  <!-- dd:urn:uuid:daf2459a-bf65-4ea1-8a57-fcfd69d7caba?rel=implement -->

  <xsl:template match="/">
    <xsl:choose>
      <xsl:when test="contains($urn, ' ')">
        <dd:fragment>
          <dd:item>
            <dd:name>urn:docdir:deploy:do-not-use</dd:name>
            <dd:text xmlns="http://www.w3.org/1999/xhtml"><article><h1>Deploy Container</h1></article></dd:text>
            <dd:alias/>
            <dd:relations/>
            <dd:meta/>
          </dd:item>
          <dd:subfragments>
            <xsl:apply-templates select="@* | node()"/>
          </dd:subfragments>
        </dd:fragment>
      </xsl:when>
      <xsl:otherwise>
        <xsl:apply-templates select="@* | node()"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="dd:fragment">
    <xsl:if test="contains(concat(' ', $urn, ' '), concat(' ', dd:name/text(), ' '))">
      <xsl:copy-of select="."/>
    </xsl:if>
    <xsl:apply-templates select="@* | node()"/>
  </xsl:template>

  <xsl:template match="@* | node()">
    <xsl:apply-templates select="@* | node()"/>
  </xsl:template>

</xsl:stylesheet>
