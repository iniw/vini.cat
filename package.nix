{ runCommand }:

runCommand "vini.cat" { } ''
  mkdir -p "$out"
  cp -R ${./website/public}/. "$out/"
  test -s "$out/index.html"
''
