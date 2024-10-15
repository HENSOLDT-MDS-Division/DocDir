{ pandocWrapper }:
let
  mini-pipeline = src: {
    pdf = pandocWrapper.mkDerivation {
      inherit src;
    };
    html = pandocWrapper.mkDerivation {
      inherit src;
      output = "document.html";
      extraArgs = [ "--self-contained" ];
    };
    docx = pandocWrapper.mkDerivation {
      inherit src;
      output = "document.docx";
      # clear pdf defaults
      extraArgs = [];
    };
  };
in
{
  ExampleDoc = mini-pipeline ./ExampleDoc;
}
