###### Class com.google.android.exoplayer2.source.rtsp.j (com.google.android.exoplayer2.source.rtsp.j)
.class public final Lcom/google/android/exoplayer2/source/rtsp/j;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/source/rtsp/a$a;


# virtual methods
.method public final a(I)Lcom/google/android/exoplayer2/source/rtsp/a;
    .registers 3

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/i;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/source/rtsp/i;-><init>()V

    mul-int/lit8 p1, p1, 0x2

    invoke-static {p1}, La4/c;->j(I)Lc7/l;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/google/android/exoplayer2/source/rtsp/i;->m(Lc7/l;)J

    return-object v0
.end method

.method public final synthetic b()Lcom/google/android/exoplayer2/source/rtsp/a$a;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method
