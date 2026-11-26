###### Class zf.e (zf.e)
.class public abstract Lzf/e;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static c(Lag/c0;ZLzf/a;)Lokhttp3/Request;
    .registers 6

    if-nez p1, :cond_28

    iget-object v0, p2, Lzf/a;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_c

    :cond_28
    sget-object v0, Lbg/f;->a:Lbg/f;

    iget-object p0, p0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lzf/b;

    invoke-direct {v0, p1, p2}, Lzf/b;-><init>(ZLzf/a;)V

    const/4 p1, 0x2

    const/4 p2, 0x0

    invoke-static {p0, p2, v0, p1}, Lbg/f;->m(Ljava/lang/String;Ljava/util/Map;Lzf/b;I)Lokhttp3/Request;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract a(Lzf/a;Lpc/p;Lpc/l;)V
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
.end method

.method public b(Lzf/g;)V
    .registers 8

    new-instance v0, Lzf/a;

    new-instance v1, Lcc/j;

    const-string v2, "version"

    const-string v3, "0"

    invoke-direct {v1, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lcc/j;

    const-string v3, "token"

    const-string v4, "n"

    invoke-direct {v2, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lcc/j;

    const-string v5, "flavor"

    invoke-direct {v3, v5, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x3

    new-array v4, v4, [Lcc/j;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const/4 v1, 0x2

    aput-object v3, v4, v1

    invoke-static {v4}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v2

    const/4 v3, 0x5

    const/4 v4, 0x0

    const-string v5, "hello"

    invoke-direct {v0, v4, v5, v3, v2}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    new-instance v2, Lah/g1;

    invoke-direct {v2, p1, v1}, Lah/g1;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Ljh/e;

    const/16 v3, 0x9

    invoke-direct {v1, p1, v3}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0, v0, v2, v1}, Lzf/e;->a(Lzf/a;Lpc/p;Lpc/l;)V

    return-void
.end method

###### Class zf.b (zf.b)
.class public final synthetic Lzf/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lzf/a;


# direct methods
.method public synthetic constructor <init>(ZLzf/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lzf/b;->a:Z

    iput-object p2, p0, Lzf/b;->b:Lzf/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Lokhttp3/Request$Builder;

    iget-boolean v0, p0, Lzf/b;->a:Z

    if-eqz v0, :cond_43

    new-instance v0, Lokhttp3/MultipartBody$Builder;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1, v2}, Lokhttp3/MultipartBody$Builder;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/g;)V

    sget-object v1, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v0, v1}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    move-result-object v0

    iget-object v1, p0, Lzf/b;->b:Lzf/a;

    iget-object v1, v1, Lzf/a;->d:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    goto :goto_1f

    :cond_3b
    invoke-virtual {v0}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v0

    invoke-virtual {p1, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    goto :goto_46

    :cond_43
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    :goto_46
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
