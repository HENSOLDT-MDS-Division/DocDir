<xsl:stylesheet
  version="2.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:url-parser="http://url-parser"
  exclude-result-prefixes="url-parser">

  <xsl:function name="url-parser:parseURL">
    <xsl:param name="rawURL"/>
    <xsl:analyze-string select="$rawURL" regex="^(([^:/?#]+):)(//(([^/?#:]*)(:([0-9]+))?))?([^?#]*)?(\?([^#]*))?(#(.*))?">
      <xsl:matching-substring>
        <raw>
          <xsl:value-of select="regex-group(0)"/>
        </raw>
        <url>
          <schema><xsl:value-of select="regex-group(2)"/></schema>
          <authority><xsl:value-of select="regex-group(4)"/></authority>
          <domain><xsl:value-of select="regex-group(5)"/></domain>
          <port><xsl:value-of select="regex-group(7)"/></port>

           <!-- Split path string -->
           <xsl:for-each select="tokenize((substring-after(regex-group(8),'/')), '/')">
             <path>
               <xsl:value-of select="." />
             </path>
           </xsl:for-each>

           <!-- Split query string -->
           <query>
             <xsl:for-each select="tokenize(regex-group(10),'&amp;')">
               <xsl:variable name="node" select="substring-before(concat(.,'='), '=')"/>
               <xsl:for-each select="tokenize(substring-after(.,'='),'%2C')">
                 <xsl:element name="{$node}">
                   <xsl:value-of select="."/>
                 </xsl:element>
               </xsl:for-each>
             </xsl:for-each>
           </query>

           <fragment><xsl:value-of select="regex-group(12)"/></fragment>
         </url>
       </xsl:matching-substring>
       <xsl:non-matching-substring>
         <raw><xsl:value-of select="."/></raw>
       </xsl:non-matching-substring>
     </xsl:analyze-string>
   </xsl:function>
 </xsl:stylesheet>
