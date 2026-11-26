###### Class zf.f (zf.f)
.class public final Lzf/f;
.super Lzf/e;


# virtual methods
.method public final a(Lzf/a;Lpc/p;Lpc/l;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lzf/a;",
            "Lpc/p<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    const-wide v0, 0x5900000000L

    sget-object v2, Lxa/f;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x6100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x6900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x6e00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x7f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    iget-object v1, p1, Lzf/a;->a:Ljava/lang/String;

    if-eqz v1, :cond_38

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    :cond_38
    iget-object v1, p1, Lzf/a;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-boolean v1, p1, Lzf/a;->c:Z

    invoke-static {v0, v1, p1}, Lzf/e;->c(Lag/c0;ZLzf/a;)Lokhttp3/Request;

    move-result-object p1

    sget-object v0, Lbg/f;->j:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance v0, Li7/r;

    invoke-direct {v0, p2, p0, p3}, Li7/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v0}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method
