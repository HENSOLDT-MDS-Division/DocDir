<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:jira="http://docdir.esg-gmbh.de/jira"
  version="2.0">
  <xsl:template match="dd:fragment[ancestor-or-self::dd:fragment/dd:item/dd:meta/jira:status != '']" mode="relation-dest-summary">
    <xsl:text>Status: </xsl:text>
    <xsl:value-of select="ancestor-or-self::dd:fragment/dd:item/dd:meta/jira:status" />
  </xsl:template>
</xsl:stylesheet>
