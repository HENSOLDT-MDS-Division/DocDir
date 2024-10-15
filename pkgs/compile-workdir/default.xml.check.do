redo-ifchange $(basename $2).rnc $2.xml
jing -c $(basename $2).rnc $2.xml
echo true
