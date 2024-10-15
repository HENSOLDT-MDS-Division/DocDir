<xsl:stylesheet
  version="2.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:self-path-maker="http://self-path-maker"
  exclude-result-prefixes="self-path-maker">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>

  <xsl:function name="self-path-maker:mkAliasPath">
    <xsl:param name="ancestorFrag" as="item()*" />
    <alias-path>
      <xsl:for-each select="$ancestorFrag/../ancestor::dd:fragment[boolean(ancestor::dd:fragment)]/dd:item/dd:alias">
        <xsl:value-of select="text()" />
        <xsl:text>/</xsl:text>
      </xsl:for-each>
      <xsl:value-of select="$ancestorFrag/dd:item/dd:alias" />
    </alias-path>
  </xsl:function>
  
</xsl:stylesheet>
