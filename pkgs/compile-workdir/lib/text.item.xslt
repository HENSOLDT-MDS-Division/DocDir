<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  version="1.1">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>

  <xsl:param name="type" />
  <xsl:param name="class" />

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template name="inner">
    <xsl:apply-templates select="@*"/>
    <xsl:if test="$class != ''">
      <xsl:attribute name="class">
        <xsl:if test="@class != ''">
          <xsl:value-of select="@class" />
          <xsl:text> </xsl:text>
        </xsl:if>
        <xsl:value-of select="$class" />
      </xsl:attribute>
    </xsl:if>
    <xsl:apply-templates select="node()"/>
    <xsl:choose>
      <xsl:when test="count(.//xhtml:*[@data-dd-placeholder='subfragments']) = 0">
        <xsl:element name="div" namespace="http://www.w3.org/1999/xhtml">
          <xsl:attribute name="data-dd-placeholder"><xsl:text>subfragments</xsl:text></xsl:attribute>
        </xsl:element>
      </xsl:when>
      <xsl:when test="count(.//xhtml:*[@data-dd-placeholder='subfragments']) > 1">
        <xsl:message terminate="yes">
          <xsl:text>one and only one subfragments placeholder in an item's text is allowed</xsl:text>
        </xsl:message>
      </xsl:when>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="xhtml:*[not(@data-dd-placeholder='subfragments')]" mode="wrap">
    <xsl:copy>
      <xsl:call-template name="inner" />
    </xsl:copy>
  </xsl:template>

  <xsl:template match="xhtml:*[not(@data-dd-placeholder='subfragments')]" mode="class">
    <xsl:copy>
      <xsl:if test="$class != ''">
        <xsl:attribute name="class">
          <xsl:value-of select="$class" />
        </xsl:attribute>
      </xsl:if>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>
  <xsl:template match="@* | node()" mode="class">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="/xhtml:body">
    <xsl:element name="text" namespace="http://docdir.esg-gmbh.de">
      <xsl:choose>
        <xsl:when test="$type != ''">
          <xsl:element name="{$type}" namespace="http://www.w3.org/1999/xhtml">
            <xsl:call-template name="inner" />
          </xsl:element>
        </xsl:when>
        <xsl:when test="./xhtml:h1">
          <xsl:element name="section" namespace="http://www.w3.org/1999/xhtml">
            <xsl:call-template name="inner" />
          </xsl:element>
        </xsl:when>
        <xsl:when test="count(./xhtml:*[not(@data-dd-placeholder='subfragments')]) = 1 and ./xhtml:*[@data-dd-placeholder='subfragments']">
          <xsl:apply-templates select="@* | node()" mode="class"/>
        </xsl:when>
        <xsl:when test="count(./xhtml:*[not(@data-dd-placeholder='subfragments')]) > 1 or ./xhtml:p or ./xhtml:*[@data-dd-placeholder]">
          <xsl:element name="div" namespace="http://www.w3.org/1999/xhtml">
            <xsl:call-template name="inner" />
          </xsl:element>
        </xsl:when>
        <xsl:otherwise>
          <xsl:apply-templates select="./xhtml:*" mode="wrap" />
        </xsl:otherwise>
      </xsl:choose>
    </xsl:element>
  </xsl:template>

</xsl:stylesheet>
