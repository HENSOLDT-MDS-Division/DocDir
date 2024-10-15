def text:
optional
( type != "string"
; ."#text"
| optional
  ( type == "array"
  ; first ))
;
