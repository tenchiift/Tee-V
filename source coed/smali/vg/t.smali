###### Class vg.t (vg.t)
.class public final Lvg/t;
.super Log/m;


# instance fields
.field public final b:Lcc/n;

.field public final c:Lcc/n;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Log/m;-><init>()V

    new-instance v0, Lah/m2;

    const/16 v1, 0x15

    invoke-direct {v0, p0, v1}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lvg/t;->b:Lcc/n;

    new-instance v0, Leg/a;

    const/16 v1, 0xa

    invoke-direct {v0, p0, v1}, Leg/a;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lvg/t;->c:Lcc/n;

    return-void
.end method


# virtual methods
.method public final B(Ljh/j;Lrh/p;)V
    .registers 4

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lvg/e1;->B(Ljh/j;Lrh/p;)V

    return-void
.end method

.method public final C(Lng/e;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0, p1}, Lvg/e1;->C(Lng/e;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final F()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Lvg/e1;->F()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Lah/d5$a;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lvg/e1;->G(Ljh/j;Lah/d5$a;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final H(Ljava/util/List;Lhh/o;Lhh/n;)V
    .registers 13

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p2

    invoke-static {p2}, Ldc/a0;->c(I)I

    move-result p2

    const/16 v0, 0x10

    if-ge p2, v0, :cond_10

    const/16 p2, 0x10

    :cond_10
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, p2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_19
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lng/e;

    iget-object v1, v1, Lng/e;->g:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_19

    :cond_2c
    sget-object p1, Lbg/f;->a:Lbg/f;

    iget-object p1, p0, Lvg/t;->b:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_39

    return-void

    :cond_39
    const/4 p2, 0x6

    const/4 v1, 0x0

    invoke-static {p2, p1, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    const-string p2, "api"

    invoke-static {p1, p2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string p2, "player"

    invoke-static {p1, p2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object p2, p0, Log/m;->a:Log/a0$a;

    if-eqz p2, :cond_4e

    goto :goto_4f

    :cond_4e
    move-object p2, v1

    :goto_4f
    iget-object p2, p2, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {p1, p2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object p2, p0, Log/m;->a:Log/a0$a;

    if-eqz p2, :cond_59

    move-object v1, p2

    :cond_59
    iget-object p2, v1, Log/a0$a;->g:Ljava/lang/String;

    invoke-static {p1, p2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string p2, "epg"

    invoke-static {p1, p2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string p2, "full"

    invoke-static {p1, p2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string p2, "all"

    invoke-static {p1, p2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v7, Lah/q;

    const/4 p1, 0x5

    invoke-direct {v7, p1, v0, p3}, Lah/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v8, 0x3e

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V

    invoke-virtual {p3}, Lhh/n;->b()V

    return-void
.end method

.method public final I()V
    .registers 2

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Lvg/e1;->I()V

    return-void
.end method

.method public final J()I
    .registers 2

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Log/m;->w()I

    move-result v0

    return v0
.end method

.method public final M()Z
    .registers 2

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Lvg/e1;->M()Z

    move-result v0

    return v0
.end method

.method public final N()Lvg/e1;
    .registers 2

    iget-object v0, p0, Lvg/t;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/e1;

    return-object v0
.end method

.method public final a()Log/m$a;
    .registers 2

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Lvg/e1;->a()Log/m$a;

    move-result-object v0

    return-object v0
.end method

.method public final b()Z
    .registers 2

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    return v0
.end method

.method public final d()D
    .registers 3

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Lvg/e1;->d()D

    move-result-wide v0

    return-wide v0
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0, p1}, Lvg/e1;->f(Lng/e;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final h(Lhh/o;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhh/o;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public final m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lvg/e1;->m(Lng/e;Lng/h;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final q(Ljh/j;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Ljh/j;->j:Ljava/lang/String;

    return-object p1
.end method

.method public final s()Z
    .registers 2

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Lvg/e1;->s()Z

    move-result v0

    return v0
.end method

.method public final t()Z
    .registers 2

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Lvg/e1;->t()Z

    move-result v0

    return v0
.end method

.method public final y()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lvg/t;->N()Lvg/e1;

    move-result-object v0

    invoke-virtual {v0}, Lvg/e1;->y()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
