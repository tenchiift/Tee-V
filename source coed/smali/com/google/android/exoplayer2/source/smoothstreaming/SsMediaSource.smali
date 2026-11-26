###### Class com.google.android.exoplayer2.source.smoothstreaming.SsMediaSource (com.google.android.exoplayer2.source.smoothstreaming.SsMediaSource)
.class public final Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;
.super Lg6/a;

# interfaces
.implements Lc7/x$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg6/a;",
        "Lc7/x$a<",
        "Lc7/z<",
        "Lq6/a;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final g:Z

.field public final h:Landroid/net/Uri;

.field public final i:Lc5/t0;

.field public final j:Lc7/i$a;

.field public final k:Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;

.field public final l:La1/h;

.field public final m:Lcom/google/android/exoplayer2/drm/e;

.field public final n:Lc7/w;

.field public final o:J

.field public final p:Lg6/u$a;

.field public final q:Lc7/z$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc7/z$a<",
            "+",
            "Lq6/a;",
            ">;"
        }
    .end annotation
.end field

.field public final r:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/google/android/exoplayer2/source/smoothstreaming/c;",
            ">;"
        }
    .end annotation
.end field

.field public s:Lc7/i;

.field public t:Lc7/x;

.field public u:Lc7/y;

.field public v:Lc7/c0;

.field public w:J

.field public x:Lq6/a;

