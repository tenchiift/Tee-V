###### Class ld.k (ld.k)
.class public final synthetic Lld/k;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/q;


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    move-object v2, p1

    check-cast v2, Lkd/p;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    move-object v5, p3

    check-cast v5, Ljava/util/List;

    iget-object p1, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p1, Lld/m;

    iget-object p2, p1, Lld/m;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    iget-object p3, p1, Lld/m;->m:Lqd/d;

    iget-object p1, p1, Lld/m;->c:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkd/d;

    iget-object v0, p3, Lqd/d;->a:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lag/l;

    new-instance v0, Lld/u;

    invoke-direct/range {v0 .. v5}, Lld/u;-><init>(Lkd/d;Lkd/p;JLjava/util/List;)V

    invoke-virtual {v6, v0}, Lag/l;->b(Lpc/a;)Z

    goto :goto_1a

    :cond_35
    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3c

    goto :goto_8d

    :cond_3c
    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_42
    :goto_42
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    iget-object v1, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    invoke-interface {v2, v1}, Lkd/p;->d(Ljava/lang/String;)Lkd/r;

    move-result-object v5

    if-eqz v5, :cond_86

    invoke-interface {v5}, Lkd/r;->a()Z

    move-result v0

    const/4 v7, 0x1

    if-ne v0, v7, :cond_86

    if-nez v6, :cond_67

    goto :goto_86

    :cond_67
    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkd/e;

    iget-object v0, p3, Lqd/d;->a:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lag/l;

    new-instance v0, Lld/s;

    invoke-direct/range {v0 .. v6}, Lld/s;-><init>(Lkd/e;Lkd/p;JLkd/r;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lag/l;->b(Lpc/a;)Z

    goto :goto_6b

    :cond_86
    :goto_86
    new-instance v0, Lld/t;

    const/4 v5, 0x0

    invoke-direct {v0, v5, v6, v1}, Lld/t;-><init>(ILjava/io/Serializable;Ljava/lang/Object;)V

    goto :goto_42

    :cond_8d
    :goto_8d
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
