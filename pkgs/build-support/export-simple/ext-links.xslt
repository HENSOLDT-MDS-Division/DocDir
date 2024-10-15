<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  version="2.0">
  <xsl:output method="xml" indent="no"/>

  <xsl:key name="extObj" match="dd:fragment/dd:item/dd:reference/url/path[1]" use="."/>
  <xsl:template match="/">
    <extO>
      <xsl:for-each select="//dd:fragment/dd:item/dd:reference/url[query/extObj/text() != '']/path[1][generate-id()
                                       = generate-id(key('extObj',.)[1])]">
          <xsl:if test="../schema='docdir'">
            <ref><xsl:value-of select="../../../dd:reference/raw"/></ref>
          </xsl:if>
      </xsl:for-each>
    </extO>
  </xsl:template>
</xsl:stylesheet>
