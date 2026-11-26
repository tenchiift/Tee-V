###### Class com.google.android.exoplayer2.source.rtsp.RtspMediaSource (com.google.android.exoplayer2.source.rtsp.RtspMediaSource)
.class public final Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;
.super Lg6/a;


# instance fields
.field public final g:Lc5/t0;

.field public final h:Lcom/google/android/exoplayer2/source/rtsp/l;

.field public final i:Ljava/lang/String;

.field public final j:Landroid/net/Uri;

.field public k:J

.field public l:Z

.field public m:Z

.field public n:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "goog.exo.rtsp"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lc5/t0;Lcom/google/android/exoplayer2/source/rtsp/l;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Lg6/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->g:Lc5/t0;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->h:Lcom/google/android/exoplayer2/source/rtsp/l;

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->i:Ljava/lang/String;

    iget-object p1, p1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lc5/t0$f;->a:Landroid/net/Uri;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->j:Landroid/net/Uri;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->k:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->n:Z

    return-void
.end method


# virtual methods
.method public final c()Lc5/t0;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->g:Lc5/t0;

    return-object v0
.end method

.method public final k()V
    .registers 1

    return-void
.end method

.method public final l(Lg6/o;)V
    .registers 8

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v0, p1, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    const/4 v1, 0x0

    :goto_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_27

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-boolean v4, v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;->e:Z

    if-eqz v4, :cond_17

    goto :goto_24

    :cond_17
    iget-object v4, v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;->b:Lc7/x;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lc7/x;->e(Lc7/x$e;)V

    iget-object v4, v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    invoke-virtual {v4}, Lg6/z;->A()V

    iput-boolean v3, v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;->e:Z

    :goto_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_27
    iget-object v0, p1, Lcom/google/android/exoplayer2/source/rtsp/f;->d:Lcom/google/android/exoplayer2/source/rtsp/d;

    invoke-static {v0}, Ld7/j0;->i(Ljava/io/Closeable;)V

    iput-boolean v3, p1, Lcom/google/android/exoplayer2/source/rtsp/f;->p:Z

    return-void
.end method

.method public final n(Lg6/q$a;Lc7/m;J)Lg6/o;
    .registers 11

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/f;

    new-instance v4, Lc5/j0;

    invoke-direct {v4, p0}, Lc5/j0;-><init>(Ljava/lang/Object;)V

    iget-object v5, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->i:Ljava/lang/String;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->h:Lcom/google/android/exoplayer2/source/rtsp/l;

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->j:Landroid/net/Uri;

    move-object v1, p2

    invoke-direct/range {v0 .. v5}, Lcom/google/android/exoplayer2/source/rtsp/f;-><init>(Lc7/m;Lcom/google/android/exoplayer2/source/rtsp/l;Landroid/net/Uri;Lc5/j0;Ljava/lang/String;)V

    return-object v0
.end method

.method public final s(Lc7/c0;)V
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->v()V

    return-void
.end method

.method public final u()V
    .registers 1

    return-void
.end method

.method public final v()V
    .registers 7

    new-instance v0, Lg6/d0;

    iget-wide v1, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->k:J

    iget-boolean v3, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->l:Z

    iget-boolean v4, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->m:Z

    iget-object v5, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->g:Lc5/t0;

    invoke-direct/range {v0 .. v5}, Lg6/d0;-><init>(JZZLc5/t0;)V

    iget-boolean v1, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->n:Z

    if-eqz v1, :cond_17

    new-instance v1, Ln6/g;

    invoke-direct {v1, v0}, Lg6/i;-><init>(Lc5/q1;)V

    move-object v0, v1

    :cond_17
    invoke-virtual {p0, v0}, Lg6/a;->t(Lc5/q1;)V

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.RtspMediaSource.Factory (com.google.android.exoplayer2.source.rtsp.RtspMediaSource$Factory)
.class public final Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$Factory;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/v;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field public a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ExoPlayerLib/2.15.1"

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$Factory;->a:Ljava/lang/String;

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.RtspMediaSource.a (com.google.android.exoplayer2.source.rtsp.RtspMediaSource$a)
.class public final Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation
