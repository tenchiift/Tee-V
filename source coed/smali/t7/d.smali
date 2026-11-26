###### Class t7.d (t7.d)
.class public abstract Lt7/d;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/Object;

.field public static b:Lt7/q0;

.field public static c:Landroid/os/HandlerThread;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lt7/d;->a:Ljava/lang/Object;

    return-void
.end method

.method public static a()Landroid/os/HandlerThread;
    .registers 4

    sget-object v0, Lt7/d;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lt7/d;->c:Landroid/os/HandlerThread;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :catchall_9
    move-exception v1

    goto :goto_1d

    :cond_b
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "GoogleApiHandler"

    const/16 v3, 0x9

    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lt7/d;->c:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    sget-object v1, Lt7/d;->c:Landroid/os/HandlerThread;

    monitor-exit v0

    return-object v1

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_9

    throw v1
.end method


# virtual methods
.method public final b(Ljava/lang/String;Landroid/content/ServiceConnection;Z)V
    .registers 7

    new-instance v0, Lt7/n0;

    invoke-direct {v0, p1, p3}, Lt7/n0;-><init>(Ljava/lang/String;Z)V

    move-object p1, p0

    check-cast p1, Lt7/q0;

    const-string p3, "ServiceConnection must not be null"

    invoke-static {p2, p3}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p3, p1, Lt7/q0;->d:Ljava/util/HashMap;

    monitor-enter p3

    :try_start_10
    iget-object v1, p1, Lt7/q0;->d:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lt7/o0;

    if-eqz v1, :cond_63

    iget-object v2, v1, Lt7/o0;->a:Ljava/util/HashMap;

    invoke-virtual {v2, p2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    iget-object v2, v1, Lt7/o0;->a:Ljava/util/HashMap;

    invoke-virtual {v2, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, v1, Lt7/o0;->a:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_40

    iget-object p2, p1, Lt7/q0;->f:Lg8/e;

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    iget-object v0, p1, Lt7/q0;->f:Lg8/e;

    iget-wide v1, p1, Lt7/q0;->h:J

    invoke-virtual {v0, p2, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_40

    :catchall_3e
    move-exception p1

    goto :goto_84

    :cond_40
    :goto_40
    monitor-exit p3

    return-void

    :cond_42
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Lt7/n0;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x4c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Trying to unbind a GmsServiceConnection  that was not bound before.  config="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_63
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Lt7/n0;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x32

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Nonexistent connection status for service config: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_84
    monitor-exit p3
    :try_end_85
    .catchall {:try_start_10 .. :try_end_85} :catchall_3e

    throw p1
.end method

.method public abstract c(Lt7/n0;Lt7/g0;Ljava/lang/String;Ljava/util/concurrent/Executor;)Z
.end method
