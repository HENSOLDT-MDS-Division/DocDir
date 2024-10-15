<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  xmlns:dd="http://docdir.esg-gmbh.de"
  version="2.0">
  <xsl:output method="xml" indent="no" omit-xml-declaration="yes" />

  <xsl:key name="anchor" match="xhtml:a" use="ancestor::dd:text" />

  <xsl:template name="anchor-in-text-counter">
    <xsl:value-of select="count(key('anchor', ancestor::dd:text)[. &lt;&lt; current() or . is current()])"/>
  </xsl:template>

  <xsl:template match="node()" mode="level">
    <xsl:for-each select="ancestor::*">
      <xsl:if test="local-name() = 'li' or local-name() = 'dd'">
        <xsl:text>    </xsl:text>
      </xsl:if>
    </xsl:for-each>
  </xsl:template>

  <!-- Identity transform -->
  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="node()" mode="markdown">
    <xsl:apply-templates select="node()" mode="markdown"/>
  </xsl:template>

  <xsl:template match="text()" priority="1" mode="markdown">
    <xsl:value-of select="."/>
    <!-- ol/ul can start in text -->
    <xsl:if test="local-name(following-sibling::*[1]) = 'ul' or local-name(following-sibling::*[1]) = 'ol'">
      <xsl:text>&#10;</xsl:text>
      <xsl:apply-templates select="." mode="level"/>
    </xsl:if>
  </xsl:template>

  <xsl:template match="xhtml:*[@data-dd-placeholder!='']" priority="2" mode="markdown" />

  <xsl:template match="xhtml:ul" mode="markdown">
    <xsl:apply-templates select="xhtml:li" mode="markdown-ul"/>
  </xsl:template>

  <xsl:template match="xhtml:ol" mode="markdown">
    <xsl:apply-templates select="xhtml:li" mode="markdown-ol"/>
  </xsl:template>

  <xsl:template match="xhtml:li" mode="markdown-ul">
    <xsl:if test="position() != 1">
      <xsl:apply-templates select="." mode="level"/>
    </xsl:if>
    <xsl:text>-   </xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:li" mode="markdown-ol">
    <xsl:if test="position() != 1">
      <xsl:apply-templates select="." mode="level"/>
    </xsl:if>
    <xsl:value-of select="concat( position(), '.  ' )"/>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:a" mode="markdown">
    <xsl:text>[</xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>][</xsl:text>
      <xsl:call-template name="anchor-in-text-counter"></xsl:call-template>
    <xsl:text>]</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:a" mode="markdown-link">
    <xsl:text>[</xsl:text>
      <xsl:call-template name="anchor-in-text-counter"></xsl:call-template>
    <xsl:text>]: </xsl:text>
    <xsl:value-of select="@href"/>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:strong" mode="markdown">
    <xsl:text>**</xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>**</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:del" mode="markdown">
    <xsl:text>~~</xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>~~</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:em" mode="markdown">
    <xsl:text>*</xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>*</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:pre/xhtml:code" mode="markdown">
    <xsl:apply-templates select="." mode="level"/>
    <xsl:text>```&#10;</xsl:text>
    <xsl:apply-templates select="." mode="level"/>
    <!-- TODO: replace new line by new line plus level indention -->
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
    <xsl:apply-templates select="." mode="level"/>
    <xsl:text>```&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:code" mode="markdown">
    <xsl:text>`</xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>`</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:br" mode="markdown">
    <xsl:text>\&#10;</xsl:text>
    <xsl:apply-templates select="." mode="level"/>
  </xsl:template>

  <xsl:template match="xhtml:p" mode="markdown">
    <xsl:if test="position() != 1">
      <xsl:apply-templates select="." mode="level"/>
    </xsl:if>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
    <xsl:if test="not(position() = last() and local-name(parent::node()) = 'li')">
      <xsl:text>&#10;</xsl:text>
    </xsl:if>
  </xsl:template>

  <xsl:template match="xhtml:h1" mode="markdown">
    <xsl:apply-templates select="." mode="level"/>
    <xsl:text># </xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:h2" mode="markdown">
    <xsl:apply-templates select="." mode="level"/>
    <xsl:text>## </xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:h3" mode="markdown">
    <xsl:apply-templates select="." mode="level"/>
    <xsl:text>### </xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:dl" mode="markdown">
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:dt" mode="markdown">
    <xsl:apply-templates select="." mode="level"/>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:dd" mode="markdown">
    <xsl:apply-templates select="." mode="level"/>
    <xsl:text>~   </xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:figure" mode="markdown">
    <xsl:apply-templates select="." mode="level"/>
    <xsl:text>Figure </xsl:text>
    <xsl:value-of select="@data-dd-figure-idx" />
    <xsl:text>: </xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:table" mode="markdown">
    <xsl:apply-templates select="xhtml:thead | xhtml:tbody | xhtml:tfoot" mode="markdown"/>
    <xsl:apply-templates select="." mode="level"/>
    <xsl:text>: Table </xsl:text>
    <xsl:value-of select="@data-dd-table-idx" />
    <xsl:text> </xsl:text>
    <xsl:apply-templates select="xhtml:caption" mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:tr" mode="markdown">
    <xsl:apply-templates select="." mode="level"/>
    <xsl:text>|</xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>&#10;</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:td | xhtml:th" mode="markdown">
    <xsl:text> </xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text> |</xsl:text>
  </xsl:template>

  <xsl:template match="xhtml:img | xhtml:object" mode="markdown">
    <xsl:text>![</xsl:text>
    <xsl:apply-templates mode="markdown"/>
    <xsl:text>](</xsl:text>
    <xsl:value-of select="@src" />
    <xsl:value-of select="@data" />
    <xsl:text>)</xsl:text>
  </xsl:template>

  <xsl:template match="dd:item">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
      <markdown>
        <xsl:apply-templates select="dd:text/* | dd:object/*" mode="markdown"/>
        <xsl:if test="dd:text//xhtml:a">
          <xsl:text>&#10;</xsl:text>
          <xsl:apply-templates select="dd:text//xhtml:a" mode="markdown-link"/>
        </xsl:if>
      </markdown>
    </xsl:copy>
  </xsl:template>

</xsl:stylesheet>
