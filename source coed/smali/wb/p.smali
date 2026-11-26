###### Class wb.p (wb.p)
.class public final Lwb/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;


# instance fields
.field public a:Lcom/applovin/impl/sdk/b0;

.field public b:Lcom/applovin/impl/sdk/b0;


# virtual methods
.method public final declared-synchronized a()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/p;->b:Lcom/applovin/impl/sdk/b0;

    iput-object v0, p0, Lwb/p;->a:Lcom/applovin/impl/sdk/b0;

    const/4 v1, 0x0

    iput-object v1, p0, Lwb/p;->b:Lcom/applovin/impl/sdk/b0;

    if-eqz v0, :cond_16

    invoke-static {}, Lwb/n;->a()Ljava/util/concurrent/Executor;

    move-result-object v0

    iget-object v1, p0, Lwb/p;->a:Lcom/applovin/impl/sdk/b0;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    goto :goto_16

    :catchall_14
    move-exception v0

    goto :goto_18

    :cond_16
    :goto_16
    monitor-exit p0

    return-void

    :goto_18
    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_14

    throw v0
.end method

.method public final declared-synchronized execute(Ljava/lang/Runnable;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lwb/p;->a:Lcom/applovin/impl/sdk/b0;

    if-nez v0, :cond_19

    new-instance v0, Lcom/applovin/impl/sdk/b0;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0, p1}, Lcom/applovin/impl/sdk/b0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lwb/p;->a:Lcom/applovin/impl/sdk/b0;

    invoke-static {}, Lwb/n;->a()Ljava/util/concurrent/Executor;

    move-result-object p1

    iget-object v0, p0, Lwb/p;->a:Lcom/applovin/impl/sdk/b0;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_25

    :catchall_17
    move-exception p1

    goto :goto_27

    :cond_19
    iget-object v0, p0, Lwb/p;->b:Lcom/applovin/impl/sdk/b0;

    if-nez v0, :cond_25

    new-instance v0, Lcom/applovin/impl/sdk/b0;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0, p1}, Lcom/applovin/impl/sdk/b0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lwb/p;->b:Lcom/applovin/impl/sdk/b0;
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_17

    :cond_25
    :goto_25
    monitor-exit p0

    return-void

    :goto_27
    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_17

    throw p1
.end method