.field public y:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "goog.exo.smoothstreaming"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lc5/t0;Lc7/i$a;Lc7/z$a;Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;La1/h;Lcom/google/android/exoplayer2/drm/e;Lc7/s;J)V
    .registers 13

    invoke-direct {p0}, Lg6/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->i:Lc5/t0;

    iget-object p1, p1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lc5/t0$f;->a:Landroid/net/Uri;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    sget-object v1, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    invoke-virtual {p1, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    move-object p1, v0

    goto :goto_3f

    :cond_19
    sget v1, Ld7/j0;->a:I

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_22

    goto :goto_3f

    :cond_22
    sget-object v2, Ld7/j0;->i:Ljava/util/regex/Pattern;

    invoke-static {v1}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_3f

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3f

    const-string v1, "Manifest"

    invoke-static {p1, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    :cond_3f
    :goto_3f
    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->h:Landroid/net/Uri;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->j:Lc7/i$a;

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->q:Lc7/z$a;

    iput-object p4, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->k:Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;

    iput-object p5, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->l:La1/h;

    iput-object p6, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->m:Lcom/google/android/exoplayer2/drm/e;

    iput-object p7, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->n:Lc7/w;

    iput-wide p8, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->o:J

    invoke-virtual {p0, v0}, Lg6/a;->o(Lg6/q$a;)Lg6/u$a;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->p:Lg6/u$a;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->g:Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->r:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final c()Lc5/t0;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->i:Lc5/t0;

    return-object v0
.end method

.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 10

    check-cast p1, Lc7/z;

    new-instance p2, Lg6/k;

    iget-wide p3, p1, Lc7/z;->a:J

    iget-object p3, p1, Lc7/z;->d:Lc7/b0;

    iget-object p4, p3, Lc7/b0;->c:Landroid/net/Uri;

    iget-object p3, p3, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {p2, p3}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget p1, p1, Lc7/z;->c:I

    iget-object p3, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->n:Lc7/w;

    move-object p4, p3

    check-cast p4, Lc7/s;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p4, p6, Lc5/c1;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    if-nez p4, :cond_3b

    instance-of p4, p6, Ljava/io/FileNotFoundException;

    if-nez p4, :cond_3b

    instance-of p4, p6, Lc7/u$a;

    if-nez p4, :cond_3b

    instance-of p4, p6, Lc7/x$g;

    if-eqz p4, :cond_2f

    goto :goto_3b

    :cond_2f
    add-int/lit8 p7, p7, -0x1

    mul-int/lit16 p7, p7, 0x3e8

    const/16 p4, 0x1388

    invoke-static {p7, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    int-to-long p4, p4

    goto :goto_3c

    :cond_3b
    :goto_3b
    move-wide p4, v0

    :goto_3c
    cmp-long p7, p4, v0

    if-nez p7, :cond_43

    sget-object p4, Lc7/x;->f:Lc7/x$b;

    goto :goto_4a

    :cond_43
    new-instance p7, Lc7/x$b;

    const/4 v0, 0x0

    invoke-direct {p7, v0, p4, p5}, Lc7/x$b;-><init>(IJ)V

    move-object p4, p7

    :goto_4a
    invoke-virtual {p4}, Lc7/x$b;->a()Z

    move-result p5

    xor-int/lit8 p7, p5, 0x1

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->p:Lg6/u$a;

    invoke-virtual {v0, p2, p1, p6, p7}, Lg6/u$a;->j(Lg6/k;ILjava/io/IOException;Z)V

    if-nez p5, :cond_5a

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_5a
    return-object p4
.end method

.method public final k()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->u:Lc7/y;

    invoke-interface {v0}, Lc7/y;->a()V

    return-void
.end method

.method public final l(Lg6/o;)V
    .registers 8

    move-object v0, p1

    check-cast v0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->m:[Li6/h;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_7
    const/4 v4, 0x0

    if-ge v3, v2, :cond_12

    aget-object v5, v1, v3

    invoke-virtual {v5, v4}, Li6/h;->z(Lcom/google/android/exoplayer2/source/dash/b;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_12
    iput-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->k:Lg6/o$a;

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->r:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final m(Lc7/x$d;JJZ)V
    .registers 18

    check-cast p1, Lc7/z;

    new-instance v1, Lg6/k;

    iget-wide p2, p1, Lc7/z;->a:J

    iget-object p2, p1, Lc7/z;->d:Lc7/b0;

    iget-object p3, p2, Lc7/b0;->c:Landroid/net/Uri;

    iget-object p2, p2, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v1, p2}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->n:Lc7/w;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, p1, Lc7/z;->c:I

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->p:Lg6/u$a;

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v10}, Lg6/u$a;->d(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void
.end method

.method public final n(Lg6/q$a;Lc7/m;J)Lg6/o;
    .registers 16

    invoke-virtual {p0, p1}, Lg6/a;->o(Lg6/q$a;)Lg6/u$a;

    move-result-object v8

    new-instance v6, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object p3, p0, Lg6/a;->d:Lcom/google/android/exoplayer2/drm/d$a;

    iget-object p3, p3, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 p4, 0x0

    invoke-direct {v6, p3, p4, p1}, Lcom/google/android/exoplayer2/drm/d$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;)V

    new-instance v0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->v:Lc7/c0;

    iget-object v7, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->n:Lc7/w;

    iget-object v9, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->u:Lc7/y;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->k:Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->l:La1/h;

    iget-object v5, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->m:Lcom/google/android/exoplayer2/drm/e;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/google/android/exoplayer2/source/smoothstreaming/c;-><init>(Lq6/a;Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;Lc7/c0;La1/h;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;Lc7/y;Lc7/m;)V

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->r:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 9

    check-cast p1, Lc7/z;

    new-instance v0, Lg6/k;

    iget-wide v1, p1, Lc7/z;->a:J

    iget-object v1, p1, Lc7/z;->d:Lc7/b0;

    iget-object v2, v1, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v1, v1, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v0, v1}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->n:Lc7/w;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->p:Lg6/u$a;

    iget v2, p1, Lc7/z;->c:I

    invoke-virtual {v1, v0, v2}, Lg6/u$a;->f(Lg6/k;I)V

    iget-object p1, p1, Lc7/z;->f:Ljava/lang/Object;

    check-cast p1, Lq6/a;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    sub-long/2addr p2, p4

    iput-wide p2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->w:J

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->v()V

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    iget-boolean p1, p1, Lq6/a;->d:Z

    if-nez p1, :cond_2e

    return-void

    :cond_2e
    iget-wide p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->w:J

    const-wide/16 p3, 0x1388

    add-long/2addr p1, p3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p3

    sub-long/2addr p1, p3

    const-wide/16 p3, 0x0

    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iget-object p3, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->y:Landroid/os/Handler;

    new-instance p4, Lcom/applovin/impl/adview/p;

    const/4 p5, 0x4

    invoke-direct {p4, p0, p5}, Lcom/applovin/impl/adview/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p3, p4, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final s(Lc7/c0;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->v:Lc7/c0;

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->m:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {p1}, Lcom/google/android/exoplayer2/drm/e;->j()V

    iget-boolean p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->g:Z

    if-eqz p1, :cond_16

    new-instance p1, Lc7/y$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->u:Lc7/y;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->v()V

    return-void

    :cond_16
    iget-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->j:Lc7/i$a;

    invoke-interface {p1}, Lc7/i$a;->a()Lc7/i;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->s:Lc7/i;

    new-instance p1, Lc7/x;

    const-string v0, "SsMediaSource"

    invoke-direct {p1, v0}, Lc7/x;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->t:Lc7/x;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->u:Lc7/y;

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->y:Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->w()V

    return-void
.end method

.method public final u()V
    .registers 5

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->g:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    goto :goto_9

    :cond_8
    move-object v0, v1

    :goto_9
    iput-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    iput-object v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->s:Lc7/i;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->w:J

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->t:Lc7/x;

    if-eqz v0, :cond_1a

    invoke-virtual {v0, v1}, Lc7/x;->e(Lc7/x$e;)V

    iput-object v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->t:Lc7/x;

    :cond_1a
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->y:Landroid/os/Handler;

    if-eqz v0, :cond_23

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->y:Landroid/os/Handler;

    :cond_23
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->m:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/e;->release()V

    return-void
.end method

.method public final v()V
    .registers 29

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    iget-object v3, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->r:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_30

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer2/source/smoothstreaming/c;

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    iput-object v4, v3, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->l:Lq6/a;

    iget-object v5, v3, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->m:[Li6/h;

    array-length v6, v5

    const/4 v7, 0x0

    :goto_1a
    if-ge v7, v6, :cond_28

    aget-object v8, v5, v7

    iget-object v8, v8, Li6/h;->e:Li6/i;

    check-cast v8, Lcom/google/android/exoplayer2/source/smoothstreaming/b;

    invoke-interface {v8, v4}, Lcom/google/android/exoplayer2/source/smoothstreaming/b;->e(Lq6/a;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1a

    :cond_28
    iget-object v4, v3, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->k:Lg6/o$a;

    invoke-interface {v4, v3}, Lg6/b0$a;->a(Lg6/b0;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_30
    iget-object v2, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    iget-object v2, v2, Lq6/a;->f:[Lq6/a$b;

    array-length v3, v2

    const-wide v4, 0x7fffffffffffffffL

    const-wide/high16 v6, -0x8000000000000000L

    move-wide v9, v4

    const/4 v8, 0x0

    :goto_3e
    if-ge v8, v3, :cond_60

    aget-object v11, v2, v8

    iget v12, v11, Lq6/a$b;->k:I

    iget-object v13, v11, Lq6/a$b;->o:[J

    if-lez v12, :cond_5d

    aget-wide v14, v13, v1

    invoke-static {v9, v10, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    iget v12, v11, Lq6/a$b;->k:I

    add-int/lit8 v12, v12, -0x1

    aget-wide v14, v13, v12

    invoke-virtual {v11, v12}, Lq6/a$b;->b(I)J

    move-result-wide v11

    add-long/2addr v11, v14

    invoke-static {v6, v7, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    :cond_5d
    add-int/lit8 v8, v8, 0x1

    goto :goto_3e

    :cond_60
    const-wide/16 v1, 0x0

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v9, v4

    if-nez v3, :cond_91

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    iget-boolean v3, v3, Lq6/a;->d:Z

    if-eqz v3, :cond_73

    move-wide v14, v11

    goto :goto_74

    :cond_73
    move-wide v14, v1

    :goto_74
    new-instance v13, Lg6/d0;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    iget-boolean v2, v1, Lq6/a;->d:Z

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->i:Lc5/t0;

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x1

    move/from16 v24, v2

    move-object/from16 v25, v1

    move/from16 v23, v2

    move-object/from16 v26, v3

    invoke-direct/range {v13 .. v26}, Lg6/d0;-><init>(JJJJZZZLjava/lang/Object;Lc5/t0;)V

    goto/16 :goto_110

    :cond_91
    iget-object v3, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    iget-boolean v4, v3, Lq6/a;->d:Z

    if-eqz v4, :cond_de

    iget-wide v3, v3, Lq6/a;->h:J

    cmp-long v5, v3, v11

    if-eqz v5, :cond_a7

    cmp-long v5, v3, v1

    if-lez v5, :cond_a7

    sub-long v1, v6, v3

    invoke-static {v9, v10, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    :cond_a7
    move-wide/from16 v16, v9

    sub-long v14, v6, v16

    iget-wide v1, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->o:J

    invoke-static {v1, v2}, Lc5/f;->b(J)J

    move-result-wide v1

    sub-long v1, v14, v1

    const-wide/32 v3, 0x4c4b40

    cmp-long v5, v1, v3

    if-gez v5, :cond_c2

    const-wide/16 v1, 0x2

    div-long v1, v14, v1

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    :cond_c2
    move-wide/from16 v18, v1

    new-instance v11, Lg6/d0;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->i:Lc5/t0;

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v20, 0x1

    const/16 v21, 0x1

    const/16 v22, 0x1

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    invoke-direct/range {v11 .. v24}, Lg6/d0;-><init>(JJJJZZZLjava/lang/Object;Lc5/t0;)V

    move-object v13, v11

    goto :goto_110

    :cond_de
    iget-wide v1, v3, Lq6/a;->g:J

    cmp-long v3, v1, v11

    if-eqz v3, :cond_e9

    :goto_e4
    move-wide/from16 v16, v1

    move-wide/from16 v18, v9

    goto :goto_ec

    :cond_e9
    sub-long v1, v6, v9

    goto :goto_e4

    :goto_ec
    new-instance v9, Lg6/d0;

    add-long v14, v18, v16

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->x:Lq6/a;

    const/16 v24, 0x0

    const/16 v27, 0x0

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v20, 0x0

    const/16 v22, 0x1

    const/16 v23, 0x0

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->i:Lc5/t0;

    move-object/from16 v25, v1

    move-object/from16 v26, v2

    invoke-direct/range {v9 .. v27}, Lg6/d0;-><init>(JJJJJJZZZLjava/lang/Object;Lc5/t0;Lc5/t0$e;)V

    move-object v13, v9

    :goto_110
    invoke-virtual {v0, v13}, Lg6/a;->t(Lc5/q1;)V

    return-void
.end method

.method public final w()V
    .registers 15

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->t:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->c()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    new-instance v0, Lc7/z;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->s:Lc7/i;

    const/4 v2, 0x4

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->q:Lc7/z$a;

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->h:Landroid/net/Uri;

    invoke-direct {v0, v1, v4, v2, v3}, Lc7/z;-><init>(Lc7/i;Landroid/net/Uri;ILc7/z$a;)V

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->t:Lc7/x;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->n:Lc7/w;

    check-cast v2, Lc7/s;

    iget v5, v0, Lc7/z;->c:I

    invoke-virtual {v2, v5}, Lc7/s;->b(I)I

    move-result v2

    invoke-virtual {v1, v0, p0, v2}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    new-instance v4, Lg6/k;

    iget-object v0, v0, Lc7/z;->b:Lc7/l;

    invoke-direct {v4, v0}, Lg6/k;-><init>(Lc7/l;)V

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->p:Lg6/u$a;

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v13}, Lg6/u$a;->l(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void
.end method

###### Class com.google.android.exoplayer2.source.smoothstreaming.SsMediaSource.Factory (com.google.android.exoplayer2.source.smoothstreaming.SsMediaSource$Factory)
.class public final Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/v;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;

.field public final b:Lc7/i$a;

.field public final c:La1/h;

.field public d:Lh5/e;

.field public final e:Lc7/s;

.field public final f:J

.field public g:Lpg/l;

.field public final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/offline/StreamKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lc7/i$a;)V
    .registers 4

    new-instance v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;

    invoke-direct {v0, p1}, Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;-><init>(Lc7/i$a;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->a:Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->b:Lc7/i$a;

    new-instance p1, Lh5/c;

    invoke-direct {p1}, Lh5/c;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->d:Lh5/e;

    new-instance p1, Lc7/s;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->e:Lc7/s;

    const-wide/16 v0, 0x7530

    iput-wide v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->f:J

    new-instance p1, La1/h;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->c:La1/h;

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource$Factory;->h:Ljava/util/List;

    return-void
.end method
