###### Class t7.p0 (t7.p0)
.class public final Lt7/p0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic a:Lt7/q0;


# direct methods
.method public synthetic constructor <init>(Lt7/q0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt7/p0;->a:Lt7/q0;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .registers 9

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_68

    if-eq v0, v2, :cond_9

    return v1

    :cond_9
    iget-object v0, p0, Lt7/p0;->a:Lt7/q0;

    iget-object v0, v0, Lt7/q0;->d:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lt7/n0;

    iget-object v1, p0, Lt7/p0;->a:Lt7/q0;

    iget-object v1, v1, Lt7/q0;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lt7/o0;

    if-eqz v1, :cond_64

    iget v3, v1, Lt7/o0;->b:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_64

    const-string v3, "GmsClientSupervisor"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, 0x2f

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v5, "Timeout waiting for ServiceConnection callback "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/Exception;

    invoke-direct {v4}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v3, v1, Lt7/o0;->f:Landroid/content/ComponentName;

    if-nez v3, :cond_53

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    goto :goto_53

    :catchall_51
    move-exception p1

    goto :goto_66

    :cond_53
    :goto_53
    if-nez v3, :cond_61

    new-instance v3, Landroid/content/ComponentName;

    iget-object p1, p1, Lt7/n0;->b:Ljava/lang/String;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    const-string v4, "unknown"

    invoke-direct {v3, p1, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_61
    invoke-virtual {v1, v3}, Lt7/o0;->onServiceDisconnected(Landroid/content/ComponentName;)V

    :cond_64
    monitor-exit v0

    return v2

    :goto_66
    monitor-exit v0
    :try_end_67
    .catchall {:try_start_e .. :try_end_67} :catchall_51

    throw p1

    :cond_68
    iget-object v0, p0, Lt7/p0;->a:Lt7/q0;

    iget-object v0, v0, Lt7/q0;->d:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_6d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lt7/n0;

    iget-object v3, p0, Lt7/p0;->a:Lt7/q0;

    iget-object v3, v3, Lt7/q0;->d:Ljava/util/HashMap;

    invoke-virtual {v3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lt7/o0;

    if-eqz v3, :cond_aa

    iget-object v4, v3, Lt7/o0;->a:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_aa

    iget-boolean v4, v3, Lt7/o0;->c:Z

    if-eqz v4, :cond_a0

    iget-object v4, v3, Lt7/o0;->g:Lt7/q0;

    iget-object v4, v4, Lt7/q0;->f:Lg8/e;

    iget-object v5, v3, Lt7/o0;->e:Lt7/n0;

    invoke-virtual {v4, v2, v5}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v4, v3, Lt7/o0;->g:Lt7/q0;

    iget-object v5, v4, Lt7/q0;->g:Lw7/a;

    iget-object v4, v4, Lt7/q0;->e:Landroid/content/Context;

    invoke-virtual {v5, v4, v3}, Lw7/a;->b(Landroid/content/Context;Landroid/content/ServiceConnection;)V

    iput-boolean v1, v3, Lt7/o0;->c:Z

    const/4 v1, 0x2

    iput v1, v3, Lt7/o0;->b:I

    :cond_a0
    iget-object v1, p0, Lt7/p0;->a:Lt7/q0;

    iget-object v1, v1, Lt7/q0;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_aa

    :catchall_a8
    move-exception p1

    goto :goto_ac

    :cond_aa
    :goto_aa
    monitor-exit v0

    return v2

    :goto_ac
    monitor-exit v0
    :try_end_ad
    .catchall {:try_start_6d .. :try_end_ad} :catchall_a8

    throw p1
.end method
