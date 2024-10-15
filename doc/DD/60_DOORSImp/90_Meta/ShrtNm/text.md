# Short Name

The importer sets `dd:shortName` if the DOORS attribute `DD_Set_Short_Name` of type boolean is
  either not available
  or set to `True`.

The content of `dd:shortName` results by default from the DOORS attribute `Object Identifier`,
  but can be overwritten by defining the DOORS attribute `DD_Short_Name`.
