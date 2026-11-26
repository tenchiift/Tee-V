###### Class kg.p (kg.p)
.class public final Lkg/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(ILjava/io/Serializable;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lkg/p;->a:I

    iput-object p3, p0, Lkg/p;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/p;->c:Ljava/io/Serializable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lkg/p;->a:I

    packed-switch v0, :pswitch_data_a2

    iget-object v0, p0, Lkg/p;->b:Ljava/lang/Object;

    check-cast v0, Loh/d4;

    iget-object v1, v0, Loh/d4;->l0:Ljh/j;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    move-object v1, v2

    :cond_f
    iget-object v1, v1, Ljh/j;->d:Lag/y;

    iget-object v3, p0, Lkg/p;->c:Ljava/io/Serializable;

    check-cast v3, Ljava/lang/String;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1e
    :goto_1e
    move-object v5, v1

    check-cast v5, Lag/y$a;

    invoke-virtual {v5}, Lag/y$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_60

    invoke-virtual {v5}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljh/j;

    iget-object v6, v6, Ljh/j;->c:Lfg/c;

    invoke-virtual {v6}, Lfg/c;->g()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_1e

    check-cast v6, Ljava/lang/Iterable;

    instance-of v7, v6, Ljava/util/Collection;

    if-eqz v7, :cond_46

    move-object v7, v6

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_46

    goto :goto_1e

    :cond_46
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_4a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7, v3}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4a

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_60
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v3, v0, Loh/d4;->f0:Lmh/p;

    if-nez v3, :cond_6a

    move-object v3, v2

    :cond_6a
    iget-object v4, v0, Loh/d4;->o0:Ljh/c0;

    iget-object v0, v0, Loh/d4;->l0:Ljh/j;

    if-nez v0, :cond_71

    goto :goto_72

    :cond_71
    move-object v2, v0

    :goto_72
    invoke-virtual {v4, v2, v1}, Ljh/c0;->a(Ljh/j;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v3, v0}, Lmh/p;->i(Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_7c
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lkg/p;->b:Ljava/lang/Object;

    check-cast v1, Lhh/o;

    iget-object v1, v1, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-object v2, p0, Lkg/p;->c:Ljava/io/Serializable;

    check-cast v2, Lkotlin/jvm/internal/y;

    iget v3, v2, Lkotlin/jvm/internal/y;->a:I

    sub-int/2addr v1, v3

    const/4 v3, 0x1

    if-ge v1, v3, :cond_97

    const/4 v0, 0x0

    goto :goto_a1

    :cond_97
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    iput v3, v2, Lkotlin/jvm/internal/y;->a:I

    invoke-static {v1, v0}, Ldc/s;->t0(ILjava/util/List;)Ljava/util/List;

    move-result-object v0

    :goto_a1
    return-object v0

    :pswitch_data_a2
    .packed-switch 0x0
        :pswitch_7c
    .end packed-switch
.end method
