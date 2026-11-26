###### Class zf.i (zf.i)
.class public final Lzf/i;
.super Lzf/e;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    const-wide v0, 0x8300000000L

    sget-object v2, Lxa/f;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Lzf/e;-><init>()V

    iput-object p1, p0, Lzf/i;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lzf/a;Lpc/p;Lpc/l;)V
    .registers 13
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

    const-wide v0, 0x8700000000L

    sget-object v2, Lxa/f;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x8f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x9700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x6

    iget-object v3, p0, Lzf/i;->a:Ljava/lang/String;

    invoke-static {v1, v3, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    iget-object v1, p1, Lzf/a;->d:Ljava/util/Map;

    const-wide v3, 0x9c00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p1, Lzf/a;->a:Ljava/lang/String;

    if-nez v4, :cond_3a

    const-wide v4, 0xa300000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_3a
    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0xa400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p1, Lzf/a;->b:Ljava/lang/String;

    new-instance v6, Lcc/j;

    invoke-direct {v6, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0xac00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p1, Lzf/a;->c:Z

    if-eqz v4, :cond_66

    const-wide v7, 0xb200000000L

    :goto_61
    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_6c

    :cond_66
    const-wide v7, 0xb400000000L

    goto :goto_61

    :goto_6c
    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x3

    new-array v2, v2, [Lcc/j;

    const/4 v3, 0x0

    aput-object v5, v2, v3

    const/4 v3, 0x1

    aput-object v6, v2, v3

    const/4 v5, 0x2

    aput-object v4, v2, v5

    invoke-static {v2}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v2, v1}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v2

    iput-object v2, p1, Lzf/a;->d:Ljava/util/Map;

    invoke-static {v0, v3, p1}, Lzf/e;->c(Lag/c0;ZLzf/a;)Lokhttp3/Request;

    move-result-object v0

    iput-object v1, p1, Lzf/a;->d:Ljava/util/Map;

    sget-object p1, Lbg/f;->j:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lokhttp3/OkHttpClient;

    invoke-virtual {p1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance v0, Li7/r;

    invoke-direct {v0, p2, p0, p3}, Li7/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v0}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method
