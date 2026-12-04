{
  outputs = { self }: {
    result = {
      inherit (self) rev shortRev revCount lastModified lastModifiedDate narHash;
      names = builtins.attrNames self;
      tracked = builtins.pathExists (self + "/tracked");
      untracked = builtins.pathExists (self + "/untracked");
      path = self.outPath;
    };
  };
}
