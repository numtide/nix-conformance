{
  outputs = { self }: {
    result = {
      inherit (self) dirtyRev dirtyShortRev lastModified;
      names = builtins.attrNames self;
      staged = builtins.pathExists (self + "/staged");
      untracked = builtins.pathExists (self + "/untracked");
    };
  };
}
