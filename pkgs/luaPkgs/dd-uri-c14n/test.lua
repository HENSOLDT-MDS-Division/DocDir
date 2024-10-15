local c14n = require "dd.uri-c14n"

-- add /fragment
assert(c14n.c14n("docdir:///abc") == "docdir:///abc/fragment")

-- replace dd:
assert(c14n.c14n("dd:abc/def") == "docdir:///abc/def")

-- identity with /fragment
assert(c14n.c14n("docdir:///abc/fragment") == "docdir:///abc/fragment")

-- identity complex
assert(c14n.c14n("docdir:///abc/def?a=b&c=d") == "docdir:///abc/def?a=b&c=d")
