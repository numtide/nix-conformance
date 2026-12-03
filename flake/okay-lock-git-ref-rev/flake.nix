{
  inputs.branch.url = "git+file://@work@/b?ref=stable";
  inputs.tag.url = "git+file://@work@/b?ref=refs/tags/v1";
  inputs.rev.url = "git+file://@work@/b?rev=@rev@";
  inputs.head.url = "git+file://@work@/b";
  outputs = { self, branch, tag, rev, head }: { result = [ branch.v tag.v rev.v head.v ]; };
}
