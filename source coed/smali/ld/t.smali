###### Class ld.t (ld.t)
.class public final Lld/t;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/io/Serializable;


# direct methods
.method public synthetic constructor <init>(ILjava/io/Serializable;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lld/t;->a:I

    iput-object p3, p0, Lld/t;->b:Ljava/lang/Object;

    iput-object p2, p0, Lld/t;->c:Ljava/io/Serializable;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lld/t;->a:I

    packed-switch v0, :pswitch_data_96

    iget-object v0, p0, Lld/t;->b:Ljava/lang/Object;

    check-cast v0, Lpd/q;

    iget-object v1, p0, Lld/t;->c:Ljava/io/Serializable;

    check-cast v1, Lpd/l;

    invoke-virtual {v1}, Lpd/l;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkd/q;

    iget-object v2, v0, Lpd/q;->d:Lqd/e;

    iget-object v3, v2, Lqd/e;->b:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_1a
    iget-object v4, v2, Lqd/e;->a:Ljava/util/concurrent/FutureTask;

    const/4 v5, 0x0

    if-eqz v4, :cond_3d

    invoke-virtual {v4}, Ljava/util/concurrent/FutureTask;->isDone()Z

    move-result v4
    :try_end_23
    .catchall {:try_start_1a .. :try_end_23} :catchall_35

    if-eqz v4, :cond_29

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_40

    :cond_29
    :try_start_29
    iget-boolean v4, v2, Lqd/e;->d:Z
    :try_end_2b
    .catchall {:try_start_29 .. :try_end_2b} :catchall_35

    if-nez v4, :cond_37

    :try_start_2d
    iget-object v4, v2, Lqd/e;->c:Ljava/util/concurrent/locks/Condition;

    sget-wide v5, Lqd/e;->f:J

    invoke-interface {v4, v5, v6}, Ljava/util/concurrent/locks/Condition;->awaitNanos(J)J
    :try_end_34
    .catch Ljava/lang/InterruptedException; {:try_start_2d .. :try_end_34} :catch_37
    .catchall {:try_start_2d .. :try_end_34} :catchall_35

    goto :goto_37

    :catchall_35
    move-exception v0

    goto :goto_72

    :catch_37
    :cond_37
    :goto_37
    :try_start_37
    iget-boolean v5, v2, Lqd/e;->d:Z
    :try_end_39
    .catchall {:try_start_37 .. :try_end_39} :catchall_35

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_40

    :cond_3d
    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :goto_40
    if-nez v5, :cond_49

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    goto :goto_6f

    :cond_49
    iget-object v2, v0, Lpd/q;->b:Ljava/net/MulticastSocket;

    if-eqz v2, :cond_6f

    new-instance v3, Lpd/p;

    invoke-direct {v3, v0, v1}, Lpd/p;-><init>(Lpd/q;Lkd/q;)V

    :try_start_52
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-interface {v1, v3}, Lkd/q;->f(Ljava/io/ByteArrayOutputStream;)V

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    new-instance v3, Ljava/net/DatagramPacket;

    array-length v4, v1

    iget-object v0, v0, Lpd/q;->f:Lpd/a;

    iget-object v0, v0, Lpd/a;->b:Ljava/net/InetSocketAddress;

    invoke-direct {v3, v1, v4, v0}, Ljava/net/DatagramPacket;-><init>([BILjava/net/SocketAddress;)V

    invoke-virtual {v2, v3}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_6b
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_6b} :catch_6c

    goto :goto_6f

    :catch_6c
    invoke-static {}, Landroidx/lifecycle/s;->x()V

    :cond_6f
    :goto_6f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :goto_72
    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :pswitch_76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "illegal notify argument: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lld/t;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lld/t;->c:Ljava/io/Serializable;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_76
    .end packed-switch
.end method
