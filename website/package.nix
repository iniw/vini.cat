{ runCommand }:

runCommand "vini.cat" { } ''
  mkdir -p "$out"
  cp -R ${./public}/. "$out/"
  test -s "$out/index.html"
''
