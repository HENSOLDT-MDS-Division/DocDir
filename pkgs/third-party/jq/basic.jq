def optional(cond; f): if cond then f else . end;

def includedin(a): . as $in | a | any(. == $in);

def base64_values:
  if (type | inside("number boolean array string")) then @base64
  elif type == "object" then with_entries(.value |= base64_values)
  else .
  end
;

def deepMerge: reduce .[] as $item ({}; . * $item);

def padZero($max): [(range($max - length)|"0"),.] | join("");
