###### Class com.google.android.exoplayer2.source.rtsp.l (com.google.android.exoplayer2.source.rtsp.l)
.class public final Lcom/google/android/exoplayer2/source/rtsp/l;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/source/rtsp/a$a;


# virtual methods
.method public final a(I)Lcom/google/android/exoplayer2/source/rtsp/a;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p1, Lcom/google/android/exoplayer2/source/rtsp/k;

    invoke-direct {p1}, Lcom/google/android/exoplayer2/source/rtsp/k;-><init>()V

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/k;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/source/rtsp/k;-><init>()V

    const/4 v1, 0x0

    :try_start_b
    invoke-static {v1}, La4/c;->j(I)Lc7/l;

    move-result-object v2

    iget-object v3, p1, Lcom/google/android/exoplayer2/source/rtsp/k;->a:Lc7/d0;

    invoke-virtual {v3, v2}, Lc7/d0;->m(Lc7/l;)J

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/source/rtsp/k;->getLocalPort()I

    move-result v2

    rem-int/lit8 v3, v2, 0x2

    const/4 v4, 0x1

    if-nez v3, :cond_1e

    const/4 v1, 0x1

    :cond_1e
    if-eqz v1, :cond_22

    add-int/2addr v2, v4

    goto :goto_23

    :cond_22
    sub-int/2addr v2, v4

    :goto_23
    invoke-static {v2}, La4/c;->j(I)Lc7/l;

    move-result-object v2

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/rtsp/k;->a:Lc7/d0;

    invoke-virtual {v3, v2}, Lc7/d0;->m(Lc7/l;)J

    if-eqz v1, :cond_33

    iput-object v0, p1, Lcom/google/android/exoplayer2/source/rtsp/k;->b:Lcom/google/android/exoplayer2/source/rtsp/k;

    return-object p1

    :catch_31
    move-exception v1

    goto :goto_36

    :cond_33
    iput-object p1, v0, Lcom/google/android/exoplayer2/source/rtsp/k;->b:Lcom/google/android/exoplayer2/source/rtsp/k;
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_35} :catch_31

    return-object v0

    :goto_36
    invoke-static {p1}, Ld7/j0;->h(Lc7/i;)V

    invoke-static {v0}, Ld7/j0;->h(Lc7/i;)V

    throw v1
.end method

.method public final b()Lcom/google/android/exoplayer2/source/rtsp/a$a;
    .registers 2

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0
.end method
