pkgs:
let
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  arch = pkgs.stdenv.hostPlatform.node.arch;
in
if isLinux then
  if arch == "arm64" then
    "sha256:bc1628a1c1aed58db08976fcbf7f297c9a166b6a112c09ca08c588549c4e4dec"
  else if arch == "x64" then
    "sha256:55910bef8053997c5ffd0224e87d6543a498f0ad7ac320458fb33df662217a16"
  else
    "no available binary for linux"
else if isDarwin then
  if arch == "arm64" then
    "sha256:76ed0835ec605ee7c3542325c33af358e53f75db9280eae1eea6636f62f7542e"
  else if arch == "x64" then
    "sha256:7948dfea4a74d63bfb68c700091de89dbd372e76c47ba9ce56fecb021afa430e"
  else
    "no available binary for darwin"
else
  "unmanaged platform"
