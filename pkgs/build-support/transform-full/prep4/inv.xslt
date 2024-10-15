<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  version="1.1">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
  <xsl:include href="project_inv.xslt"/>

  <xsl:template match="@data-dd-idx"/>
  <xsl:template match="@data-dd-idx-type"/>
  <xsl:template match="@data-dd-section-idx"/>
  <xsl:template match="@data-dd-section-lvl"/>
  <xsl:template match="@data-dd-fragment-idx"/>
  <xsl:template match="@data-dd-table-idx"/>
  <xsl:template match="@data-dd-table-sub-lvl"/>
  <xsl:template match="@data-dd-figure-idx"/>
  <xsl:template match="@data-dd-figure-sub-lvl"/>
  <xsl:template match="@data-dd-prelim-idx"/>
  <xsl:template match="@data-dd-prelim-sub-lvl"/>
  <xsl:template match="@data-dd-reference-idx"/>

  <xsl:template match="dd:text//*/xhtml:a[@data-dd-auto-label='true']/text()"/>

  <xsl:template match="dd:text//*/xhtml:a[@data-dd-auto-label='true']/@data-dd-def"/>

  <xsl:template match="dda:text//*/xhtml:a[@data-dd-auto-label='true']/text()"/>

  <xsl:template match="dda:text//*/xhtml:a[@data-dd-auto-label='true']/@data-dd-def"/>

  <xsl:template match="dda:annotation[dda:alias/text()='@auto-label-link']"/>

  <xsl:template match="dd:text//*/xhtml:*[@data-dd-placeholder='referenced-docs' or @data-dd-placeholder='applicable-docs']/xhtml:dl[@class='bibliography']"/>

  <xsl:template match="dd:text//*/xhtml:*[@data-dd-placeholder='definitions']/xhtml:dl"/>

  <xsl:template match="dd:text//*/xhtml:*[@data-dd-placeholder='relation-rows']/xhtml:tr"/>

  <xsl:template match="dd:text//*/xhtml:*[@data-dd-placeholder='relation-tree']/xhtml:*"/>

  <xsl:template match="dd:text//*/xhtml:*[@data-dd-placeholder='abbreviation-rows']/xhtml:tr"/>

  <xsl:template match="dd:text//*/xhtml:*[@data-dd-placeholder='glossary']/xhtml:dl"/>

  <xsl:template match="markdown"/>

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

</xsl:stylesheet>
