<xsl:stylesheet
  version="2.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:bib="http://docdir.esg-gmbh.de/bibliography"
  xmlns:kdm="http://docdir.esg-gmbh.de/kdm">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
  <!-- dd:urn:uuid:7a0ccddb-9c20-4eeb-a8d8-d0a24180053d?rel=implement -->

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()" />
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:meta[dd:publisher or boolean(kdm:*)]">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
      <xsl:call-template name="bib"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template name="bib">
    <xsl:if test="not(bib:type)">
      <bib:type ddsrc="auto-bib">manual</bib:type>
    </xsl:if>
    <xsl:if test="not(bib:date) and kdm:date">
      <bib:date ddsrc="auto-bib">
        <xsl:value-of select="kdm:date" />
      </bib:date>
    </xsl:if>
    <xsl:if test="not(bib:note) and kdm:number">
      <bib:note ddsrc="auto-bib">
        <xsl:value-of select="kdm:number" />
        <xsl:if test="kdm:issue">
          <xsl:text>-V</xsl:text>
          <xsl:value-of select="kdm:issue" />
        </xsl:if>
      </bib:note>
    </xsl:if>
  </xsl:template>

</xsl:stylesheet>
