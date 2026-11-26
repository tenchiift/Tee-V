###### Class d7.b0 (d7.b0)
.class public final Ld7/b0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/Object;

.field public static final b:Ljava/lang/Object;

.field public static c:Z

.field public static d:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld7/b0;->a:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld7/b0;->b:Ljava/lang/Object;

    return-void
.end method

.method public static a()J
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v1, Ld7/b0;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_3 .. :try_end_4} :catchall_f6

    const-string v0, "time.android.com"

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1}, Ljava/net/DatagramSocket;-><init>()V

    const/16 v2, 0x2710

    :try_start_11
    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    const/16 v2, 0x30

    new-array v3, v2, [B

    new-instance v4, Ljava/net/DatagramPacket;

    const/16 v5, 0x7b

    invoke-direct {v4, v3, v2, v0, v5}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    const/16 v0, 0x1b

    const/4 v5, 0x0

    aput-byte v0, v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    const-wide/16 v10, 0x0

    const/16 v0, 0x18

    const/16 v12, 0x28

    cmp-long v13, v6, v10

    if-nez v13, :cond_3e

    invoke-static {v3, v12, v2, v5}, Ljava/util/Arrays;->fill([BIIB)V

    move-wide/from16 v18, v6

    const/16 v17, 0x0

    goto :goto_a7

    :cond_3e
    const-wide/16 v10, 0x3e8

    div-long v13, v6, v10
    :try_end_42
    .catchall {:try_start_11 .. :try_end_42} :catchall_ea

    invoke-static {v13, v14}, Ljava/lang/Long;->signum(J)I

    mul-long v15, v13, v10

    sub-long v15, v6, v15

    const-wide v17, 0x83aa7e80L

    add-long v13, v13, v17

    move-wide/from16 v18, v6

    const/16 v17, 0x0

    shr-long v5, v13, v0

    long-to-int v6, v5

    int-to-byte v5, v6

    :try_start_58
    aput-byte v5, v3, v12

    const/16 v5, 0x10

    shr-long v6, v13, v5

    long-to-int v7, v6

    int-to-byte v6, v7

    const/16 v7, 0x29

    aput-byte v6, v3, v7

    const/16 v7, 0x10

    const/16 v20, 0x8

    shr-long v5, v13, v20

    long-to-int v6, v5

    int-to-byte v5, v6

    const/16 v6, 0x2a

    aput-byte v5, v3, v6

    long-to-int v5, v13

    int-to-byte v5, v5

    const/16 v6, 0x2b

    aput-byte v5, v3, v6

    const-wide v5, 0x100000000L

    mul-long v15, v15, v5

    div-long/2addr v15, v10

    shr-long v5, v15, v0

    long-to-int v6, v5

    int-to-byte v5, v6

    const/16 v6, 0x2c

    aput-byte v5, v3, v6

    shr-long v5, v15, v7

    long-to-int v6, v5

    int-to-byte v5, v6

    const/16 v6, 0x2d

    aput-byte v5, v3, v6

    shr-long v5, v15, v20

    long-to-int v6, v5

    int-to-byte v5, v6

    const/16 v6, 0x2e

    aput-byte v5, v3, v6

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v5

    const-wide v10, 0x406fe00000000000L    # 255.0

    mul-double v5, v5, v10

    double-to-int v5, v5

    int-to-byte v5, v5

    const/16 v6, 0x2f

    aput-byte v5, v3, v6

    :goto_a7
    invoke-virtual {v1, v4}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    new-instance v4, Ljava/net/DatagramPacket;

    invoke-direct {v4, v3, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v1, v4}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long v6, v4, v8

    add-long v6, v6, v18

    aget-byte v2, v3, v17

    shr-int/lit8 v8, v2, 0x6

    and-int/lit8 v8, v8, 0x3

    int-to-byte v8, v8

    and-int/lit8 v2, v2, 0x7

    int-to-byte v2, v2

    const/4 v9, 0x1

    aget-byte v9, v3, v9

    and-int/lit16 v9, v9, 0xff

    invoke-static {v0, v3}, Ld7/b0;->d(I[B)J

    move-result-wide v10

    const/16 v0, 0x20

    invoke-static {v0, v3}, Ld7/b0;->d(I[B)J

    move-result-wide v13
    :try_end_d3
    .catchall {:try_start_58 .. :try_end_d3} :catchall_ea

    move-object v15, v1

    :try_start_d4
    invoke-static {v12, v3}, Ld7/b0;->d(I[B)J

    move-result-wide v0

    invoke-static {v8, v2, v9, v0, v1}, Ld7/b0;->b(BBIJ)V

    sub-long/2addr v13, v10

    sub-long/2addr v0, v6

    add-long/2addr v0, v13

    const-wide/16 v2, 0x2

    div-long/2addr v0, v2
    :try_end_e1
    .catchall {:try_start_d4 .. :try_end_e1} :catchall_e7

    add-long/2addr v6, v0

    sub-long/2addr v6, v4

    invoke-virtual {v15}, Ljava/net/DatagramSocket;->close()V

    return-wide v6

    :catchall_e7
    move-exception v0

    :goto_e8
    move-object v1, v0

    goto :goto_ed

    :catchall_ea
    move-exception v0

    move-object v15, v1

    goto :goto_e8

    :goto_ed
    :try_start_ed
    invoke-virtual {v15}, Ljava/net/DatagramSocket;->close()V
    :try_end_f0
    .catchall {:try_start_ed .. :try_end_f0} :catchall_f1

    goto :goto_f5

    :catchall_f1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f5
    throw v1

    :catchall_f6
    move-exception v0

    :try_start_f7
    monitor-exit v1
    :try_end_f8
    .catchall {:try_start_f7 .. :try_end_f8} :catchall_f6

    throw v0
.end method

.method public static b(BBIJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x3

    if-eq p0, v0, :cond_37

    const/4 p0, 0x4

    if-eq p1, p0, :cond_16

    const/4 p0, 0x5

    if-ne p1, p0, :cond_a

    goto :goto_16

    :cond_a
    new-instance p0, Ljava/io/IOException;

    const-string p2, "SNTP: Untrusted mode: "

    invoke-static {p1, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_16
    :goto_16
    if-eqz p2, :cond_2b

    const/16 p0, 0xf

    if-gt p2, p0, :cond_2b

    const-wide/16 p0, 0x0

    cmp-long p2, p3, p0

    if-eqz p2, :cond_23

    return-void

    :cond_23
    new-instance p0, Ljava/io/IOException;

    const-string p1, "SNTP: Zero transmitTime"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "SNTP: Untrusted stratum: "

    invoke-static {p2, p1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_37
    new-instance p0, Ljava/io/IOException;

    const-string p1, "SNTP: Unsynchronized server"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static c(I[B)J
    .registers 7

    aget-byte v0, p1, p0

    add-int/lit8 v1, p0, 0x1

    aget-byte v1, p1, v1

    add-int/lit8 v2, p0, 0x2

    aget-byte v2, p1, v2

    add-int/lit8 p0, p0, 0x3

    aget-byte p0, p1, p0

    and-int/lit16 p1, v0, 0x80

    const/16 v3, 0x80

    if-ne p1, v3, :cond_18

    and-int/lit8 p1, v0, 0x7f

    add-int/lit16 v0, p1, 0x80

    :cond_18
    and-int/lit16 p1, v1, 0x80

    if-ne p1, v3, :cond_20

    and-int/lit8 p1, v1, 0x7f

    add-int/lit16 v1, p1, 0x80

    :cond_20
    and-int/lit16 p1, v2, 0x80

    if-ne p1, v3, :cond_28

    and-int/lit8 p1, v2, 0x7f

    add-int/lit16 v2, p1, 0x80

    :cond_28
    and-int/lit16 p1, p0, 0x80

    if-ne p1, v3, :cond_2f

    and-int/lit8 p0, p0, 0x7f

    add-int/2addr p0, v3

    :cond_2f
    int-to-long v3, v0

    const/16 p1, 0x18

    shl-long/2addr v3, p1

    int-to-long v0, v1

    const/16 p1, 0x10

    shl-long/2addr v0, p1

    add-long/2addr v3, v0

    int-to-long v0, v2

    const/16 p1, 0x8

    shl-long/2addr v0, p1

    add-long/2addr v3, v0

    int-to-long p0, p0

    add-long/2addr v3, p0

    return-wide v3
.end method

.method public static d(I[B)J
    .registers 7

    invoke-static {p0, p1}, Ld7/b0;->c(I[B)J

    move-result-wide v0

    add-int/lit8 p0, p0, 0x4

    invoke-static {p0, p1}, Ld7/b0;->c(I[B)J

    move-result-wide p0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_15

    cmp-long v4, p0, v2

    if-nez v4, :cond_15

    return-wide v2

    :cond_15
    const-wide v2, 0x83aa7e80L

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    mul-long p0, p0, v2

    const-wide v2, 0x100000000L

    div-long/2addr p0, v2

    add-long/2addr p0, v0

    return-wide p0
.end method

###### Class d7.b0.a (d7.b0$a)
.class public final Ld7/b0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/x$a<",
        "Lc7/x$d;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld7/b0$a;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;

    return-void
.end method


# virtual methods
.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 8

    iget-object p1, p0, Ld7/b0$a;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    const-string p2, "DashMediaSource"

    const-string p3, "Failed to resolve time offset."

    invoke-static {p2, p3, p6}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    sget-object p1, Lc7/x;->e:Lc7/x$b;

    return-object p1
.end method

.method public final m(Lc7/x$d;JJZ)V
    .registers 7

    return-void
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 6

    iget-object p1, p0, Ld7/b0$a;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;

    sget-object p2, Ld7/b0;->b:Ljava/lang/Object;

    monitor-enter p2

    :try_start_5
    sget-boolean p3, Ld7/b0;->c:Z

    monitor-exit p2
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_26

    if-nez p3, :cond_22

    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/util/ConcurrentModificationException;

    invoke-direct {p3}, Ljava/util/ConcurrentModificationException;-><init>()V

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    const-string p3, "DashMediaSource"

    const-string p4, "Failed to resolve time offset."

    invoke-static {p3, p4, p2}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    return-void

    :cond_22
    invoke-virtual {p1}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;->a()V

    return-void

    :catchall_26
    move-exception p1

    :try_start_27
    monitor-exit p2
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p1
.end method

###### Class d7.b0.b (d7.b0$b)
.class public final Ld7/b0$b;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# virtual methods
.method public final a()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Ld7/b0;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ld7/b0;->b:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_d

    :try_start_6
    sget-boolean v2, Ld7/b0;->c:Z

    if-eqz v2, :cond_11

    monitor-exit v1
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_f

    :try_start_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_d

    return-void

    :catchall_d
    move-exception v1

    goto :goto_24

    :catchall_f
    move-exception v2

    goto :goto_22

    :cond_11
    :try_start_11
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_f

    :try_start_12
    invoke-static {}, Ld7/b0;->a()J

    move-result-wide v2

    monitor-enter v1
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_d

    :try_start_17
    sput-wide v2, Ld7/b0;->d:J

    const/4 v2, 0x1

    sput-boolean v2, Ld7/b0;->c:Z

    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_17 .. :try_end_1d} :catchall_1f

    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_d

    return-void

    :catchall_1f
    move-exception v2

    :try_start_20
    monitor-exit v1
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    :try_start_21
    throw v2
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_d

    :goto_22
    :try_start_22
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_f

    :try_start_23
    throw v2

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_23 .. :try_end_25} :catchall_d

    throw v1
.end method

.method public final b()V
    .registers 1

    return-void
.end method
