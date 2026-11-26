###### Class yh.b (yh.b)
.class public final Lyh/b;
.super Ljava/lang/Object;

# interfaces
.implements Lxh/c;


# instance fields
.field public a:Z


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 3

    :try_start_0
    sget-object v0, Lze/i;->e:Lqf/b;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    invoke-virtual {v0, p1}, Lqf/b;->g(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_9

    :catch_9
    return-void
.end method

.method public final b(Lstudio/scillarium/ottnavigator/b;)V
    .registers 2

    return-void
.end method

.method public final c(Ljava/lang/String;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lyh/b;->a:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lmf/p;->a(Ljava/lang/String;)V

    return-void
.end method

.method public final d(Ljava/lang/Throwable;Ljava/util/Map;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lyh/b;->a:Z

    if-nez v0, :cond_6

    goto/16 :goto_f2

    :cond_6
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_46

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_14
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "prelog: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lmf/p;->a(Ljava/lang/String;)V

    goto :goto_14

    :cond_46
    sget-boolean p2, Lze/i;->b:Z

    if-eqz p2, :cond_4d

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-void

    :cond_4d
    :try_start_4d
    sget-object p2, Lmf/p;->b:Lmf/e;
    :try_end_4f
    .catch Ljava/lang/IllegalStateException; {:try_start_4d .. :try_end_4f} :catch_f2

    if-eqz p2, :cond_ea

    sget-boolean v0, Lze/i;->b:Z

    if-eqz v0, :cond_58

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-void

    :cond_58
    iget-object v0, p2, Lmf/e;->b:Lqf/b;

    iget-object v1, v0, Lqf/b;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5d
    invoke-virtual {v0}, Lqf/b;->b()V

    iget-object v0, v0, Lqf/b;->k:Lqf/a;

    if-nez v0, :cond_65

    const/4 v0, 0x0

    :cond_65
    iget-object v0, v0, Lqf/a;->g:Lze/g;

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_69
    .catchall {:try_start_5d .. :try_end_69} :catchall_e6

    monitor-exit v1

    const-string v0, ".shutdown.until.ts"

    const-string v1, "system."

    sget-object v2, Luf/a;->a:Ltf/d;

    if-eqz v2, :cond_de

    const-string v3, "system.shutdown.until.ts"

    invoke-static {v2, v3}, Landroidx/appcompat/widget/i;->a(Ltf/d;Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7c

    goto :goto_93

    :cond_7c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "CRASH_REPORT"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroidx/appcompat/widget/i;->a(Ltf/d;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_95

    :goto_93
    const/4 v0, 0x1

    goto :goto_96

    :cond_95
    const/4 v0, 0x0

    :goto_96
    if-eqz v0, :cond_9b

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-void

    :cond_9b
    iget-object v0, p2, Lmf/e;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    const/16 v1, 0x8

    if-le v0, v1, :cond_b4

    sget-object p1, Ltf/c;->a:Ltf/c;

    sub-int/2addr v0, v1

    if-ne v0, v4, :cond_f2

    new-instance p1, Landroidx/appcompat/widget/x0;

    const/4 v0, 0x6

    invoke-direct {p1, p2, v0}, Landroidx/appcompat/widget/x0;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1}, Ltf/h;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_b4
    iget-object v1, p2, Lmf/e;->a:Lmf/g;

    iget-object v0, p2, Lmf/e;->b:Lqf/b;

    invoke-virtual {v0}, Lqf/b;->c()Lze/h;

    move-result-object v4

    iget-object v0, p2, Lmf/e;->c:Lqf/c;

    invoke-virtual {v0}, Lqf/c;->c()Ljava/util/List;

    move-result-object v5

    iget-object v0, p2, Lmf/e;->d:Lmf/l;

    iget-object v0, v0, Lmf/l;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    sget-object v6, Ldc/v;->a:Ldc/v;

    const/4 v2, 0x2

    move-object v3, p1

    invoke-virtual/range {v1 .. v7}, Lmf/g;->b(ILjava/lang/Throwable;Lze/h;Ljava/util/List;Ljava/util/Map;Ljava/util/List;)Lmf/c;

    move-result-object p1

    if-eqz p1, :cond_f2

    new-instance v0, Lcom/applovin/impl/ma;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p2, p1}, Lcom/applovin/impl/ma;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Ltf/h;->b(Ljava/lang/Runnable;)V

    return-void

    :cond_de
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Tracer settings are not initialized."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_e6
    move-exception v0

    move-object p1, v0

    monitor-exit v1

    throw p1

    :cond_ea
    :try_start_ea
    const-string p1, "Required value was null."

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_f2
    .catch Ljava/lang/IllegalStateException; {:try_start_ea .. :try_end_f2} :catch_f2

    :catch_f2
    :cond_f2
    :goto_f2
    return-void
.end method

.method public final setEnabled(Z)V
    .registers 2

    iput-boolean p1, p0, Lyh/b;->a:Z

    return-void
.end method
