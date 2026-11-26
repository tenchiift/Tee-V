###### Class mf.r (mf.r)
.class public final Lmf/r;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 14

    sget-boolean p1, Lze/i;->b:Z

    if-eqz p1, :cond_7

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-void

    :cond_7
    :try_start_7
    sget-object p1, Lmf/p;->b:Lmf/e;
    :try_end_9
    .catch Ljava/lang/IllegalStateException; {:try_start_7 .. :try_end_9} :catch_b7

    if-eqz p1, :cond_af

    sget-boolean v0, Lze/i;->b:Z

    if-eqz v0, :cond_12

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-void

    :cond_12
    iget-object v0, p1, Lmf/e;->b:Lqf/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lqf/b;->d(Lqf/b;ZI)V

    sget-object v0, Luf/a;->a:Ltf/d;

    if-eqz v0, :cond_a7

    const-string v1, "system.shutdown.until.ts"

    invoke-static {v0, v1}, Landroidx/appcompat/widget/i;->a(Ltf/d;Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_2a

    goto :goto_45

    :cond_2a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "system."

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "CRASH_REPORT"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".shutdown.until.ts"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/appcompat/widget/i;->a(Ltf/d;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_46

    :goto_45
    const/4 v2, 0x1

    :cond_46
    if-eqz v2, :cond_4b

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-void

    :cond_4b
    iget-object v4, p1, Lmf/e;->a:Lmf/g;

    iget-object v0, p1, Lmf/e;->b:Lqf/b;

    invoke-virtual {v0}, Lqf/b;->c()Lze/h;

    move-result-object v7

    iget-object v0, p1, Lmf/e;->c:Lqf/c;

    invoke-virtual {v0}, Lqf/c;->c()Ljava/util/List;

    move-result-object v8

    invoke-static {}, Ljava/lang/Thread;->getAllStackTraces()Ljava/util/Map;

    move-result-object v9

    iget-object v0, p1, Lmf/e;->d:Lmf/l;

    iget-object v0, v0, Lmf/l;->h:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v10

    const/4 v5, 0x1

    move-object v6, p2

    invoke-virtual/range {v4 .. v10}, Lmf/g;->b(ILjava/lang/Throwable;Lze/h;Ljava/util/List;Ljava/util/Map;Ljava/util/List;)Lmf/c;

    move-result-object p2

    if-eqz p2, :cond_b7

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v1, Lcom/applovin/impl/mediation/x;

    invoke-direct {v1, p1, p2, v0, v3}, Lcom/applovin/impl/mediation/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v1}, Ltf/h;->b(Ljava/lang/Runnable;)V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {p2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8b

    const-wide/16 v1, 0x1388

    goto :goto_8e

    :cond_8b
    const-wide/32 v1, 0x5f5e100

    :goto_8e
    iget-object p1, p1, Lmf/e;->e:Lmf/n;

    :try_start_90
    iget-object p1, p1, Lmf/n;->a:Landroid/os/ConditionVariable;

    if-eqz p1, :cond_99

    invoke-virtual {p1, v1, v2}, Landroid/os/ConditionVariable;->block(J)Z
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_90 .. :try_end_97} :catch_98

    goto :goto_99

    :catch_98
    nop

    :cond_99
    :goto_99
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-eqz p1, :cond_a4

    sget-object p1, Ltf/c;->a:Ltf/c;

    goto :goto_b7

    :cond_a4
    sget-object p1, Ltf/c;->a:Ltf/c;

    goto :goto_b7

    :cond_a7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Tracer settings are not initialized."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_af
    :try_start_af
    const-string p1, "Required value was null."

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_b7
    .catch Ljava/lang/IllegalStateException; {:try_start_af .. :try_end_b7} :catch_b7

    :catch_b7
    :cond_b7
    :goto_b7
    return-void
.end method
