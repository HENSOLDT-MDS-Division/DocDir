<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:gexf="http://www.gexf.net/1.2draft"
  xmlns="http://www.gexf.net/1.2draft"
  version="2.0">
  <xsl:output method="xml" indent="no" />

  <xsl:template name="item-index">
    <xsl:value-of select="dd:item/dd:text/xhtml:*[1]/@data-dd-idx-type" />
    <xsl:value-of select="dd:item/dd:text/xhtml:*[1]/@data-dd-idx" />
    <xsl:value-of select="dd:item/dd:object/xhtml:*[1]/@data-dd-idx-type" />
    <xsl:value-of select="dd:item/dd:object/xhtml:*[1]/@data-dd-idx" />
    <xsl:value-of select="dd:item/dd:reference/@data-dd-idx-type" />
    <xsl:value-of select="dd:item/dd:reference/@data-dd-idx" />
  </xsl:template>

  <xsl:template match="/dd:fragment">
    <gexf version="1.2">
      <attributes class="node">
        <!-- dd:urn:uuid:559cfcec-0fd1-45e2-9c90-eb7dbd078ece?rel=implement -->
        <attribute id="0" title="alias-path" type="string"/>
        <attribute id="1" title="frag-rev" type="string"/>
      </attributes>
      <attributes class="edge">
        <!-- dd:urn:uuid:0625ed31-ab2a-4bab-89be-96fb807a71c5?rel=implement -->
        <attribute id="0" title="rel" type="string"/>
        <attribute id="1" title="rev" type="string"/>
        <attribute id="2" title="type" type="string"/>
        <attribute id="3" title="ddsrc" type="string"/>
      </attributes>
      <xsl:apply-templates select="dd:subfragments" />
      <edges>
        <graph mode="static" defaultedgetype="directed">
          <xsl:apply-templates select="//dd:item" />
          <xsl:apply-templates select="//dd:relation" />
        </graph>
      </edges>
    </gexf>
  </xsl:template>

  <xsl:template match="dd:subfragments">
    <nodes>
      <xsl:apply-templates select="dd:fragment" />
    </nodes>
  </xsl:template>

  <xsl:template match="dd:fragment">
    <node>
      <xsl:attribute name="id">
        <xsl:value-of select="dd:name/text()" />
      </xsl:attribute>
      <xsl:attribute name="label">
        <xsl:value-of select="ancestor::dd:fragment[dd:item/dd:text/xhtml:article][1]/dd:item/dd:alias" />
        <xsl:text>-</xsl:text>
        <xsl:call-template name="item-index" />
        <xsl:text>-</xsl:text>
        <xsl:value-of select="dd:item/dd:alias/text()" />
      </xsl:attribute>
      <attvalues>
        <attvalue for="0">
          <xsl:attribute name="value">
            <xsl:value-of select="dd:item/alias-path" />
          </xsl:attribute>
        </attvalue>
        <attvalue for="1">
          <xsl:attribute name="value">
            <xsl:value-of select="@rev" />
          </xsl:attribute>
        </attvalue>
      </attvalues>
      <xsl:apply-templates select="dd:subfragments" />
    </node>
  </xsl:template>

  <xsl:template match="dd:item">
    <xsl:if test="parent::dd:fragment/parent::dd:subfragments/parent::dd:fragment">
      <edge>
        <xsl:attribute name="source">
          <xsl:value-of select="parent::dd:fragment/parent::dd:subfragments/parent::dd:fragment/dd:name/text()" />
        </xsl:attribute>
        <xsl:attribute name="target">
          <xsl:value-of select="dd:name/text()" />
        </xsl:attribute>
        <attvalues>
          <attvalue for="2" value="fragment" />
          <attvalue for="3" value="subfragments" />
        </attvalues>
      </edge>
    </xsl:if>
  </xsl:template>

  <xsl:template match="dd:relation">
    <xsl:if test="not(url/query/dir) or url/query/text() != 'inverse'">
      <edge>
        <xsl:attribute name="source">
          <xsl:value-of select="../../dd:name/text()" />
        </xsl:attribute>
        <xsl:attribute name="target">
          <xsl:value-of select="url/path[1]/text()" />
        </xsl:attribute>
        <attvalues>
          <xsl:if test="url/query/rel">
            <attvalue for="0">
              <xsl:attribute name="value">
                <xsl:value-of select="url/query/rel" />
              </xsl:attribute>
            </attvalue>
          </xsl:if>
          <xsl:if test="url/query/rev">
            <attvalue for="1">
              <xsl:attribute name="value">
                <xsl:value-of select="url/query/rev" />
              </xsl:attribute>
            </attvalue>
          </xsl:if>
          <attvalue for="2">
            <xsl:attribute name="value">
              <xsl:value-of select="url/path[2]/text()" />
            </xsl:attribute>
          </attvalue>
          <attvalue for="3">
            <xsl:attribute name="value">
              <xsl:value-of select="@ddsrc" />
            </xsl:attribute>
          </attvalue>
        </attvalues>
      </edge>
    </xsl:if>
  </xsl:template>
</xsl:stylesheet>
