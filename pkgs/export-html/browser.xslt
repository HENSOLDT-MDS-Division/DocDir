<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xhtml="http://www.w3.org/1999/xhtml"
  xmlns:fn="http://www.w3.org/2005/02/xpath-functions"
  xmlns:dd="http://docdir.esg-gmbh.de"
  xmlns:dda="http://docdir.esg-gmbh.de/annotation"
  xmlns:origin="http://docdir.esg-gmbh.de/annotation/origin"
  xmlns:log="http://docdir.esg-gmbh.de/annotation/log"
  xmlns:release="http://docdir.esg-gmbh.de/annotation/release"
  version="2.0">
  <xsl:output method="xml" indent="no" />
  <xsl:include href="project.xslt"/>

  <xsl:param name="version" select="''" />
  <xsl:param name="buildId" select="''" />
  <xsl:param name="deploy" select="''" />

  <!-- dd:urn:uuid:db17c26d-e144-427c-8172-eee9668ef3bd?rel=implement -->
  <xsl:param name="output" select="'multi'" />

  <xsl:key name="urn" match="dd:item" use="dd:name" />

  <xsl:template match="/dd:fragment">
    <xsl:result-document href="www/index.xml" method="xml">
      <xhtml:html xmlns="http://www.w3.org/1999/xhtml" >
        <xhtml:head>
          <xhtml:meta http-equiv="refresh" content="0; url={dd:item/dd:alias/text()}.xml" />
          <xhtml:title><xsl:value-of select="dd:item/dd:alias/text()" /></xhtml:title>
        </xhtml:head>
        <xhtml:body>
          <xhtml:p><xhtml:a href="{dd:item/dd:alias/text()}.xml">Redirect</xhtml:a></xhtml:p>
        </xhtml:body>
      </xhtml:html>
    </xsl:result-document>
    <xsl:apply-templates select="." mode="file"/>
  </xsl:template>

  <xsl:template match="dd:fragment" mode="file">
    <xsl:result-document href="{concat('www/', dd:item/dd:alias/text(), '.xml')}" method="xml">
      <xsl:apply-templates select="." mode="top-level"/>
    </xsl:result-document>
    <xsl:if test="$output = 'multi'">
      <xsl:apply-templates select="dd:subfragments/dd:fragment[dd:item/dd:text/xhtml:article]" mode="file"/>
    </xsl:if>
  </xsl:template>

  <xsl:template match="dd:fragment" mode="article">
    <xsl:apply-templates select="dd:item"/>
    <xsl:apply-templates select="." mode="details"/>
    <xsl:if test="$output = 'single'">
      <xsl:apply-templates select="dd:subfragments/dd:fragment[dd:item/dd:text/xhtml:article]" mode="article"/>
    </xsl:if>
  </xsl:template>

  <xsl:template match="dd:fragment" mode="top-level">
    <xhtml:html xmlns="http://www.w3.org/1999/xhtml" >
      <xhtml:head>
        <xhtml:link rel="stylesheet" href="style.css" type="text/css"/>
        <xhtml:script src="script.js" type="application/javascript"/>
        <xhtml:title><xsl:value-of select="dd:item/dd:alias/text()" /></xhtml:title>
      </xhtml:head>
      <xhtml:body>
        <xhtml:nav>
          <xhtml:div class="strong">
            <xsl:apply-templates select="ancestor-or-self::dd:fragment/dd:item[dd:text/xhtml:article]" mode="nav" />
          </xhtml:div>
          <xhtml:div id="breadcrumbs">
            <xsl:apply-templates select="." mode="nav-sec" />
          </xhtml:div>
        </xhtml:nav>
        <xhtml:footer>
          <!-- dd:urn:uuid:32b64315-16ca-4631-a9f7-02bbaecd3e90?rel=implement -->
          <xhtml:div>
            COMPANY CONFIDENTIAL; 
            <xsl:choose>
              <xsl:when test="$deploy='' and $version=''">
                <xhtml:span class="failed">For internal use only; </xhtml:span>
                <xsl:text>Not configured</xsl:text>
              </xsl:when>
              <xsl:when test="$deploy=''">
                <xhtml:span class="failed">For internal use only; </xhtml:span>
                <xsl:text>Version: </xsl:text>
                <xsl:value-of select="$version" />
              </xsl:when>
              <xsl:when test="$buildId=''">
                <xsl:text>Not configured</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:text>Build Id.: </xsl:text>
                <xsl:value-of select="$buildId" />
              </xsl:otherwise>
            </xsl:choose>
            <xsl:value-of select="if ((@rev = dda:annotation/dda:meta/release:hash) or count(dda:annotation/dda:meta/release:hash) = 0 ) then '' else ' -- DRAFT -- '" />
            <xhtml:span id="hydra-jobset-name" />
          </xhtml:div>
        </xhtml:footer>
        <xsl:apply-templates select="." mode="article" />
      </xhtml:body>
    </xhtml:html>
  </xsl:template>

  <xsl:template match="dd:fragment">
    <xsl:apply-templates select="dd:item[not(dd:text/xhtml:article)]"/>
  </xsl:template>

  <xsl:template match="dd:fragment" mode="details">
    <xsl:apply-templates select="dd:item" mode="details"/>
    <xsl:apply-templates select="dd:subfragments/dd:fragment[not(dd:item/dd:text/xhtml:article)]" mode="details"/>
  </xsl:template>

  <xsl:template match="dd:text//xhtml:*[@data-dd-placeholder='subfragments']" priority="9">
    <xsl:variable name="frag" select="ancestor::dd:fragment[1]"/>
    <xsl:if test="$frag/dd:item/dd:text/xhtml:article">
      <xhtml:strong>Contents</xhtml:strong>
      <xsl:apply-templates select="$frag" mode="toc" />
    </xsl:if>
    <xsl:apply-templates select="$frag/dd:subfragments/dd:fragment"/>
  </xsl:template>

  <xsl:template match="dd:item">
    <xsl:if test="not(./dd:text/xhtml:tr)">
      <xsl:apply-templates select="../dda:annotation">
        <xsl:sort select="dda:alias"/>
      </xsl:apply-templates>
      <xsl:apply-templates select="dda:annotation">
        <xsl:sort select="dda:alias"/>
      </xsl:apply-templates>
    </xsl:if>
    <xsl:apply-templates select="dd:text/node()"/>
    <xsl:apply-templates select="dd:object/node()" />
    <xsl:apply-templates select="dd:reference"/>
  </xsl:template>

  <xsl:template match="dd:text/xhtml:*[not(self::xhtml:table | self::xhtml:tr)]" priority="-1">
    <xsl:copy>
      <xsl:apply-templates select="@*"/>
      <xsl:apply-templates select="parent::dd:text/parent::dd:item" mode="embed-data" />
      <xsl:apply-templates select="node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:text/xhtml:tr/*[1]">
    <xsl:copy>
      <xsl:apply-templates select="@*"/>
      <xsl:apply-templates select="../parent::dd:text/parent::dd:item" mode="embed-data" />
      <xsl:apply-templates select="node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template name="item-index">
    <xsl:value-of select="dd:text/xhtml:*[1]/@data-dd-idx-type" />
    <xsl:value-of select="dd:text/xhtml:*[1]/@data-dd-idx" />
    <xsl:value-of select="dd:object/xhtml:*[1]/@data-dd-idx-type" />
    <xsl:value-of select="dd:object/xhtml:*[1]/@data-dd-idx" />
    <xsl:value-of select="dd:reference/@data-dd-idx-type" />
    <xsl:value-of select="dd:reference/@data-dd-idx" />
  </xsl:template>

  <xsl:template match="dd:item" mode="shortName" >
    <xhtml:div onclick="onClickFrag(parentNode)">
      <xsl:attribute name="class">
        <xsl:text>shortName</xsl:text>
        <xsl:if test="../dda:annotation/dda:meta/log:severity[contains(' crit err warning ', concat(' ', text(), ' '))]">
          <xsl:text> </xsl:text><xsl:value-of select="string-join(distinct-values(../dda:annotation/dda:meta/log:severity/text()), ' ')" />
        </xsl:if>
        <xsl:if test="dda:annotation/dda:meta/log:severity[contains(' crit err warning ', concat(' ', text(), ' '))]">
          <xsl:text> </xsl:text><xsl:value-of select="string-join(distinct-values(dda:annotation/dda:meta/log:severity/text()), ' ')" />
        </xsl:if>
      </xsl:attribute>
      <xsl:choose>
        <xsl:when test="dd:meta/dd:shortName/text() != ''">
          <xsl:value-of select="dd:meta/dd:shortName" />
        </xsl:when>
        <xsl:otherwise>
          <xsl:if test="not(dd:aliasScope = 'article' or dd:text/xhtml:article)">
            <xsl:call-template name="item-index" />
            <xsl:text> | </xsl:text>
          </xsl:if>
          <xhtml:span>
            <xsl:attribute name="class">
              <xsl:text>alias</xsl:text>
              <xsl:if test="dd:aliasScope != ''">
                <xsl:text> scope-</xsl:text>
                <xsl:value-of select="dd:aliasScope" />
              </xsl:if>
              <xsl:if test="dd:text/xhtml:article">
                <xsl:text> scope-articles</xsl:text>
              </xsl:if>
            </xsl:attribute>
            <xsl:value-of select="dd:alias" />
          </xhtml:span>
        </xsl:otherwise>
      </xsl:choose>
    </xhtml:div>
  </xsl:template>

  <xsl:template match="dd:item" mode="embed-data" >
    <xhtml:div class="embedded">
      <xhtml:a class="anchor">
        <xsl:attribute name="id">
          <!-- TODO: use hash instead of name -->
          <xsl:value-of select="dd:name/text()" />
        </xsl:attribute>
      </xhtml:a>
      <xsl:apply-templates select="." mode="shortName" />
      <xhtml:div class="keyword"><xsl:value-of select="dd:name" /></xhtml:div>
    </xhtml:div>
  </xsl:template>

  <xsl:template match="dd:item" mode="details" >
    <xhtml:div class="details">
      <xsl:attribute name="id">
        <xsl:text>details@</xsl:text>
        <xsl:value-of select="dd:name/text()" />
      </xsl:attribute>
      <xhtml:div class="menu">
        <xhtml:span><xsl:text>&#x2630;</xsl:text></xhtml:span>
        <xhtml:div class="dropdown">
          <xhtml:div class="action hydra" onclick="onClickGotoLatestLink('latest','{dd:name/text()}')">
            <xsl:text>Goto Latest</xsl:text>
          </xhtml:div>
          <xhtml:div class="action hydra" onclick="onClickCopyLatestLink('latest','{dd:name/text()}')">
            <xsl:text>&#x1F4CB; </xsl:text>
            <xsl:text>Latest</xsl:text>
          </xhtml:div>
          <xhtml:div class="action hydra" onclick="onClickGotoLatestLink('configured','{dd:name/text()}')">
            <xsl:text>Goto Configured</xsl:text>
          </xhtml:div>
          <xsl:apply-templates select="(../dda:annotation|dda:annotation)" mode="details-menu" />
        </xhtml:div>
      </xhtml:div>
      <xhtml:h3>
        <xsl:text>Details </xsl:text>
        <!-- dd:urn:uuid:b151a0f2-3657-4aa5-827c-8767d5e1e070?rel=implement -->
        <xsl:if test="$version!=''">
          <xhtml:a href="#{dd:name/text()}">
            <xsl:attribute name="onclick">onClickGetLink('<xsl:value-of select="dd:name/text()"/>')</xsl:attribute>
            <xsl:text>&#x1F517;</xsl:text>
          </xhtml:a>
        </xsl:if>
      </xhtml:h3>
      <xhtml:div class="field">
        <xhtml:span class="details-key">Name:</xhtml:span>
        <xhtml:span class="limited details-value select-all"><xsl:value-of select="dd:name" /></xhtml:span>
      </xhtml:div>
      <xhtml:div class="field">
        <xhtml:span class="details-key">Alias-Path:</xhtml:span>
        <xhtml:span class="details-value">
          <xsl:for-each select="../ancestor::dd:fragment/dd:item">
            <xhtml:a>
              <xsl:apply-templates select="." mode="href" />
              <xsl:value-of select="dd:alias/text()" />
            </xhtml:a>
            <xsl:text>/</xsl:text>
          </xsl:for-each>
          <xhtml:a>
            <xsl:apply-templates select="." mode="href" />
            <xsl:value-of select="dd:alias/text()" />
          </xhtml:a>
        </xhtml:span>
      </xhtml:div>
      <xhtml:div class="field">
        <xhtml:span class="details-key">Rev. Frag.:</xhtml:span>
        <xhtml:span>
          <xsl:attribute name="class">
            <xsl:text>limited </xsl:text>
            <xsl:text>details-value </xsl:text>
            <xsl:text>select-all </xsl:text>
          </xsl:attribute>
          <xsl:value-of select="parent::dd:fragment/@rev" />
        </xhtml:span>
      </xhtml:div>
      <xhtml:div class="field">
        <xhtml:span class="details-key">Rev. Item:</xhtml:span>
        <xhtml:span>
          <xsl:attribute name="class">
            <xsl:text>limited </xsl:text>
            <xsl:text>details-value </xsl:text>
            <xsl:text>select-all </xsl:text>
          </xsl:attribute>
          <xsl:value-of select="parent::dd:fragment/dd:item/@rev" />
        </xhtml:span>
      </xhtml:div>
      <xhtml:div class="field">
        <xhtml:span class="details-key">Rev. Sub-F.:</xhtml:span>
        <xhtml:span>
          <xsl:attribute name="class">
            <xsl:text>limited </xsl:text>
            <xsl:text>details-value </xsl:text>
            <xsl:text>select-all </xsl:text>
          </xsl:attribute>
          <xsl:value-of select="parent::dd:fragment/dd:subfragments/@rev" />
        </xhtml:span>
      </xhtml:div>
      <xsl:if test="dd:text/xhtml:*[local-name() != 'article']">
        <xhtml:div class="field">
          <xhtml:span class="details-key">Index:</xhtml:span>
          <xsl:call-template name="item-index" />
          <xhtml:span class="details-value select-all">
          </xhtml:span>
        </xhtml:div>
      </xsl:if>
      <xsl:apply-templates select="dd:meta" mode="details" />
      <xsl:if test="dd:relations/dd:relation[not(url/query/dir) or url/query/text() != 'inverse']">
        <xhtml:h4>Relations</xhtml:h4>
        <xhtml:ul class="relations">
          <xsl:apply-templates select="dd:relations/dd:relation[not(url/query/dir) or url/query/text() != 'inverse']" mode="details" />
        </xhtml:ul>
      </xsl:if>
      <xsl:if test="dd:relations/dd:relation[url/query/dir/text() = 'inverse']">
        <xhtml:h4>Inverse Relations</xhtml:h4>
        <xhtml:ul class="relations">
          <xsl:apply-templates select="dd:relations/dd:relation[url/query/dir/text() = 'inverse']" mode="details" />
        </xhtml:ul>
      </xsl:if>
      <xsl:if test="(../dda:annotation|dda:annotation)[dda:meta/log:severity]">
        <xhtml:h4>Log</xhtml:h4>
        <xsl:for-each-group select="(../dda:annotation|dda:annotation)[dda:meta/log:severity]" group-by="dda:meta/log:facility">
          <xsl:sort select="dda:meta/log:facility"/>
          <xhtml:div onclick="collapseNext(this)">
            <xsl:attribute name="class">
              <xsl:text>collapseNext tbbars </xsl:text>
              <xsl:value-of select="string-join(distinct-values(current-group()/dda:meta/log:severity/text()), ' ')" />
              <xsl:text> </xsl:text>
              <xsl:value-of select="if (count(current-group()/dda:meta) &lt; 5) then 'active' else ''" />
            </xsl:attribute>
            <xsl:value-of select="current-grouping-key()" />
          </xhtml:div>
          <xhtml:div>
            <xsl:attribute name="class">
              <xsl:text>collapse </xsl:text><xsl:value-of select="if (count(current-group()/dda:meta) &lt; 5) then 'active' else ''" />
            </xsl:attribute>
            <xsl:apply-templates select="current-group()" mode="details">
              <xsl:sort select="dda:alias"/>
            </xsl:apply-templates>
          </xhtml:div>
        </xsl:for-each-group>
      </xsl:if>
      <xsl:if test="count((../dda:annotation|dda:annotation)[not(dda:meta/log:severity)]) > 0">
        <xhtml:h4>Annotations</xhtml:h4>
        <xsl:apply-templates select="(../dda:annotation|dda:annotation)[not(dda:meta/log:severity)]" mode="details">
          <xsl:sort select="dda:alias"/>
        </xsl:apply-templates>
      </xsl:if>
    </xhtml:div>
  </xsl:template>

  <xsl:template match="dd:meta" mode="details">
    <xsl:apply-templates select="dd:shortName" mode="details-meta" />
    <xsl:apply-templates select="dd:author" mode="details-meta" />
    <xsl:apply-templates select="dd:date" mode="details-meta" />
    <xsl:apply-templates select="dd:publisher" mode="details-meta" />
    <xsl:apply-templates select="dd:type" mode="details-meta" />
    <xsl:variable name="lang" select="ancestor::dd:fragment[dd:item/dd:meta/dd:language][1]/dd:item/dd:meta/dd:language" />
    <xsl:if test="boolean($lang)">
      <xhtml:div class="field">
        <xhtml:span class="details-key">
          <xsl:text>Language:</xsl:text>
        </xhtml:span>
        <xhtml:span class="details-value {if ($lang = dd:language) then '' else 'text-muted'}">
          <xsl:value-of select="$lang" />
        </xhtml:span>
      </xhtml:div>
    </xsl:if>
    <xsl:if test="dd:shortText">
      <xhtml:h4>Short Text</xhtml:h4>
      <xhtml:div class="meta">
        <xsl:value-of select="dd:shortText/text()" />
      </xhtml:div>
    </xsl:if>
    <xsl:if test="dd:view">
      <xhtml:h4>Views</xhtml:h4>
      <xhtml:ul class="views">
        <xsl:for-each select="dd:view">
          <xhtml:li><xsl:value-of select="text()" /></xhtml:li>
        </xsl:for-each>
      </xhtml:ul>
    </xsl:if>
    <xsl:if test="dd:link">
      <xhtml:h4>Links</xhtml:h4>
      <xhtml:ul class="links">
        <xsl:for-each select="dd:link">
          <xhtml:li><xhtml:a href="{dd:href/text()}" target="_blank"><xsl:value-of select="dd:label/text()" /></xhtml:a></xhtml:li>
        </xsl:for-each>
      </xhtml:ul>
    </xsl:if>
    <xsl:if test="*[not(*) and namespace-uri() != 'http://docdir.esg-gmbh.de']">
      <xhtml:h4>Custom Meta</xhtml:h4>
      <xhtml:div class="meta">
        <xsl:for-each select="*[not(*) and namespace-uri() != 'http://docdir.esg-gmbh.de']">
          <xhtml:div class="field">
            <xsl:value-of select="name()" />: <xsl:value-of select="text()" />
          </xhtml:div>
        </xsl:for-each>
      </xhtml:div>
    </xsl:if>
  </xsl:template>

  <xsl:template match="dd:author|dd:date|dd:shortName|dd:publisher|dd:type" mode="details-meta">
    <xhtml:div class="field">
      <xhtml:span class="details-key">
        <xsl:choose>
          <xsl:when test="'author'=local-name()">
            <xsl:text>Author</xsl:text>
          </xsl:when>
          <xsl:when test="'date'=local-name()">
            <xsl:text>Date</xsl:text>
          </xsl:when>
          <xsl:when test="'shortName'=local-name()">
            <xsl:text>Short Name</xsl:text>
          </xsl:when>
          <xsl:when test="'publisher'=local-name()">
            <xsl:text>Publisher</xsl:text>
          </xsl:when>
          <xsl:when test="'type'=local-name()">
            <xsl:text>Type</xsl:text>
          </xsl:when>
        </xsl:choose>
        <xsl:text>:</xsl:text>
      </xhtml:span>
      <xhtml:span class="details-value">
        <xsl:value-of select="text()" />
      </xhtml:span>
    </xhtml:div>
  </xsl:template>

  <xsl:template match="dd:item" mode="href">
    <xsl:attribute name="href">
      <xsl:if test="$output = 'multi'">
        <xsl:value-of select="ancestor::dd:fragment[dd:item/dd:text/xhtml:article][1]/dd:item/dd:alias" />
        <xsl:text>.xml</xsl:text>
      </xsl:if>
      <xsl:text>#</xsl:text>
      <xsl:value-of select="dd:name" />
    </xsl:attribute>
  </xsl:template>

  <xsl:template match="dd:relation" mode="details">
    <xsl:variable name="urn" select="url/path[1]" />
    <xsl:variable name="hit" select="key('urn', $urn)" />
    <xhtml:li class="relation rev-{dest/good-revision} {if (dest/available = 'false') then 'disabled' else ''}">
      <xhtml:a>
        <xsl:if test="dest/available/text() = 'true'">
          <xsl:apply-templates select="key('urn', url/path[1]/text())" mode="href" />
        </xsl:if>
        <xsl:choose>
          <xsl:when test="dest/label/text() != ''">
            <xsl:value-of select="dest/label/text()" /><xsl:value-of select="text()" />
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="url/path[1]/text()" /><xsl:value-of select="text()" />
          </xsl:otherwise>
        </xsl:choose>
      </xhtml:a>
      <xhtml:span class="lowlight">@<xsl:value-of select="@ddsrc" /></xhtml:span>
      <xsl:if test="url/query/rel">
        <xhtml:span class="lowlight">&amp;<xsl:value-of select="url/query/rel" /></xhtml:span>
      </xsl:if>
      <xsl:if test="dest/summary != ''">
        <xhtml:div class="lowlight"><xsl:value-of select="dest/summary" /></xhtml:div>
      </xsl:if>
      <xsl:if test="$hit/markdown != ''">
        <xhtml:div class="tooltip"><pre><xsl:value-of select="substring($hit/markdown,1,400)" /></pre></xhtml:div>
      </xsl:if>
    </xhtml:li>
  </xsl:template>

  <xsl:template match="dda:annotation" mode="details-menu" priority="-1" />

  <xsl:template match="dda:annotation[dda:meta/origin:url/text() != '']" mode="details-menu">
    <xhtml:a class="action" href="{dda:meta/origin:url/text()}">
      <xsl:text>&#x1F517; </xsl:text>
      <xsl:value-of select="dda:alias/text()" />
    </xhtml:a>
    <xsl:if test="dda:meta/origin:relative/text() != ''">
      <xhtml:div class="action" onclick="copy('{dda:meta/origin:relative/text()}')">
        <xsl:text>&#x1F4CB; </xsl:text>
        <xsl:value-of select="dda:alias/text()" />
        <xsl:text> (rel.)</xsl:text>
      </xhtml:div>
    </xsl:if>
  </xsl:template>

  <xsl:template match="dda:annotation" mode="details" priority="-2">
    <xhtml:div class="lrbars debug">
      <xhtml:span>
        <xsl:value-of select="dda:alias/text()" />
        <xsl:if test="dda:meta/dda:type != ''">
          <xsl:text> (</xsl:text>
          <xsl:value-of select="dda:meta/dda:type" />
          <xsl:text>)</xsl:text>
        </xsl:if>
      </xhtml:span>
    </xhtml:div>
  </xsl:template>

  <xsl:template match="dda:annotation[boolean(dda:text/node())]" mode="details" priority="-1">
    <xhtml:div class="lrbars debug">
      <xhtml:span class="collapseNext" onclick="collapseNext(this)">
        <xsl:value-of select="dda:alias/text()" />
        <xsl:if test="dda:meta/dda:type != ''">
          <xsl:text> (</xsl:text>
          <xsl:value-of select="dda:meta/dda:type" />
          <xsl:text>)</xsl:text>
        </xsl:if>
      </xhtml:span>
      <xhtml:div class="collapse">
        <xsl:apply-templates select="dda:text/node()" />
      </xhtml:div>
    </xhtml:div>
  </xsl:template>

  <xsl:template match="dda:annotation[dda:meta/log:severity/text() != '']" mode="details">
    <xhtml:div class="lrbars {dda:meta/log:severity/text()}">
      <xhtml:span class="collapseNext" onclick="collapseNext(this)">
        <xsl:value-of select="dda:alias/text()" />
      </xhtml:span>
      <xhtml:div class="collapse">
        <xsl:apply-templates select="dda:text/node()" />
      </xhtml:div>
    </xhtml:div>
  </xsl:template>

  <!-- identity copy (match attributes and nodes!) -->
  <xsl:template match="dd:text//@* | dd:text//* | dd:object//@* | dd:object//* | dda:text//@* | dda:text//*" priority="-2">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dda:annotation">
    <xsl:if test="dda:meta/log:severity[contains(' crit err ', concat(' ', text(), ' '))]">
      <xhtml:div class="lrbars {dda:meta/log:severity/text()}">
        <xhtml:strong class="caption"><xsl:value-of select="dda:meta/log:severity/text()" /> (<xsl:value-of select="dda:meta/log:facility/text()" />)</xhtml:strong><xhtml:br/>
        <xsl:apply-templates select="dda:text/node()" />
      </xhtml:div>
    </xsl:if>
  </xsl:template>

  <xsl:template match="dd:fragment" mode="toc" >
    <xsl:choose>
      <xsl:when test="dd:subfragments/dd:fragment/dd:item/dd:text/xhtml:article">
        <xhtml:dl class="toc">
          <xsl:apply-templates select="dd:subfragments/dd:fragment/dd:item[dd:text/xhtml:article]" mode="toc" />
        </xhtml:dl>
      </xsl:when>
      <xsl:when test="dd:subfragments/dd:fragment/dd:item/dd:text/xhtml:section">
        <xhtml:ol class="toc">
          <xsl:apply-templates select="dd:subfragments/dd:fragment/dd:item[dd:text/xhtml:section]" mode="toc" />
        </xhtml:ol>
      </xsl:when>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="dd:item" mode="toc" >
    <xsl:if test="dd:text/xhtml:section">
      <xhtml:li class="{dd:text/xhtml:section/@class}">
        <xsl:attribute name="value">
          <xsl:value-of select="tokenize(dd:text/xhtml:section/@data-dd-idx, '\.')[last()]"/>
        </xsl:attribute>
        <xsl:element name="xhtml:a" namespace="http://www.w3.org/1999/xhtml">
          <xsl:apply-templates select="." mode="href" />
          <xsl:apply-templates select="dd:text//xhtml:h1[1]/node()" mode="toc" />
        </xsl:element>
        <!-- add nested toc entries -->
        <xsl:if test="dd:text/xhtml:section and count(ancestor::dd:fragment[dd:item/dd:text/xhtml:section]) &lt; 3">
          <xhtml:ol><xsl:apply-templates select="../dd:subfragments/dd:fragment/dd:item[dd:text/xhtml:section]" mode="toc" /></xhtml:ol>
        </xsl:if>
      </xhtml:li>
    </xsl:if>
    <xsl:if test="dd:text/xhtml:article">
      <xhtml:dt>
        <xsl:apply-templates select="dd:alias/text()" mode="toc" />
      </xhtml:dt>
      <xhtml:dd>
        <xsl:element name="xhtml:a" namespace="http://www.w3.org/1999/xhtml">
          <xsl:apply-templates select="." mode="href" />
          <xsl:apply-templates select="dd:text//xhtml:h1[1]/node()" mode="toc" />
        </xsl:element>
      </xhtml:dd>
    </xsl:if>
  </xsl:template>

  <xsl:template match="dd:item/dd:text/*/xhtml:h1//*" mode="toc" >
    <xsl:apply-templates/>
  </xsl:template>

  <xsl:template match="dd:fragment" mode="nav-sec" >
    <xsl:if test="dd:subfragments/dd:fragment/dd:item/dd:text/xhtml:section">
      <xhtml:ol>
        <xsl:apply-templates select="dd:subfragments/dd:fragment/dd:item[dd:text/xhtml:section]" mode="nav-sec" />
      </xhtml:ol>
    </xsl:if>
  </xsl:template>

  <xsl:template match="dd:item" mode="nav-sec" >
    <xhtml:li>
      <xhtml:a>
        <xsl:apply-templates select="." mode="href" />
        <xsl:value-of select="tokenize(dd:text/xhtml:section/@data-dd-idx, '\.')[last()]"/>
        <xsl:text> </xsl:text>
        <xsl:value-of select="dd:alias" />
        <xhtml:div class="tooltip">
          <xsl:value-of select="dd:text/xhtml:section/@data-dd-idx"/>
          <xsl:text> </xsl:text>
          <xsl:value-of select="dd:text//xhtml:h1[1]" />
        </xhtml:div>
      </xhtml:a>
      <!-- add nested toc entries -->
      <xsl:apply-templates select="parent::dd:fragment" mode="nav-sec" />
    </xhtml:li>
  </xsl:template>

  <xsl:template match="dd:item" mode="nav" >
    <xhtml:div class="nav-item">
      <xsl:element name="xhtml:a" namespace="http://www.w3.org/1999/xhtml">
        <xsl:apply-templates select="." mode="href" />
        <xsl:value-of select="dd:alias/text()" />
      </xsl:element>
      <xhtml:div class="sections-toc">
        <xsl:apply-templates select="parent::dd:fragment" mode="toc" />
      </xhtml:div>
    </xhtml:div>
  </xsl:template>

  <xsl:template match="dd:reference">
    <xhtml:div>
      <xsl:apply-templates select="parent::dd:item" mode="embed-data" />
      <xhtml:em>
        <xsl:text>Reference </xsl:text>
        <xsl:value-of select="@data-dd-idx"/>
        <xsl:text>: </xsl:text>
      </xhtml:em>
      <xsl:element name="xhtml:a" namespace="http://www.w3.org/1999/xhtml">
        <xsl:choose>
          <xsl:when test="dest/available = 'true'">
            <xsl:apply-templates select="key('urn', url/path[1]/text())" mode="href" />
            <xsl:value-of select="dest/label"/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:attribute name="href">
              <xsl:value-of select="raw" />
            </xsl:attribute>
            <xsl:attribute name="class">
              <xsl:text>failed</xsl:text>
            </xsl:attribute>
            <xsl:text>n/a</xsl:text>
          </xsl:otherwise>
        </xsl:choose>
        <xsl:if test="url/path[2] = 'item'">
          <xsl:text>&#x2002;&#x25a0;</xsl:text>
        </xsl:if>
      </xsl:element>
      <xsl:if test="url/query/view">
        <xsl:text>&#x2002;</xsl:text>
        <xhtml:span class="lowlight"><xsl:value-of select="url/query/view" /></xhtml:span>
      </xsl:if>
    </xhtml:div>
  </xsl:template>

  <!-- Fix relative heading type and add section number -->
  <xsl:template match="xhtml:h1|xhtml:h2|xhtml:h3|xhtml:h4|xhtml:h5|xhtml:h6">
    <xsl:variable name="firstOfType" select="ancestor::dd:text//xhtml:h1[1] = ." />
    <xsl:variable name="dlvl" select="count(ancestor::dd:fragment) - 1 + number(substring(local-name(),2))" />
    <xsl:variable name="lvl" >
      <xsl:choose>
        <xsl:when test="$dlvl > 3">
          <xsl:text>3</xsl:text>
        </xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="$dlvl" />
        </xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:element name="xhtml:h{$lvl}" namespace="http://www.w3.org/1999/xhtml">
      <xsl:if test="$firstOfType and not(ancestor::dd:fragment[dd:item/dd:text/xhtml:section[contains(@class, 'prelim')]])" >
        <xsl:value-of select="ancestor::xhtml:section/@data-dd-idx" />
        <xsl:text> </xsl:text>
      </xsl:if>
      <xsl:apply-templates select="node()"/>
    </xsl:element>
  </xsl:template>

  <xsl:template match="dd:text/xhtml:table/xhtml:caption">
    <xsl:copy>
      <xsl:apply-templates select="@*"/>
      <xsl:apply-templates select="parent::xhtml:table/parent::dd:text/parent::dd:item" mode="embed-data" />
      <xhtml:strong>
        <xsl:text>Table </xsl:text>
          <xsl:value-of select="parent::xhtml:table/@data-dd-table-idx" />
        <xsl:text>: </xsl:text>
      </xhtml:strong>
      <xsl:apply-templates select="node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:text/xhtml:*//xhtml:table/xhtml:caption">
    <xsl:copy>
      <xsl:apply-templates select="@*"/>
      <xhtml:strong>
        <xsl:text>Table </xsl:text>
          <xsl:value-of select="parent::xhtml:table/@data-dd-table-idx" />
        <xsl:text>: </xsl:text>
      </xhtml:strong>
      <xsl:apply-templates select="node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:text/xhtml:*//xhtml:figcaption">
    <xsl:copy>
      <xsl:apply-templates select="@*"/>
      <xhtml:strong>
        <xsl:text>Figure </xsl:text>
          <xsl:value-of select="parent::xhtml:figure/@data-dd-figure-idx" />
        <xsl:text>: </xsl:text>
      </xhtml:strong>
      <xsl:apply-templates select="node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="dd:text/xhtml:table[not(./xhtml:caption)]">
    <xsl:copy>
      <xsl:apply-templates select="@*"/>
      <xsl:element name="caption">
        <xsl:apply-templates select="parent::dd:text/parent::dd:item" mode="embed-data" />
      </xsl:element>
      <xsl:apply-templates select="node()"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="xhtml:a[starts-with(@href, 'docdir://')]">
    <xsl:copy>
      <xsl:attribute name="data-dd-def">
        <xsl:value-of select="substring-before(concat(substring-after(@href, 'def='), '&amp;'), '&amp;')" />
      </xsl:attribute>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>
  <xsl:template match="xhtml:a[starts-with(@href, 'docdir://')]/@href">
    <xsl:apply-templates select="key('urn',concat('urn:',substring-before(concat(substring-before(concat(substring-after(., 'urn:'), '/'), '/'), '?'), '?')))" mode="href" />
  </xsl:template>

  <xsl:template match="dd:object/xhtml:img | dd:object/xhtml:object | dd:text/xhtml:dl | dd:text/xhtml:pre">
    <xsl:apply-templates select="../parent::dd:item" mode="embed-data" />
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
