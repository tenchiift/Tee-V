###### Class com.google.android.exoplayer2.source.rtsp.k (com.google.android.exoplayer2.source.rtsp.k)
.class public final Lcom/google/android/exoplayer2/source/rtsp/k;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/source/rtsp/a;


# instance fields
.field public final a:Lc7/d0;

.field public b:Lcom/google/android/exoplayer2/source/rtsp/k;


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lc7/d0;

    const/16 v1, 0x7d0

    const-wide/16 v2, 0x1f40

    invoke-static {v2, v3}, Ls9/a;->a(J)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lc7/d0;-><init>(II)V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/k;->a:Lc7/d0;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/rtsp/k;->getLocalPort()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    const/4 v1, 0x1

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    invoke-static {v1}, Ld7/a;->d(Z)V

    add-int/lit8 v1, v0, 0x1

    sget v2, Ld7/j0;->a:I

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "RTP/AVP;unicast;client_port="

    const-string v3, "-"

    invoke-static {v0, v2, v1, v3}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c()Ljava/util/Map;
    .registers 2

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    return-object v0
.end method

.method public final close()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/k;->a:Lc7/d0;

    invoke-virtual {v0}, Lc7/d0;->close()V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/k;->b:Lcom/google/android/exoplayer2/source/rtsp/k;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/source/rtsp/k;->close()V

    :cond_c
    return-void
.end method

.method public final getLocalPort()I
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/k;->a:Lc7/d0;

    iget-object v0, v0, Lc7/d0;->i:Ljava/net/DatagramSocket;

    const/4 v1, -0x1

    if-nez v0, :cond_9

    const/4 v0, -0x1

    goto :goto_d

    :cond_9
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->getLocalPort()I

    move-result v0

    :goto_d
    if-ne v0, v1, :cond_10

    return v1

    :cond_10
    return v0
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/k;->a:Lc7/d0;

    iget-object v0, v0, Lc7/d0;->h:Landroid/net/Uri;

    return-object v0
.end method

.method public final h(Lc7/c0;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/k;->a:Lc7/d0;

    invoke-virtual {v0, p1}, Lc7/e;->h(Lc7/c0;)V

    return-void
.end method

.method public final j()Lcom/google/android/exoplayer2/source/rtsp/g$a;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final m(Lc7/l;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/k;->a:Lc7/d0;

    invoke-virtual {v0, p1}, Lc7/d0;->m(Lc7/l;)J

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public final read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/k;->a:Lc7/d0;

    invoke-virtual {v0, p1, p2, p3}, Lc7/d0;->read([BII)I

    move-result p1
    :try_end_6
    .catch Lc7/d0$a; {:try_start_0 .. :try_end_6} :catch_7

    return p1

    :catch_7
    move-exception p1

    iget p2, p1, Lc7/j;->a:I

    const/16 p3, 0x7d2

    if-ne p2, p3, :cond_10

    const/4 p1, -0x1

    return p1

    :cond_10
    throw p1
.end method
