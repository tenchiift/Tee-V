###### Class com.google.android.exoplayer2.source.hls.HlsMediaSource (com.google.android.exoplayer2.source.hls.HlsMediaSource)
.class public final Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;
.super Lg6/a;


# instance fields
.field public final g:Ll6/h;

.field public final h:Lc5/t0$f;

.field public final i:Ll6/c;

.field public final j:La1/h;

.field public final k:Lcom/google/android/exoplayer2/drm/e;

.field public final l:Lc7/w;

.field public final m:I

.field public final n:Lm6/b;

.field public final o:J

.field public final p:Lc5/t0;

.field public q:Lc5/t0$e;

.field public r:Lc7/c0;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "goog.exo.hls"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lc5/t0;Ll6/c;Ll6/h;La1/h;Lcom/google/android/exoplayer2/drm/e;Lc7/s;Lm6/b;JI)V
    .registers 12

    invoke-direct {p0}, Lg6/a;-><init>()V

    iget-object v0, p1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->h:Lc5/t0$f;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->p:Lc5/t0;

    iget-object p1, p1, Lc5/t0;->c:Lc5/t0$e;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->q:Lc5/t0$e;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->i:Ll6/c;

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->g:Ll6/h;

    iput-object p4, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->j:La1/h;

    iput-object p5, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->k:Lcom/google/android/exoplayer2/drm/e;

    iput-object p6, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->l:Lc7/w;

    iput-object p7, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->n:Lm6/b;

    iput-wide p8, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->o:J

    iput p10, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->m:I

    return-void
.end method

.method public static v(JLjava/util/List;)Lm6/e$a;
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm6/e$a;

    iget-wide v3, v2, Lm6/e$d;->e:J

    cmp-long v5, v3, p0

    if-gtz v5, :cond_1a

    iget-boolean v5, v2, Lm6/e$a;->l:Z

    if-eqz v5, :cond_1a

    move-object v0, v2

    goto :goto_1f

    :cond_1a
    cmp-long v2, v3, p0

    if-lez v2, :cond_1f

    goto :goto_22

    :cond_1f
    :goto_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_22
    :goto_22
    return-object v0
.end method


# virtual methods
.method public final c()Lc5/t0;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->p:Lc5/t0;

    return-object v0
.end method

.method public final k()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->n:Lm6/b;

    iget-object v1, v0, Lm6/b;->g:Lc7/x;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lc7/x;->a()V

    :cond_9
    iget-object v1, v0, Lm6/b;->k:Landroid/net/Uri;

    if-eqz v1, :cond_10

    invoke-virtual {v0, v1}, Lm6/b;->b(Landroid/net/Uri;)V

    :cond_10
    return-void
.end method

