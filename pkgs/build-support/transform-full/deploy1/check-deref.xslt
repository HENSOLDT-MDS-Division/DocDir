<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  version="2.0">
  <xsl:output method="text"/>
  <!-- dd:urn:uuid:6fee46b4-34df-47b4-a99e-131280567647?rel=implement -->

  <xsl:template match="/dd:fragment">
    <xsl:variable name="NAME" select="//dd:fragment[dd:item/dd:reference]/dd:name"/>
    <xsl:if test="count($NAME) > 0">
      <xsl:message terminate="yes">
       Error: Dereferencing was not carried out successfully! References were not completely resolved.
       <xsl:value-of select="$NAME"/>
      </xsl:message>
    </xsl:if>
  </xsl:template>
</xsl:stylesheet>
