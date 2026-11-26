###### Class t7.g0 (t7.g0)
.class public final Lt7/g0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field public final a:I

.field public final synthetic b:Lt7/a;


# direct methods
.method public constructor <init>(Lt7/a;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt7/g0;->b:Lt7/a;

    iput p2, p0, Lt7/g0;->a:I

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6

    iget-object p1, p0, Lt7/g0;->b:Lt7/a;

    if-nez p2, :cond_8

    invoke-static {p1}, Lt7/a;->C(Lt7/a;)V

    return-void

    :cond_8
    iget-object p1, p1, Lt7/a;->h:Ljava/lang/Object;

    monitor-enter p1

    :try_start_b
    iget-object v0, p0, Lt7/g0;->b:Lt7/a;

    const-string v1, "com.google.android.gms.common.internal.IGmsServiceBroker"

    invoke-interface {p2, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    if-eqz v1, :cond_1e

    instance-of v2, v1, Lt7/e;

    if-eqz v2, :cond_1e

    check-cast v1, Lt7/e;

    goto :goto_23

    :catchall_1c
    move-exception p2

    goto :goto_3c

    :cond_1e
    new-instance v1, Lt7/a0;

    invoke-direct {v1, p2}, Lt7/a0;-><init>(Landroid/os/IBinder;)V

    :goto_23
    iput-object v1, v0, Lt7/a;->i:Lt7/e;

    monitor-exit p1
    :try_end_26
    .catchall {:try_start_b .. :try_end_26} :catchall_1c

    iget-object p1, p0, Lt7/g0;->b:Lt7/a;

    iget p2, p0, Lt7/g0;->a:I

    iget-object v0, p1, Lt7/a;->f:Lt7/d0;

    new-instance v1, Lt7/i0;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lt7/i0;-><init>(Lt7/a;I)V

    const/4 p1, 0x7

    const/4 v2, -0x1

    invoke-virtual {v0, p1, p2, v2, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :goto_3c
    :try_start_3c
    monitor-exit p1
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_1c

    throw p2
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 5

    iget-object p1, p0, Lt7/g0;->b:Lt7/a;

    iget-object p1, p1, Lt7/a;->h:Ljava/lang/Object;

    monitor-enter p1

    :try_start_5
    iget-object v0, p0, Lt7/g0;->b:Lt7/a;

    const/4 v1, 0x0

    iput-object v1, v0, Lt7/a;->i:Lt7/e;

    monitor-exit p1
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_19

    iget-object p1, v0, Lt7/a;->f:Lt7/d0;

    iget v0, p0, Lt7/g0;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x6

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_19
    move-exception v0

    :try_start_1a
    monitor-exit p1
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw v0
.end method
