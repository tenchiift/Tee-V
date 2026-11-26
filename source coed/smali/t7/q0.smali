###### Class t7.q0 (t7.q0)
.class public final Lt7/q0;
.super Lt7/d;


# instance fields
.field public final d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lt7/n0;",
            "Lt7/o0;",
            ">;"
        }
    .end annotation

    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "connectionStatus"
    .end annotation
.end field

.field public final e:Landroid/content/Context;

.field public volatile f:Lg8/e;

.field public final g:Lw7/a;

.field public final h:J

.field public final i:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lt7/q0;->d:Ljava/util/HashMap;

    new-instance v0, Lt7/p0;

    invoke-direct {v0, p0}, Lt7/p0;-><init>(Lt7/q0;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lt7/q0;->e:Landroid/content/Context;

    new-instance p1, Lg8/e;

    invoke-direct {p1, p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lt7/q0;->f:Lg8/e;

    invoke-static {}, Lw7/a;->a()Lw7/a;

    move-result-object p1

    iput-object p1, p0, Lt7/q0;->g:Lw7/a;

    const-wide/16 p1, 0x1388

    iput-wide p1, p0, Lt7/q0;->h:J

    const-wide/32 p1, 0x493e0

    iput-wide p1, p0, Lt7/q0;->i:J

    return-void
.end method


# virtual methods
.method public final c(Lt7/n0;Lt7/g0;Ljava/lang/String;Ljava/util/concurrent/Executor;)Z
    .registers 9

    iget-object v0, p0, Lt7/q0;->d:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lt7/q0;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lt7/o0;

    if-nez v1, :cond_22

    new-instance v1, Lt7/o0;

    invoke-direct {v1, p0, p1}, Lt7/o0;-><init>(Lt7/q0;Lt7/n0;)V

    iget-object v2, v1, Lt7/o0;->a:Ljava/util/HashMap;

    invoke-virtual {v2, p2, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, p3, p4}, Lt7/o0;->a(Ljava/lang/String;Ljava/util/concurrent/Executor;)V

    iget-object p2, p0, Lt7/q0;->d:Ljava/util/HashMap;

    invoke-virtual {p2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_49

    :catchall_20
    move-exception p1

    goto :goto_6e

    :cond_22
    iget-object v2, p0, Lt7/q0;->f:Lg8/e;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v2, v1, Lt7/o0;->a:Ljava/util/HashMap;

    invoke-virtual {v2, p2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4d

    iget-object p1, v1, Lt7/o0;->a:Ljava/util/HashMap;

    invoke-virtual {p1, p2, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, v1, Lt7/o0;->b:I

    const/4 v2, 0x1

    if-eq p1, v2, :cond_42

    const/4 p2, 0x2

    if-eq p1, p2, :cond_3e

    goto :goto_49

    :cond_3e
    invoke-virtual {v1, p3, p4}, Lt7/o0;->a(Ljava/lang/String;Ljava/util/concurrent/Executor;)V

    goto :goto_49

    :cond_42
    iget-object p1, v1, Lt7/o0;->f:Landroid/content/ComponentName;

    iget-object p3, v1, Lt7/o0;->d:Landroid/os/IBinder;

    invoke-virtual {p2, p1, p3}, Lt7/g0;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    :goto_49
    iget-boolean p1, v1, Lt7/o0;->c:Z

    monitor-exit v0

    return p1

    :cond_4d
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Lt7/n0;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    add-int/lit8 p3, p3, 0x51

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p3, "Trying to bind a GmsServiceConnection that was already connected before.  config="

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :goto_6e
    monitor-exit v0
    :try_end_6f
    .catchall {:try_start_3 .. :try_end_6f} :catchall_20

    throw p1
.end method
