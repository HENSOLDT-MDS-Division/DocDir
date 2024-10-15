{ lib, writeText }:

xslts:

writeText "all.xslt" ''
  <xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  ${lib.concatStrings (map (x: ''
    <xsl:include href="${x}"/>
  '') xslts)}
  </xsl:stylesheet>
''
