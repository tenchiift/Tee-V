###### Class ag.n (ag.n)
.class public final Lag/n;
.super Ljava/lang/Object;


# instance fields
.field public final a:Loe/i;

.field public final b:Loe/i;


# direct methods
.method public constructor <init>(Loe/i;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lag/n;->a:Loe/i;

    iput-object p1, p0, Lag/n;->b:Loe/i;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    iget-object v1, p0, Lag/n;->a:Loe/i;

    if-eqz v0, :cond_2c

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_2c

    :cond_e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Loe/i;->h(I)V

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lag/n;->e(Ljava/lang/String;)V

    goto :goto_1b

    :cond_2b
    return-void

    :cond_2c
    :goto_2c
    invoke-virtual {v1}, Loe/i;->q()V

    return-void
.end method

.method public final b(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lag/n;->a:Loe/i;

    if-eqz p1, :cond_3a

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_3a

    :cond_b
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Loe/i;->p(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v2}, Loe/i;->u(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lag/n;->e(Ljava/lang/String;)V

    goto :goto_1a

    :cond_39
    return-void

    :cond_3a
    :goto_3a
    invoke-virtual {v0}, Loe/i;->q()V

    return-void
.end method

.method public final c(B)V
    .registers 3

    iget-object v0, p0, Lag/n;->a:Loe/i;

    invoke-virtual {v0, p1}, Loe/i;->k(B)V

    return-void
.end method

.method public final d(I)V
    .registers 3

    iget-object v0, p0, Lag/n;->a:Loe/i;

    invoke-virtual {v0, p1}, Loe/i;->m(I)V

    return-void
.end method

.method public final e(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lag/n;->a:Loe/i;

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_19

    :cond_b
    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    array-length v1, p1

    invoke-virtual {v0, v1}, Loe/i;->i(I)V

    invoke-virtual {v0, p1}, Loe/i;->a([B)V

    return-void

    :cond_19
    :goto_19
    invoke-virtual {v0}, Loe/i;->q()V

    return-void
.end method
