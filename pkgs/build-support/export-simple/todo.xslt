<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  version="2.0">

  <xsl:output indent="no"/>

  <xsl:template match="/">
    <todos>
      <xsl:apply-templates select="@* | node()"/>
    </todos>
  </xsl:template>
    <xsl:template match="dda:annotation">
        <xsl:variable name="item" select="./ancestor::dd:fragment[1]/dd:item"/>
        <xsl:if test="contains(lower-case(dda:alias), 'todo')">
          <todo>
            <name>
              <xsl:value-of select="$item/dd:name"/>
            </name>
            <rev>
              <xsl:value-of select="substring(substring-after(./dda:reference,'rev='),0,64)"/>
            </rev>
            <shortname>
              <xsl:value-of select="$item/meta/shortname"/>
            </shortname>
            <alias-path>
              <xsl:value-of select="$item/alias-path"/>
            </alias-path>
            <alias>
              <xsl:value-of select="dda:alias"/>
            </alias>
            <text>
              <xsl:value-of select="dda:text/node()[name() = 'p'][1]"/>
            </text>
          </todo>
        </xsl:if> 
    </xsl:template>
</xsl:stylesheet>
