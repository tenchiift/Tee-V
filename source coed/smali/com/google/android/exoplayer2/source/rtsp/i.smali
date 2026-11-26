###### Class com.google.android.exoplayer2.source.rtsp.i (com.google.android.exoplayer2.source.rtsp.i)
.class public final Lcom/google/android/exoplayer2/source/rtsp/i;
.super Lc7/e;

# interfaces
.implements Lcom/google/android/exoplayer2/source/rtsp/a;
.implements Lcom/google/android/exoplayer2/source/rtsp/g$a;


# instance fields
.field public final e:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field public final f:J

.field public g:[B

.field public h:I


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lc7/e;-><init>(Z)V

    const-wide/16 v0, 0x1f40

    iput-wide v0, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->f:J

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->e:Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->g:[B

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->h:I

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 5

    iget v0, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->h:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget v0, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->h:I

    iget v1, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->h:I

    add-int/2addr v1, v2

    sget v2, Ld7/j0;->a:I

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "RTP/AVP/TCP;unicast;interleaved="

    const-string v3, "-"

    invoke-static {v0, v2, v1, v3}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final close()V
    .registers 1

    return-void
.end method

.method public final g([B)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->e:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final getLocalPort()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->h:I

    return v0
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final j()Lcom/google/android/exoplayer2/source/rtsp/g$a;
    .registers 1

    return-object p0
.end method

.method public final m(Lc7/l;)J
    .registers 4

    iget-object p1, p1, Lc7/l;->a:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->getPort()I

    move-result p1

    iput p1, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->h:I

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public final read([BII)I
    .registers 11

    const/4 v0, 0x0

    if-nez p3, :cond_4

    return v0

    :cond_4
    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->g:[B

    array-length v1, v1

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->g:[B

    invoke-static {v2, v0, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->g:[B

    array-length v3, v2

    invoke-static {v2, v1, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->g:[B

    if-ne v1, p3, :cond_1c

    return v1

    :cond_1c
    const/4 v2, -0x1

    :try_start_1d
    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->e:Ljava/util/concurrent/LinkedBlockingQueue;

    iget-wide v4, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->f:J

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v4, v5, v6}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B
    :try_end_29
    .catch Ljava/lang/InterruptedException; {:try_start_1d .. :try_end_29} :catch_42

    if-nez v3, :cond_2c

    return v2

    :cond_2c
    sub-int/2addr p3, v1

    array-length v2, v3

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    add-int/2addr p2, v1

    invoke-static {v3, v0, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p1, v3

    if-ge p3, p1, :cond_40

    array-length p1, v3

    invoke-static {v3, p3, p1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/i;->g:[B

    :cond_40
    add-int/2addr v1, p3

    return v1

    :catch_42
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    return v2
.end method
