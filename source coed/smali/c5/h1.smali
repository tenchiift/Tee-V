###### Class c5.h1 (c5.h1)
.class public final Lc5/h1;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lc5/h1$b;

.field public final b:Lc5/h1$a;

.field public final c:Ld7/b;

.field public d:I

.field public e:Ljava/lang/Object;

.field public final f:Landroid/os/Looper;

.field public g:Z

.field public h:Z

.field public i:Z


# direct methods
.method public constructor <init>(Lc5/h1$a;Lc5/h1$b;Lc5/q1;ILd7/b;Landroid/os/Looper;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/h1;->b:Lc5/h1$a;

    iput-object p2, p0, Lc5/h1;->a:Lc5/h1$b;

    iput-object p6, p0, Lc5/h1;->f:Landroid/os/Looper;

    iput-object p5, p0, Lc5/h1;->c:Ld7/b;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a(J)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lc5/h1;->g:Z

    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Lc5/h1;->f:Landroid/os/Looper;

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-eq v0, v1, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Lc5/h1;->c:Ld7/b;

    invoke-interface {v0}, Ld7/b;->c()J

    move-result-wide v0

    add-long/2addr v0, p1

    :goto_1f
    iget-boolean v2, p0, Lc5/h1;->i:Z

    if-nez v2, :cond_3c

    const-wide/16 v3, 0x0

    cmp-long v5, p1, v3

    if-lez v5, :cond_3c

    iget-object v2, p0, Lc5/h1;->c:Ld7/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0, p1, p2}, Ljava/lang/Object;->wait(J)V

    iget-object p1, p0, Lc5/h1;->c:Ld7/b;

    invoke-interface {p1}, Ld7/b;->c()J

    move-result-wide p1
    :try_end_37
    .catchall {:try_start_1 .. :try_end_37} :catchall_3a

    sub-long p1, v0, p1

    goto :goto_1f

    :catchall_3a
    move-exception p1

    goto :goto_48

    :cond_3c
    if-eqz v2, :cond_40

    monitor-exit p0

    return-void

    :cond_40
    :try_start_40
    new-instance p1, Ljava/util/concurrent/TimeoutException;

    const-string p2, "Message delivery timed out."

    invoke-direct {p1, p2}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_40 .. :try_end_49} :catchall_3a

    throw p1
.end method

.method public final declared-synchronized b(Z)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lc5/h1;->h:Z

    or-int/2addr p1, v0

    iput-boolean p1, p0, Lc5/h1;->h:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lc5/h1;->i:Z

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_e

    monitor-exit p0

    return-void

    :catchall_e
    move-exception p1

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw p1
.end method

.method public final c()V
    .registers 4

    iget-boolean v0, p0, Lc5/h1;->g:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Ld7/a;->d(Z)V

    iput-boolean v1, p0, Lc5/h1;->g:Z

    iget-object v0, p0, Lc5/h1;->b:Lc5/h1$a;

    check-cast v0, Lc5/m0;

    monitor-enter v0

    :try_start_e
    iget-boolean v1, v0, Lc5/m0;->y:Z

    if-nez v1, :cond_2a

    iget-object v1, v0, Lc5/m0;->h:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_2a

    :cond_1b
    iget-object v1, v0, Lc5/m0;->g:Ld7/k;

    const/16 v2, 0xe

    invoke-interface {v1, v2, p0}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object v1

    invoke-virtual {v1}, Ld7/e0$a;->b()V
    :try_end_26
    .catchall {:try_start_e .. :try_end_26} :catchall_28

    monitor-exit v0

    return-void

    :catchall_28
    move-exception v1

    goto :goto_37

    :cond_2a
    :goto_2a
    :try_start_2a
    const-string v1, "ExoPlayerImplInternal"

    const-string v2, "Ignoring messages sent after release."

    invoke-static {v1, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lc5/h1;->b(Z)V
    :try_end_35
    .catchall {:try_start_2a .. :try_end_35} :catchall_28

    monitor-exit v0

    return-void

    :goto_37
    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_28

    throw v1
.end method

###### Class c5.h1.a (c5.h1$a)
.class public interface abstract Lc5/h1$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

###### Class c5.h1.b (c5.h1$b)
.class public interface abstract Lc5/h1$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract handleMessage(ILjava/lang/Object;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation
.end method