.method public final l(Lg6/o;)V
    .registers 14

    check-cast p1, Ll6/j;

    iget-object v0, p1, Ll6/j;->b:Lm6/i;

    invoke-interface {v0, p1}, Lm6/i;->a(Ll6/j;)V

    iget-object v0, p1, Ll6/j;->q:[Ll6/l;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_c
    const/4 v4, 0x0

    if-ge v3, v1, :cond_45

    aget-object v5, v0, v3

    iget-boolean v6, v5, Ll6/l;->C:Z

    if-eqz v6, :cond_30

    iget-object v6, v5, Ll6/l;->u:[Ll6/l$b;

    array-length v7, v6

    const/4 v8, 0x0

    :goto_19
    if-ge v8, v7, :cond_30

    aget-object v9, v6, v8

    invoke-virtual {v9}, Lg6/z;->i()V

    iget-object v10, v9, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    if-eqz v10, :cond_2d

    iget-object v11, v9, Lg6/z;->e:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-interface {v10, v11}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    iput-object v4, v9, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    iput-object v4, v9, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;

    :cond_2d
    add-int/lit8 v8, v8, 0x1

    goto :goto_19

    :cond_30
    iget-object v6, v5, Ll6/l;->i:Lc7/x;

    invoke-virtual {v6, v5}, Lc7/x;->e(Lc7/x$e;)V

    iget-object v6, v5, Ll6/l;->q:Landroid/os/Handler;

    invoke-virtual {v6, v4}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 v4, 0x1

    iput-boolean v4, v5, Ll6/l;->G:Z

    iget-object v4, v5, Ll6/l;->r:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_45
    iput-object v4, p1, Ll6/j;->n:Lg6/o$a;

    return-void
.end method

.method public final n(Lg6/q$a;Lc7/m;J)Lg6/o;
    .registers 17

    invoke-virtual/range {p0 .. p1}, Lg6/a;->o(Lg6/q$a;)Lg6/u$a;

    move-result-object v8

    new-instance v6, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v0, p0, Lg6/a;->d:Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v0, v0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v1, 0x0

    invoke-direct {v6, v0, v1, p1}, Lcom/google/android/exoplayer2/drm/d$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;)V

    new-instance v0, Ll6/j;

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->r:Lc7/c0;

    iget-object v10, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->j:La1/h;

    iget v11, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->m:I

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->g:Ll6/h;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->n:Lm6/b;

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->i:Ll6/c;

    iget-object v5, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->k:Lcom/google/android/exoplayer2/drm/e;

    iget-object v7, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->l:Lc7/w;

    move-object v9, p2

    invoke-direct/range {v0 .. v11}, Ll6/j;-><init>(Ll6/h;Lm6/b;Ll6/c;Lc7/c0;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;Lc7/m;La1/h;I)V

    return-object v0
.end method

.method public final s(Lc7/c0;)V
    .registers 13

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->r:Lc7/c0;

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->k:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {p1}, Lcom/google/android/exoplayer2/drm/e;->j()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lg6/a;->o(Lg6/q$a;)Lg6/u$a;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->h:Lc5/t0$f;

    iget-object v1, v1, Lc5/t0$f;->a:Landroid/net/Uri;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->n:Lm6/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, v2, Lm6/b;->h:Landroid/os/Handler;

    iput-object v0, v2, Lm6/b;->f:Lg6/u$a;

    iput-object p0, v2, Lm6/b;->i:Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;

    new-instance p1, Lc7/z;

    iget-object v3, v2, Lm6/b;->a:Ll6/c;

    iget-object v3, v3, Ll6/c;->a:Lc7/i$a;

    invoke-interface {v3}, Lc7/i$a;->a()Lc7/i;

    move-result-object v3

    iget-object v4, v2, Lm6/b;->b:Lm6/h;

    invoke-interface {v4}, Lm6/h;->b()Lc7/z$a;

    move-result-object v4

    const/4 v5, 0x4

    invoke-direct {p1, v3, v1, v5, v4}, Lc7/z;-><init>(Lc7/i;Landroid/net/Uri;ILc7/z$a;)V

    iget-object v1, v2, Lm6/b;->g:Lc7/x;

    if-nez v1, :cond_39

    const/4 v1, 0x1

    goto :goto_3a

    :cond_39
    const/4 v1, 0x0

    :goto_3a
    invoke-static {v1}, Ld7/a;->d(Z)V

    new-instance v1, Lc7/x;

    const-string v3, "DefaultHlsPlaylistTracker:MasterPlaylist"

    invoke-direct {v1, v3}, Lc7/x;-><init>(Ljava/lang/String;)V

    iput-object v1, v2, Lm6/b;->g:Lc7/x;

    iget-object v3, v2, Lm6/b;->c:Lc7/w;

    check-cast v3, Lc7/s;

    move-object v4, v2

    iget v2, p1, Lc7/z;->c:I

    invoke-virtual {v3, v2}, Lc7/s;->b(I)I

    move-result v3

    invoke-virtual {v1, p1, v4, v3}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    new-instance v1, Lg6/k;

    iget-object p1, p1, Lc7/z;->b:Lc7/l;

    invoke-direct {v1, p1}, Lg6/k;-><init>(Lc7/l;)V

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v10}, Lg6/u$a;->l(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void
.end method

.method public final u()V
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->n:Lm6/b;

    const/4 v1, 0x0

    iput-object v1, v0, Lm6/b;->k:Landroid/net/Uri;

    iput-object v1, v0, Lm6/b;->l:Lm6/e;

    iput-object v1, v0, Lm6/b;->j:Lm6/d;

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v2, v0, Lm6/b;->n:J

    iget-object v2, v0, Lm6/b;->g:Lc7/x;

    invoke-virtual {v2, v1}, Lc7/x;->e(Lc7/x$e;)V

    iput-object v1, v0, Lm6/b;->g:Lc7/x;

    iget-object v2, v0, Lm6/b;->d:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_33

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm6/b$b;

    iget-object v4, v4, Lm6/b$b;->b:Lc7/x;

    invoke-virtual {v4, v1}, Lc7/x;->e(Lc7/x$e;)V

    goto :goto_21

    :cond_33
    iget-object v3, v0, Lm6/b;->h:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iput-object v1, v0, Lm6/b;->h:Landroid/os/Handler;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->k:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/e;->release()V

    return-void
.end method

.method public final w(Lm6/e;)V
    .registers 43

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v1, Lm6/e;->p:Z

    iget-boolean v3, v1, Lm6/e;->g:Z

    iget-object v4, v1, Lm6/e;->r:Lq9/r;

    iget-wide v5, v1, Lm6/e;->u:J

    iget-wide v7, v1, Lm6/e;->e:J

    iget v9, v1, Lm6/e;->d:I

    iget-wide v10, v1, Lm6/e;->h:J

    if-eqz v2, :cond_1b

    invoke-static {v10, v11}, Lc5/f;->c(J)J

    move-result-wide v14

    move-wide/from16 v19, v14

    goto :goto_20

    :cond_1b
    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    :goto_20
    const/4 v2, 0x1

    const/4 v14, 0x2

    if-eq v9, v14, :cond_2d

    if-ne v9, v2, :cond_27

    goto :goto_2d

    :cond_27
    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_2f

    :cond_2d
    :goto_2d
    move-wide/from16 v17, v19

    :goto_2f
    new-instance v32, Ld7/j;

    iget-object v15, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->n:Lm6/b;

    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v12, v15, Lm6/b;->j:Lm6/d;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct/range {v32 .. v32}, Ljava/lang/Object;-><init>()V

    iget-boolean v12, v15, Lm6/b;->m:Z

    const-wide/16 v23, 0x0

    if-eqz v12, :cond_13d

    iget-wide v12, v15, Lm6/b;->n:J

    sub-long v25, v10, v12

    iget-boolean v12, v1, Lm6/e;->o:Z

    if-eqz v12, :cond_51

    add-long v15, v25, v5

    goto :goto_53

    :cond_51
    move-wide/from16 v15, v21

    :goto_53
    iget-boolean v13, v1, Lm6/e;->p:Z

    move-wide/from16 v27, v15

    if-eqz v13, :cond_68

    iget-wide v14, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->o:J

    invoke-static {v14, v15}, Ld7/j0;->u(J)J

    move-result-wide v14

    invoke-static {v14, v15}, Lc5/f;->b(J)J

    move-result-wide v14

    add-long/2addr v10, v5

    sub-long/2addr v14, v10

    move-wide/from16 v35, v14

    goto :goto_6a

    :cond_68
    move-wide/from16 v35, v23

    :goto_6a
    iget-object v10, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->q:Lc5/t0$e;

    iget-wide v10, v10, Lc5/t0$e;->a:J

    cmp-long v14, v10, v21

    if-eqz v14, :cond_7a

    invoke-static {v10, v11}, Lc5/f;->b(J)J

    move-result-wide v10

    move-wide/from16 v33, v10

    move v10, v12

    goto :goto_ae

    :cond_7a
    iget-object v10, v1, Lm6/e;->v:Lm6/e$e;

    cmp-long v11, v7, v21

    if-eqz v11, :cond_88

    sub-long v10, v5, v7

    move-wide/from16 v39, v10

    move v10, v12

    move-wide/from16 v11, v39

    goto :goto_aa

    :cond_88
    iget-wide v14, v10, Lm6/e$e;->d:J

    cmp-long v11, v14, v21

    if-eqz v11, :cond_9a

    move-wide/from16 v29, v14

    iget-wide v13, v1, Lm6/e;->n:J

    cmp-long v15, v13, v21

    if-eqz v15, :cond_9a

    move v10, v12

    move-wide/from16 v11, v29

    goto :goto_aa

    :cond_9a
    iget-wide v13, v10, Lm6/e$e;->c:J

    cmp-long v10, v13, v21

    if-eqz v10, :cond_a3

    move v10, v12

    move-wide v11, v13

    goto :goto_aa

    :cond_a3
    const-wide/16 v13, 0x3

    move v10, v12

    iget-wide v11, v1, Lm6/e;->m:J

    mul-long v11, v11, v13

    :goto_aa
    add-long v11, v11, v35

    move-wide/from16 v33, v11

    :goto_ae
    add-long v37, v5, v35

    invoke-static/range {v33 .. v38}, Ld7/j0;->l(JJJ)J

    move-result-wide v5

    invoke-static {v5, v6}, Lc5/f;->c(J)J

    move-result-wide v5

    iget-object v11, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->q:Lc5/t0$e;

    iget-wide v11, v11, Lc5/t0$e;->a:J

    cmp-long v13, v5, v11

    if-eqz v13, :cond_d0

    iget-object v11, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->p:Lc5/t0;

    invoke-virtual {v11}, Lc5/t0;->a()Lc5/t0$b;

    move-result-object v11

    iput-wide v5, v11, Lc5/t0$b;->j:J

    invoke-virtual {v11}, Lc5/t0$b;->a()Lc5/t0;

    move-result-object v5

    iget-object v5, v5, Lc5/t0;->c:Lc5/t0$e;

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->q:Lc5/t0$e;

    :cond_d0
    cmp-long v5, v7, v21

    if-eqz v5, :cond_d5

    goto :goto_df

    :cond_d5
    iget-object v5, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->q:Lc5/t0$e;

    iget-wide v5, v5, Lc5/t0$e;->a:J

    invoke-static {v5, v6}, Lc5/f;->b(J)J

    move-result-wide v5

    sub-long v7, v37, v5

    :goto_df
    if-eqz v3, :cond_e5

    move-wide/from16 v23, v7

    :goto_e3
    const/4 v15, 0x2

    goto :goto_115

    :cond_e5
    iget-object v3, v1, Lm6/e;->s:Lq9/r;

    invoke-static {v7, v8, v3}, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->v(JLjava/util/List;)Lm6/e$a;

    move-result-object v3

    if-eqz v3, :cond_f2

    iget-wide v3, v3, Lm6/e$d;->e:J

    :goto_ef
    move-wide/from16 v23, v3

    goto :goto_e3

    :cond_f2
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_f9

    goto :goto_e3

    :cond_f9
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v4, v3, v2}, Ld7/j0;->e(Ljava/util/List;Ljava/lang/Long;Z)I

    move-result v3

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lm6/e$c;

    iget-object v4, v3, Lm6/e$c;->m:Lq9/r;

    invoke-static {v7, v8, v4}, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->v(JLjava/util/List;)Lm6/e$a;

    move-result-object v4

    if-eqz v4, :cond_112

    iget-wide v3, v4, Lm6/e$d;->e:J

    goto :goto_ef

    :cond_112
    iget-wide v3, v3, Lm6/e$d;->e:J

    goto :goto_ef

    :goto_115
    if-ne v9, v15, :cond_11e

    iget-boolean v3, v1, Lm6/e;->f:Z

    if-eqz v3, :cond_11e

    const/16 v31, 0x1

    goto :goto_121

    :cond_11e
    const/4 v3, 0x0

    const/16 v31, 0x0

    :goto_121
    new-instance v16, Lg6/d0;

    iget-wide v3, v1, Lm6/e;->u:J

    xor-int/lit8 v30, v10, 0x1

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->p:Lc5/t0;

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->q:Lc5/t0$e;

    const/16 v29, 0x1

    move-object/from16 v33, v1

    move-object/from16 v34, v2

    move-wide/from16 v21, v27

    move-wide/from16 v27, v23

    move-wide/from16 v23, v3

    invoke-direct/range {v16 .. v34}, Lg6/d0;-><init>(JJJJJJZZZLjava/lang/Object;Lc5/t0;Lc5/t0$e;)V

    :goto_13a
    move-object/from16 v1, v16

    goto :goto_17e

    :cond_13d
    cmp-long v9, v7, v21

    if-eqz v9, :cond_162

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_148

    goto :goto_162

    :cond_148
    if-nez v3, :cond_15f

    cmp-long v3, v7, v5

    if-nez v3, :cond_14f

    goto :goto_15f

    :cond_14f
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v4, v3, v2}, Ld7/j0;->e(Ljava/util/List;Ljava/lang/Long;Z)I

    move-result v2

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm6/e$c;

    iget-wide v7, v2, Lm6/e$d;->e:J

    :cond_15f
    :goto_15f
    move-wide/from16 v27, v7

    goto :goto_164

    :cond_162
    :goto_162
    move-wide/from16 v27, v23

    :goto_164
    new-instance v16, Lg6/d0;

    iget-wide v1, v1, Lm6/e;->u:J

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;->p:Lc5/t0;

    const/16 v34, 0x0

    const-wide/16 v25, 0x0

    const/16 v29, 0x1

    const/16 v30, 0x0

    const/16 v31, 0x1

    move-wide/from16 v23, v1

    move-wide/from16 v21, v1

    move-object/from16 v33, v3

    invoke-direct/range {v16 .. v34}, Lg6/d0;-><init>(JJJJJJZZZLjava/lang/Object;Lc5/t0;Lc5/t0$e;)V

    goto :goto_13a

    :goto_17e
    invoke-virtual {v0, v1}, Lg6/a;->t(Lc5/q1;)V

    return-void
