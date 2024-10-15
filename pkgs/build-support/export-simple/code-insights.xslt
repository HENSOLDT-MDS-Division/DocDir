<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  xmlns:log="http://docdir.esg-gmbh.de/annotation/log"
  xmlns:origin="http://docdir.esg-gmbh.de/annotation/origin"
  xmlns:code="http://docdir.esg-gmbh.de/annotation/code-insights"
  version="2.0">
  <xsl:output indent="no" omit-xml-declaration="yes" method="xml"/>

  <xsl:function name = "log:severity-get-index">
    <xsl:param name = "sev"/>
    <xsl:value-of select="index-of(('debug', 'info', 'notice', 'warning', 'err', 'crit', 'alert'), $sev)" />
  </xsl:function>

  <xsl:function name = "log:severity-levels">
    <xsl:param name = "sev"/>
    <xsl:sequence select="('debug', 'info', 'notice', 'warning', 'err', 'crit', 'alert')[position() &gt;= log:severity-get-index($sev)]" />
  </xsl:function>

  <xsl:template match="/">
    <insights>
      <xsl:apply-templates select="@* | node()"/>
    </insights>
  </xsl:template>

  <xsl:template match="@* | node()">
    <xsl:apply-templates select="@* | node()"/>
  </xsl:template>

  <xsl:template match="dda:annotation[dda:meta/log:severity]">
    <xsl:variable name="scope" select="ancestor::dd:fragment/dda:annotation[dda:meta/code:level]"/>
    <xsl:variable name="origin" select="ancestor::dd:fragment[1]/dda:annotation[dda:meta/origin:relative]"/>
    <xsl:if test="$origin and $scope and dda:meta/log:severity = log:severity-levels(($scope/dda:meta/code:level)[1])">
      <insight>
        <xsl:attribute name="project" select="($scope/dda:meta/code:project)[1]" />
        <xsl:attribute name="repo" select="($scope/dda:meta/code:repo)[1]" />
        <xsl:call-template name="insight"/>
        <xsl:apply-templates select="$origin" mode="insight">
          <!-- TODO: Get affected files from git annotations -->
          <xsl:with-param name="filename">text.md</xsl:with-param>
        </xsl:apply-templates>
      </insight>
    </xsl:if>
  </xsl:template>

  <xsl:template name="insight">
    <message>
      <xsl:value-of select="dda:alias"/>
      <xsl:text> (</xsl:text>
      <xsl:value-of select="dda:meta/log:facility"/>
      <xsl:text>): </xsl:text>
      <xsl:variable name="norm-text" select="normalize-space(dda:text)"/>

      <xsl:choose>
        <xsl:when test="string-length($norm-text)=0">
          <xsl:text>N/A</xsl:text>
        </xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="$norm-text"/>
        </xsl:otherwise>
      </xsl:choose>
    </message>
    <severity>
      <xsl:choose>
        <xsl:when test="dda:meta/log:severity = ('err', 'crit', 'alert')">
          <xsl:text>HIGH</xsl:text>
        </xsl:when>
        <xsl:when test="dda:meta/log:severity = 'warning'">
          <xsl:text>MEDIUM</xsl:text>
        </xsl:when>
        <xsl:otherwise>
          <xsl:text>LOW</xsl:text>
        </xsl:otherwise>
      </xsl:choose>
    </severity>
  </xsl:template>

  <xsl:template match="dda:annotation[dda:meta/origin:relative]" mode="insight">
    <xsl:param name="filename"/>
    <path>
      <xsl:value-of select="dda:meta/origin:relative"/>
      <xsl:text>/</xsl:text>
      <xsl:value-of select="$filename"/>
    </path>
  </xsl:template>

</xsl:stylesheet>
