{
  outputs = { self }: { a."b.c".d = "quoted"; a.b.c.d = "plain"; };
}