.end method

###### Class com.google.android.exoplayer2.source.hls.HlsMediaSource.Factory (com.google.android.exoplayer2.source.hls.HlsMediaSource$Factory)
.class public final Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/v;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field public final a:Ll6/c;

.field public b:Ll6/h;

.field public final c:Lm6/a;

.field public final d:La0/a;

.field public final e:La1/h;

.field public f:Lh5/e;

.field public final g:Lc7/s;

.field public final h:I

.field public final i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/offline/StreamKey;",
            ">;"
        }
    .end annotation
.end field

.field public final j:J


# direct methods
.method public constructor <init>(Lc7/i$a;)V
    .registers 4

    new-instance v0, Ll6/c;

    invoke-direct {v0, p1}, Ll6/c;-><init>(Lc7/i$a;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->a:Ll6/c;

    new-instance p1, Lh5/c;

    invoke-direct {p1}, Lh5/c;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->f:Lh5/e;

    new-instance p1, Lm6/a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->c:Lm6/a;

    sget-object p1, Lm6/b;->o:La0/a;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->d:La0/a;

    sget-object p1, Ll6/h;->a:Ll6/d;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->b:Ll6/h;

    new-instance p1, Lc7/s;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->g:Lc7/s;

    new-instance p1, La1/h;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->e:La1/h;

    const/4 p1, 0x1

    iput p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->h:I

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->i:Ljava/util/List;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource$Factory;->j:J

    return-void
.end method
