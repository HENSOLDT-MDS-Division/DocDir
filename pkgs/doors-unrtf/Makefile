.PHONY: all

all: Text+Markdown.conf RTF+Markdown.conf

common.conf.in:
	lua gen-unicode2utf8-conf > $@

%.conf: %.conf.in common.conf.in
	cat $< common.conf.in > $@
