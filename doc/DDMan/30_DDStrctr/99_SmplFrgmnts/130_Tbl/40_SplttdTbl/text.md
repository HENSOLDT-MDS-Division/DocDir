# Splitted Table

A splitted table fragment can be used, if the data rows of the table needs to be traceable itself.
Thus a splitted table fragment contains multiple subfragments, each subfragment representing one table row.

A splitted table fragment is based on a [][HTMLTbl] containing a placeholder for its subfragments in the body.
A subfragment containing the data for one table row is based on a [][CSVTbl] containing just a one-liner CSV file called `text.row.csv`.

An example of a splitted table with no caption can be found in [doc/examples/WorkingDir/2_SplittedTbl/1_NoCapt/Tbl](https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir/blob/main/doc/examples/WorkingDir/2_SplittedTbl/1_NoCapt/Tbl).

An example of a splitted table with caption can be found in [doc/examples/WorkingDir/2_SplittedTbl/2_WithCapt/Tbl](https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir/blob/main/doc/examples/WorkingDir/2_SplittedTbl/2_WithCapt/Tbl).

[HTMLTbl]: dd:urn:uuid:d8444aa7-bc0c-4d1b-a061-85cf619f5b46
[CSVTbl]: dd:urn:uuid:af998558-046e-49bb-bc36-d3fa981983a5
