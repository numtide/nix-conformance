{
  inputs.b.url = "git+file://@work@/b";
  outputs = { self, b }: {
    result = {
      inherit (b) dirtyRev dirtyShortRev lastModified v;
      names = builtins.attrNames b;
      untracked = builtins.pathExists (b + "/untracked");
    };
  };
}
