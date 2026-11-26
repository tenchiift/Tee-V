###### Class q9.s (q9.s)
.class public Lq9/s;
.super Lq9/u;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lq9/u<",
        "TK;TV;>;"
    }
.end annotation


# virtual methods
.method public final b(Ljava/lang/String;)Lq9/r;
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    iget-object v0, p0, Lq9/u;->d:Lq9/t;

    invoke-virtual {v0, p1}, Lq9/t;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq9/r;

    if-nez p1, :cond_e

    sget-object p1, Lq9/r;->b:Lq9/r$b;

    sget-object p1, Lq9/l0;->e:Lq9/l0;

    :cond_e
    return-object p1
.end method

###### Class q9.s.a (q9.s$a)
.class public final Lq9/s$a;
.super Lq9/u$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lq9/u$a<",
        "TK;TV;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lq9/l;->k()Lq9/l;

    move-result-object v0

    iput-object v0, p0, Lq9/u$a;->a:Lq9/l;

    return-void
.end method


# virtual methods
.method public final a()Lq9/s;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/s<",
            "TK;TV;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/u$a;->a:Lq9/l;

    invoke-virtual {v0}, Lq9/l;->entrySet()Ljava/util/Set;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/AbstractCollection;

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    sget-object v0, Lq9/o;->e:Lq9/o;

    return-object v0

    :cond_12
    check-cast v0, Lq9/l$a;

    iget-object v1, v0, Lq9/l$a;->a:Lq9/l;

    iget v1, v1, Lq9/l;->h:I

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0}, Lq9/l$a;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_22
    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_65

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-static {v4}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_22

    add-int/lit8 v6, v3, 0x1

    mul-int/lit8 v7, v6, 0x2

    array-length v8, v1

    if-le v7, v8, :cond_52

    array-length v8, v1

    invoke-static {v8, v7}, Lq9/p$b;->a(II)I

    move-result v7

    invoke-static {v1, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    :cond_52
    invoke-static {v5, v4}, La4/b;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    mul-int/lit8 v3, v3, 0x2

    aput-object v5, v1, v3

    add-int/lit8 v3, v3, 0x1

    aput-object v4, v1, v3

    invoke-virtual {v4}, Ljava/util/AbstractCollection;->size()I

    move-result v3

    add-int/2addr v3, v2

    move v2, v3

    move v3, v6

    goto :goto_22

    :cond_65
    new-instance v0, Lq9/s;

    invoke-static {v3, v1}, Lq9/m0;->r(I[Ljava/lang/Object;)Lq9/m0;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Lq9/u;-><init>(Lq9/t;I)V

    return-object v0
.end method

.method public final varargs b(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 6

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iget-object v0, p0, Lq9/u$a;->a:Lq9/l;

    invoke-virtual {v0, p1}, Lq9/l;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    if-eqz v1, :cond_23

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_12
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, La4/b;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_23
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2e

    :cond_2d
    return-void

    :cond_2e
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_33
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v2}, La4/b;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_33

    :cond_44
    invoke-virtual {v0, p1, v1}, Lq9/l;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
