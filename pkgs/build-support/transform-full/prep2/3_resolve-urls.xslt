<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:saxon="http://saxon.sf.net/"
  xmlns:self-path-maker="http://self-path-maker"
  exclude-result-prefixes="self-path-maker"
  version="2.0">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes" />
  <xsl:include href="self-path-maker.xslt"/>
  <xsl:include href="project.xslt"/>

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:key name="lookup" match="dd:fragment" use="dd:name" />

  <xsl:template match="dd:reference|dd:relation">
    <xsl:variable name="urn" select="url/path[1]" />
    <xsl:variable name="type" select="url/path[2]" />
    <xsl:variable name="hit" select="key('lookup', $urn)" />
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
      <dest>
        <available><xsl:value-of select="boolean($hit)"/></available>
        <good-revision>
          <xsl:choose>
            <xsl:when test="not(url/query/rev)">
              <xsl:text>na</xsl:text>
            </xsl:when>
            <xsl:when test="$type = 'item'">
              <xsl:value-of select="if(url/query/rev = $hit/dd:item/@rev) then 'good' else 'broken'" />
            </xsl:when>
            <xsl:when test="$type = 'subfragments'">
              <xsl:value-of select="if(url/query/rev = $hit/dd:subfragments/@rev) then 'good' else 'broken'" />
            </xsl:when>
            <xsl:when test="$type = 'fragment'">
              <xsl:value-of select="if(url/query/rev = $hit/@rev) then 'good' else 'broken'"/>
            </xsl:when>
          </xsl:choose>
        </good-revision>
        <xsl:variable name="alias-path"><xsl:sequence select="self-path-maker:mkAliasPath($hit)"/></xsl:variable>
        <xsl:copy-of select="$alias-path"/>
        <shortName><xsl:value-of select="$hit/dd:item/dd:meta/dd:shortName" /></shortName>
        <label>
          <xsl:choose>
            <xsl:when test="@ddlnklabel!=''">
              <xsl:value-of select="@ddlnklabel" />
            </xsl:when>
            <xsl:when test="$hit/dd:item/dd:meta/dd:shortName/text()!=''">
              <xsl:value-of select="$hit/dd:item/dd:meta/dd:shortName" />
            </xsl:when>
            <xsl:otherwise>
              <xsl:copy-of select="$alias-path/alias-path/text()" />
            </xsl:otherwise>
          </xsl:choose>
        </label>
        <summary>
          <xsl:apply-templates select="$hit" mode="relation-dest-summary" />
        </summary>
      </dest>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:fragment" mode="relation-dest-summary" priority="-1" />

</xsl:stylesheet>
