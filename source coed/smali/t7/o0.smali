###### Class t7.o0 (t7.o0)
.class public final Lt7/o0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field public final a:Ljava/util/HashMap;

.field public b:I

.field public c:Z

.field public d:Landroid/os/IBinder;

.field public final e:Lt7/n0;

.field public f:Landroid/content/ComponentName;

.field public final synthetic g:Lt7/q0;


# direct methods
.method public constructor <init>(Lt7/q0;Lt7/n0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt7/o0;->g:Lt7/q0;

    iput-object p2, p0, Lt7/o0;->e:Lt7/n0;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lt7/o0;->a:Ljava/util/HashMap;

    const/4 p1, 0x2

    iput p1, p0, Lt7/o0;->b:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/util/concurrent/Executor;)V
    .registers 13

    const/4 v0, 0x3

    iput v0, p0, Lt7/o0;->b:I

    iget-object v0, p0, Lt7/o0;->g:Lt7/q0;

    iget-object v1, v0, Lt7/q0;->g:Lw7/a;

    iget-object v2, v0, Lt7/q0;->e:Landroid/content/Context;

    iget-object v3, p0, Lt7/o0;->e:Lt7/n0;

    const-string v4, "ConnectionStatusConfig"

    iget-object v5, v3, Lt7/n0;->a:Ljava/lang/String;

    const/4 v6, 0x0

    if-eqz v5, :cond_6f

    iget-boolean v0, v3, Lt7/n0;->d:Z

    if-eqz v0, :cond_5f

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v7, "serviceActionBundleKey"

    invoke-virtual {v0, v7, v5}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_20
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    sget-object v8, Lt7/n0;->e:Landroid/net/Uri;

    const-string v9, "serviceIntentCall"

    invoke-virtual {v7, v8, v9, v6, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_2c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_20 .. :try_end_2c} :catch_2d

    goto :goto_3c

    :catch_2d
    move-exception v0

    const-string v7, "Dynamic intent resolution failed: "

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v6

    :goto_3c
    if-nez v0, :cond_3f

    goto :goto_48

    :cond_3f
    const-string v6, "serviceResponseIntentKey"

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/content/Intent;

    :goto_48
    if-nez v6, :cond_5f

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    const-string v7, "Dynamic lookup for intent failed for action: "

    if-eqz v0, :cond_57

    invoke-virtual {v7, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5c

    :cond_57
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v7}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_5c
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5f
    if-eqz v6, :cond_63

    :goto_61
    move-object v4, v6

    goto :goto_79

    :cond_63
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v3, v3, Lt7/n0;->b:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    goto :goto_61

    :cond_6f
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, v6}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v6

    goto :goto_61

    :goto_79
    iget-object v0, p0, Lt7/o0;->e:Lt7/n0;

    iget v6, v0, Lt7/n0;->c:I

    move-object v5, p0

    move-object v3, p1

    move-object v7, p2

    invoke-virtual/range {v1 .. v7}, Lw7/a;->c(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Landroid/content/ServiceConnection;ILjava/util/concurrent/Executor;)Z

    move-result p1

    iput-boolean p1, v5, Lt7/o0;->c:Z

    if-eqz p1, :cond_9f

    iget-object p1, v5, Lt7/o0;->g:Lt7/q0;

    iget-object p1, p1, Lt7/q0;->f:Lg8/e;

    iget-object p2, v5, Lt7/o0;->e:Lt7/n0;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iget-object p2, v5, Lt7/o0;->g:Lt7/q0;

    iget-object p2, p2, Lt7/q0;->f:Lg8/e;

    iget-object v0, v5, Lt7/o0;->g:Lt7/q0;

    iget-wide v0, v0, Lt7/q0;->i:J

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    :cond_9f
    const/4 p1, 0x2

    iput p1, v5, Lt7/o0;->b:I

    :try_start_a2
    iget-object p1, v5, Lt7/o0;->g:Lt7/q0;

    iget-object p2, p1, Lt7/q0;->g:Lw7/a;

    iget-object p1, p1, Lt7/q0;->e:Landroid/content/Context;

    invoke-virtual {p2, p1, p0}, Lw7/a;->b(Landroid/content/Context;Landroid/content/ServiceConnection;)V
    :try_end_ab
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a2 .. :try_end_ab} :catch_ab

    :catch_ab
    return-void
.end method

.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 7

    iget-object v0, p0, Lt7/o0;->g:Lt7/q0;

    iget-object v0, v0, Lt7/q0;->d:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lt7/o0;->g:Lt7/q0;

    iget-object v1, v1, Lt7/q0;->f:Lg8/e;

    iget-object v2, p0, Lt7/o0;->e:Lt7/n0;

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iput-object p2, p0, Lt7/o0;->d:Landroid/os/IBinder;

    iput-object p1, p0, Lt7/o0;->f:Landroid/content/ComponentName;

    iget-object v1, p0, Lt7/o0;->a:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ServiceConnection;

    invoke-interface {v2, p1, p2}, Landroid/content/ServiceConnection;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    goto :goto_1d

    :catchall_2d
    move-exception p1

    goto :goto_33

    :cond_2f
    iput v3, p0, Lt7/o0;->b:I

    monitor-exit v0

    return-void

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_5 .. :try_end_34} :catchall_2d

    throw p1
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 6

    iget-object v0, p0, Lt7/o0;->g:Lt7/q0;

    iget-object v0, v0, Lt7/q0;->d:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lt7/o0;->g:Lt7/q0;

    iget-object v1, v1, Lt7/q0;->f:Lg8/e;

    iget-object v2, p0, Lt7/o0;->e:Lt7/n0;

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lt7/o0;->d:Landroid/os/IBinder;

    iput-object p1, p0, Lt7/o0;->f:Landroid/content/ComponentName;

    iget-object v1, p0, Lt7/o0;->a:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ServiceConnection;

    invoke-interface {v2, p1}, Landroid/content/ServiceConnection;->onServiceDisconnected(Landroid/content/ComponentName;)V

    goto :goto_1e

    :catchall_2e
    move-exception p1

    goto :goto_35

    :cond_30
    const/4 p1, 0x2

    iput p1, p0, Lt7/o0;->b:I

    monitor-exit v0

    return-void

    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_5 .. :try_end_36} :catchall_2e

    throw p1
.end method
