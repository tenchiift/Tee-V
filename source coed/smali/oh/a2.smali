###### Class oh.a2 (oh.a2)
.class public final Loh/a2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Loh/p1;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Loh/p1;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/a2;->a:Loh/p1;

    iput-object p2, p0, Loh/a2;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget-object v0, p0, Loh/a2;->a:Loh/p1;

    iget-object v1, v0, Loh/p1;->V:Loh/p1$c;

    if-nez v1, :cond_7

    const/4 v1, 0x0

    :cond_7
    iget-object v1, v1, Loh/p1$c;->j:Lmh/p;

    iget-object v0, v0, Loh/p1;->b0:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_57

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljh/j;

    iget-object v4, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v4}, Lfg/c;->g()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_16

    check-cast v4, Ljava/lang/Iterable;

    instance-of v5, v4, Ljava/util/Collection;

    if-eqz v5, :cond_3b

    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3b

    goto :goto_16

    :cond_3b
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v6, p0, Loh/a2;->b:Ljava/lang/String;

    invoke-static {v5, v6}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3f

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_57
    invoke-virtual {v1, v2}, Lmh/p;->i(Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
