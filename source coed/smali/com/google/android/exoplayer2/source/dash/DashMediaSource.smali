###### Class com.google.android.exoplayer2.source.dash.DashMediaSource (com.google.android.exoplayer2.source.dash.DashMediaSource)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource;
.super Lg6/a;


# instance fields
.field public A:Lc7/c0;

.field public B:Lj6/b;

.field public C:Landroid/os/Handler;

.field public D:Lc5/t0$e;

.field public E:Landroid/net/Uri;

.field public final F:Landroid/net/Uri;

.field public G:Lk6/c;

.field public H:Z

.field public I:J

.field public J:J

.field public K:J

.field public L:I

.field public M:J

.field public N:I

.field public final g:Lc5/t0;

.field public final h:Z

.field public final i:Lc7/i$a;

.field public final j:Lcom/google/android/exoplayer2/source/dash/c$a;

.field public final k:La1/h;

.field public final l:Lcom/google/android/exoplayer2/drm/e;

.field public final m:Lc7/w;

.field public final n:Lj6/a;

.field public final o:J

.field public final p:Lg6/u$a;

.field public final q:Lc7/z$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc7/z$a<",
            "+",
            "Lk6/c;",
            ">;"
        }
    .end annotation
.end field

.field public final r:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;

.field public final s:Ljava/lang/Object;

.field public final t:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/google/android/exoplayer2/source/dash/b;",
            ">;"
        }
    .end annotation
.end field

.field public final u:Landroidx/mediarouter/media/c0;

.field public final v:Lah/c2;

.field public final w:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;

.field public final x:Lc7/y;

.field public y:Lc7/i;

.field public z:Lc7/x;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "goog.exo.dash"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lc5/t0;Lc7/i$a;Lc7/z$a;Lcom/google/android/exoplayer2/source/dash/c$a;La1/h;Lcom/google/android/exoplayer2/drm/e;Lc7/s;J)V
    .registers 11

    invoke-direct {p0}, Lg6/a;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->g:Lc5/t0;

    iget-object v0, p1, Lc5/t0;->c:Lc5/t0$e;

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->D:Lc5/t0$e;

    iget-object p1, p1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lc5/t0$f;->a:Landroid/net/Uri;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->E:Landroid/net/Uri;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->F:Landroid/net/Uri;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->i:Lc7/i$a;

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->q:Lc7/z$a;

    iput-object p4, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->j:Lcom/google/android/exoplayer2/source/dash/c$a;

    iput-object p6, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->l:Lcom/google/android/exoplayer2/drm/e;

    iput-object p7, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->m:Lc7/w;

    iput-wide p8, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->o:J

    iput-object p5, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->k:La1/h;

    new-instance p2, Lj6/a;

    invoke-direct {p2}, Lj6/a;-><init>()V

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->n:Lj6/a;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->h:Z

    invoke-virtual {p0, p1}, Lg6/a;->o(Lg6/q$a;)Lg6/u$a;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->p:Lg6/u$a;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->s:Ljava/lang/Object;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->t:Landroid/util/SparseArray;

    new-instance p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;

    invoke-direct {p1, p0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;-><init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->w:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->M:J

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->K:J

    new-instance p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;

    invoke-direct {p1, p0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;-><init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->r:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;

    new-instance p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$f;

    invoke-direct {p1, p0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$f;-><init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->x:Lc7/y;

    new-instance p1, Landroidx/mediarouter/media/c0;

    const/4 p2, 0x4

    invoke-direct {p1, p0, p2}, Landroidx/mediarouter/media/c0;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->u:Landroidx/mediarouter/media/c0;

    new-instance p1, Lah/c2;

    const/4 p2, 0x5

    invoke-direct {p1, p0, p2}, Lah/c2;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->v:Lah/c2;

    return-void
.end method

.method public static v(Lk6/g;)Z
    .registers 6

    iget-object p0, p0, Lk6/g;->c:Ljava/util/List;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_4
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk6/a;

    iget v2, v2, Lk6/a;->b:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1c

    const/4 v4, 0x2

    if-ne v2, v4, :cond_19

    goto :goto_1c

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_1c
    :goto_1c
    return v3

    :cond_1d
    return v0
.end method


# virtual methods
.method public final c()Lc5/t0;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->g:Lc5/t0;

    return-object v0
.end method

.method public final k()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->x:Lc7/y;

    invoke-interface {v0}, Lc7/y;->a()V

    return-void
.end method

.method public final l(Lg6/o;)V
    .registers 7

    check-cast p1, Lcom/google/android/exoplayer2/source/dash/b;

    iget-object v0, p1, Lcom/google/android/exoplayer2/source/dash/b;->m:Lcom/google/android/exoplayer2/source/dash/d;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/google/android/exoplayer2/source/dash/d;->i:Z

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/dash/d;->d:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p1, Lcom/google/android/exoplayer2/source/dash/b;->r:[Li6/h;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v2, :cond_1b

    aget-object v4, v0, v3

    invoke-virtual {v4, p1}, Li6/h;->z(Lcom/google/android/exoplayer2/source/dash/b;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_1b
    iput-object v1, p1, Lcom/google/android/exoplayer2/source/dash/b;->q:Lg6/o$a;

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->t:Landroid/util/SparseArray;

    iget p1, p1, Lcom/google/android/exoplayer2/source/dash/b;->a:I

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public final n(Lg6/q$a;Lc7/m;J)Lg6/o;
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v4, p1

    iget-object v1, v4, Lg6/p;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->N:I

    sub-int/2addr v1, v2

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v2, v2, Lk6/c;->m:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_28

    if-ltz v1, :cond_1e

    if-lt v1, v2, :cond_28

    :cond_1e
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_28
    move v8, v1

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    invoke-virtual {v1, v8}, Lk6/c;->b(I)Lk6/g;

    move-result-object v1

    iget-wide v5, v1, Lk6/g;->b:J

    new-instance v14, Lg6/u$a;

    iget-object v1, v0, Lg6/a;->c:Lg6/u$a;

    iget-object v2, v1, Lg6/u$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    move-object v1, v14

    invoke-direct/range {v1 .. v6}, Lg6/u$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;J)V

    new-instance v12, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v1, v0, Lg6/a;->d:Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v2, 0x0

    invoke-direct {v12, v1, v2, v4}, Lcom/google/android/exoplayer2/drm/d$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;)V

    new-instance v4, Lcom/google/android/exoplayer2/source/dash/b;

    iget v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->N:I

    add-int v5, v1, v8

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v10, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->A:Lc7/c0;

    iget-wide v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->K:J

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->k:La1/h;

    iget-object v7, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->w:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;

    move-object/from16 v20, v7

    iget-object v7, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->n:Lj6/a;

    iget-object v9, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->j:Lcom/google/android/exoplayer2/source/dash/c$a;

    iget-object v11, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->l:Lcom/google/android/exoplayer2/drm/e;

    iget-object v13, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->m:Lc7/w;

    iget-object v15, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->x:Lc7/y;

    move-object/from16 v18, p2

    move-object/from16 v19, v3

    move-object/from16 v17, v15

    move-wide v15, v1

    invoke-direct/range {v4 .. v20}, Lcom/google/android/exoplayer2/source/dash/b;-><init>(ILk6/c;Lj6/a;ILcom/google/android/exoplayer2/source/dash/c$a;Lc7/c0;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;JLc7/y;Lc7/m;La1/h;Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;)V

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->t:Landroid/util/SparseArray;

    invoke-virtual {v1, v5, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object v4
.end method

.method public final s(Lc7/c0;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->A:Lc7/c0;

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->l:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {p1}, Lcom/google/android/exoplayer2/drm/e;->j()V

    iget-boolean p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->h:Z

    if-eqz p1, :cond_10

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    return-void

    :cond_10
    iget-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->i:Lc7/i$a;

    invoke-interface {p1}, Lc7/i$a;->a()Lc7/i;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y:Lc7/i;

    new-instance p1, Lc7/x;

    const-string v0, "DashMediaSource"

    invoke-direct {p1, v0}, Lc7/x;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z()V

    return-void
.end method

.method public final u()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->H:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y:Lc7/i;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    if-eqz v2, :cond_f

    invoke-virtual {v2, v1}, Lc7/x;->e(Lc7/x$e;)V

    iput-object v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    :cond_f
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->I:J

    iput-wide v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->J:J

    iget-boolean v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->h:Z

    if-eqz v2, :cond_1c

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    goto :goto_1d

    :cond_1c
    move-object v2, v1

    :goto_1d
    iput-object v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->F:Landroid/net/Uri;

    iput-object v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->E:Landroid/net/Uri;

    iput-object v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->B:Lj6/b;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    if-eqz v2, :cond_2e

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    :cond_2e
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->K:J

    iput v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->L:I

    iput-wide v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->M:J

    iput v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->N:I

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->t:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->n:Lj6/a;

    iget-object v1, v0, Lj6/a;->a:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iget-object v1, v0, Lj6/a;->b:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iget-object v0, v0, Lj6/a;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->l:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/e;->release()V

    return-void
.end method

.method public final w()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    new-instance v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;

    invoke-direct {v1, p0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;-><init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V

    sget-object v2, Ld7/b0;->b:Ljava/lang/Object;

    monitor-enter v2

    :try_start_a
    sget-boolean v3, Ld7/b0;->c:Z

    monitor-exit v2
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_2b

    if-eqz v3, :cond_13

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;->a()V

    return-void

    :cond_13
    if-nez v0, :cond_1c

    new-instance v0, Lc7/x;

    const-string v2, "SntpClient"

    invoke-direct {v0, v2}, Lc7/x;-><init>(Ljava/lang/String;)V

    :cond_1c
    new-instance v2, Ld7/b0$b;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v3, Ld7/b0$a;

    invoke-direct {v3, v1}, Ld7/b0$a;-><init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v2, v3, v1}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    return-void

    :catchall_2b
    move-exception v0

    :try_start_2c
    monitor-exit v2
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw v0
.end method

.method public final x(Lc7/z;)V
    .registers 13

    new-instance v1, Lg6/k;

    iget-wide v2, p1, Lc7/z;->a:J

    iget-object v0, p1, Lc7/z;->d:Lc7/b0;

    iget-object v2, v0, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v0, v0, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v1, v0}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->m:Lc7/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, p1, Lc7/z;->c:I

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->p:Lg6/u$a;

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v10}, Lg6/u$a;->d(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void
.end method

.method public final y(Z)V
    .registers 42

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    iget-object v3, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->t:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v2, v4, :cond_bb

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    iget v6, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->N:I

    if-lt v4, v6, :cond_b7

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer2/source/dash/b;

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget v7, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->N:I

    sub-int/2addr v4, v7

    iput-object v6, v3, Lcom/google/android/exoplayer2/source/dash/b;->u:Lk6/c;

    iput v4, v3, Lcom/google/android/exoplayer2/source/dash/b;->v:I

    iget-object v7, v3, Lcom/google/android/exoplayer2/source/dash/b;->m:Lcom/google/android/exoplayer2/source/dash/d;

    iput-boolean v1, v7, Lcom/google/android/exoplayer2/source/dash/d;->h:Z

    iput-object v6, v7, Lcom/google/android/exoplayer2/source/dash/d;->f:Lk6/c;

    iget-object v8, v7, Lcom/google/android/exoplayer2/source/dash/d;->e:Ljava/util/TreeMap;

    invoke-virtual {v8}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_34
    :goto_34
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_56

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    iget-object v11, v7, Lcom/google/android/exoplayer2/source/dash/d;->f:Lk6/c;

    iget-wide v11, v11, Lk6/c;->h:J

    cmp-long v13, v9, v11

    if-gez v13, :cond_34

    invoke-interface {v8}, Ljava/util/Iterator;->remove()V

    goto :goto_34

    :cond_56
    iget-object v7, v3, Lcom/google/android/exoplayer2/source/dash/b;->r:[Li6/h;

    if-eqz v7, :cond_6f

    array-length v8, v7

    const/4 v9, 0x0

    :goto_5c
    if-ge v9, v8, :cond_6a

    aget-object v10, v7, v9

    iget-object v10, v10, Li6/h;->e:Li6/i;

    check-cast v10, Lcom/google/android/exoplayer2/source/dash/a;

    invoke-interface {v10, v6, v4}, Lcom/google/android/exoplayer2/source/dash/a;->d(Lk6/c;I)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_5c

    :cond_6a
    iget-object v7, v3, Lcom/google/android/exoplayer2/source/dash/b;->q:Lg6/o$a;

    invoke-interface {v7, v3}, Lg6/b0$a;->a(Lg6/b0;)V

    :cond_6f
    invoke-virtual {v6, v4}, Lk6/c;->b(I)Lk6/g;

    move-result-object v7

    iget-object v7, v7, Lk6/g;->d:Ljava/util/List;

    iput-object v7, v3, Lcom/google/android/exoplayer2/source/dash/b;->w:Ljava/util/List;

    iget-object v7, v3, Lcom/google/android/exoplayer2/source/dash/b;->s:[Lj6/f;

    array-length v8, v7

    const/4 v9, 0x0

    :goto_7b
    if-ge v9, v8, :cond_b7

    aget-object v10, v7, v9

    iget-object v11, v3, Lcom/google/android/exoplayer2/source/dash/b;->w:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_85
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_b4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lk6/f;

    invoke-virtual {v12}, Lk6/f;->a()Ljava/lang/String;

    move-result-object v13

    iget-object v14, v10, Lj6/f;->e:Lk6/f;

    invoke-virtual {v14}, Lk6/f;->a()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_85

    iget-object v11, v6, Lk6/c;->m:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    sub-int/2addr v11, v5

    iget-boolean v13, v6, Lk6/c;->d:Z

    if-eqz v13, :cond_b0

    if-ne v4, v11, :cond_b0

    const/4 v11, 0x1

    goto :goto_b1

    :cond_b0
    const/4 v11, 0x0

    :goto_b1
    invoke-virtual {v10, v12, v11}, Lj6/f;->c(Lk6/f;Z)V

    :cond_b4
    add-int/lit8 v9, v9, 0x1

    goto :goto_7b

    :cond_b7
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4

    :cond_bb
    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    invoke-virtual {v2, v1}, Lk6/c;->b(I)Lk6/g;

    move-result-object v2

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v3, v3, Lk6/c;->m:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v5

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    invoke-virtual {v4, v3}, Lk6/c;->b(I)Lk6/g;

    move-result-object v4

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    invoke-virtual {v6, v3}, Lk6/c;->d(I)J

    move-result-wide v6

    iget-wide v8, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->K:J

    invoke-static {v8, v9}, Ld7/j0;->u(J)J

    move-result-wide v8

    invoke-static {v8, v9}, Lc5/f;->b(J)J

    move-result-wide v8

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    invoke-virtual {v3, v1}, Lk6/c;->d(I)J

    move-result-wide v10

    iget-wide v12, v2, Lk6/g;->b:J

    iget-object v3, v2, Lk6/g;->c:Ljava/util/List;

    invoke-static {v12, v13}, Lc5/f;->b(J)J

    move-result-wide v12

    invoke-static {v2}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->v(Lk6/g;)Z

    move-result v14

    move-wide/from16 v17, v6

    move-wide v5, v12

    const/4 v15, 0x0

    const/16 v16, 0x1

    :goto_f8
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    move-object/from16 v19, v2

    if-ge v15, v7, :cond_145

    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lk6/a;

    const-wide/16 v21, 0x0

    iget-object v1, v7, Lk6/a;->c:Ljava/util/List;

    if-eqz v14, :cond_111

    iget v2, v7, Lk6/a;->b:I

    const/4 v7, 0x3

    if-eq v2, v7, :cond_117

    :cond_111
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_119

    :cond_117
    move-object v7, v3

    goto :goto_13e

    :cond_119
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk6/j;

    invoke-virtual {v1}, Lk6/j;->h()Lj6/c;

    move-result-object v1

    if-nez v1, :cond_127

    goto :goto_148

    :cond_127
    invoke-interface {v1, v10, v11, v8, v9}, Lj6/c;->n(JJ)J

    move-result-wide v23

    cmp-long v2, v23, v21

    if-nez v2, :cond_130

    goto :goto_148

    :cond_130
    move-object v7, v3

    invoke-interface {v1, v10, v11, v8, v9}, Lj6/c;->f(JJ)J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lj6/c;->a(J)J

    move-result-wide v1

    add-long/2addr v1, v12

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    :goto_13e
    add-int/lit8 v15, v15, 0x1

    move-object v3, v7

    move-object/from16 v2, v19

    const/4 v1, 0x0

    goto :goto_f8

    :cond_145
    const-wide/16 v21, 0x0

    move-wide v12, v5

    :goto_148
    iget-wide v1, v4, Lk6/g;->b:J

    iget-object v3, v4, Lk6/g;->c:Ljava/util/List;

    invoke-static {v1, v2}, Lc5/f;->b(J)J

    move-result-wide v1

    invoke-static {v4}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->v(Lk6/g;)Z

    move-result v4

    const-wide v5, 0x7fffffffffffffffL

    const/4 v7, 0x0

    :goto_15a
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    if-ge v7, v10, :cond_1bb

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lk6/a;

    iget-object v11, v10, Lk6/a;->c:Ljava/util/List;

    if-eqz v4, :cond_170

    iget v10, v10, Lk6/a;->b:I

    const/4 v14, 0x3

    if-eq v10, v14, :cond_177

    goto :goto_171

    :cond_170
    const/4 v14, 0x3

    :goto_171
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_17c

    :cond_177
    move-wide/from16 v25, v1

    move-wide/from16 v14, v17

    goto :goto_1b4

    :cond_17c
    const/4 v10, 0x0

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lk6/j;

    invoke-virtual {v11}, Lk6/j;->h()Lj6/c;

    move-result-object v10

    if-nez v10, :cond_18c

    add-long v1, v1, v17

    goto :goto_1bc

    :cond_18c
    move-wide/from16 v14, v17

    invoke-interface {v10, v14, v15, v8, v9}, Lj6/c;->n(JJ)J

    move-result-wide v17

    cmp-long v11, v17, v21

    if-nez v11, :cond_197

    goto :goto_1bc

    :cond_197
    invoke-interface {v10, v14, v15, v8, v9}, Lj6/c;->f(JJ)J

    move-result-wide v23

    add-long v23, v23, v17

    const-wide/16 v17, 0x1

    move-wide/from16 v25, v1

    sub-long v1, v23, v17

    invoke-interface {v10, v1, v2}, Lj6/c;->a(J)J

    move-result-wide v17

    add-long v17, v17, v25

    invoke-interface {v10, v1, v2, v14, v15}, Lj6/c;->e(JJ)J

    move-result-wide v1

    add-long v1, v1, v17

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    move-wide v5, v1

    :goto_1b4
    add-int/lit8 v7, v7, 0x1

    move-wide/from16 v17, v14

    move-wide/from16 v1, v25

    goto :goto_15a

    :cond_1bb
    move-wide v1, v5

    :goto_1bc
    iget-object v4, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-boolean v4, v4, Lk6/c;->d:Z

    if-eqz v4, :cond_1ea

    const/4 v4, 0x0

    :goto_1c3
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1e8

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lk6/a;

    iget-object v5, v5, Lk6/a;->c:Ljava/util/List;

    const/4 v10, 0x0

    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lk6/j;

    invoke-virtual {v5}, Lk6/j;->h()Lj6/c;

    move-result-object v5

    if-eqz v5, :cond_1ea

    invoke-interface {v5}, Lj6/c;->c()Z

    move-result v5

    if-eqz v5, :cond_1e5

    goto :goto_1ea

    :cond_1e5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c3

    :cond_1e8
    const/4 v3, 0x1

    goto :goto_1eb

    :cond_1ea
    :goto_1ea
    const/4 v3, 0x0

    :goto_1eb
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v3, :cond_204

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-wide v6, v6, Lk6/c;->f:J

    cmp-long v10, v6, v4

    if-eqz v10, :cond_204

    invoke-static {v6, v7}, Lc5/f;->b(J)J

    move-result-wide v6

    sub-long v6, v1, v6

    invoke-static {v12, v13, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    :cond_204
    sub-long v33, v1, v12

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-boolean v2, v1, Lk6/c;->d:Z

    if-eqz v2, :cond_31d

    iget-wide v1, v1, Lk6/c;->a:J

    cmp-long v6, v1, v4

    if-eqz v6, :cond_214

    const/4 v2, 0x1

    goto :goto_215

    :cond_214
    const/4 v2, 0x0

    :goto_215
    invoke-static {v2}, Ld7/a;->d(Z)V

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-wide v1, v1, Lk6/c;->a:J

    invoke-static {v1, v2}, Lc5/f;->b(J)J

    move-result-wide v1

    sub-long/2addr v8, v1

    sub-long/2addr v8, v12

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->g:Lc5/t0;

    iget-object v1, v1, Lc5/t0;->c:Lc5/t0$e;

    iget-wide v6, v1, Lc5/t0$e;->c:J

    cmp-long v2, v6, v4

    if-eqz v2, :cond_22d

    goto :goto_23e

    :cond_22d
    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v2, v2, Lk6/c;->j:Lk6/l;

    if-eqz v2, :cond_23a

    iget-wide v6, v2, Lk6/l;->c:J

    cmp-long v2, v6, v4

    if-eqz v2, :cond_23a

    goto :goto_23e

    :cond_23a
    invoke-static {v8, v9}, Lc5/f;->c(J)J

    move-result-wide v6

    :goto_23e
    iget-wide v10, v1, Lc5/t0$e;->b:J

    cmp-long v2, v10, v4

    if-eqz v2, :cond_247

    :cond_244
    :goto_244
    move-wide/from16 v25, v10

    goto :goto_272

    :cond_247
    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v2, v2, Lk6/c;->j:Lk6/l;

    if-eqz v2, :cond_254

    iget-wide v10, v2, Lk6/l;->b:J

    cmp-long v2, v10, v4

    if-eqz v2, :cond_254

    goto :goto_244

    :cond_254
    sub-long v10, v8, v33

    invoke-static {v10, v11}, Lc5/f;->c(J)J

    move-result-wide v10

    cmp-long v2, v10, v21

    if-gez v2, :cond_264

    cmp-long v2, v6, v21

    if-lez v2, :cond_264

    move-wide/from16 v10, v21

    :cond_264
    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-wide v14, v2, Lk6/c;->c:J

    cmp-long v2, v14, v4

    if-eqz v2, :cond_244

    add-long/2addr v10, v14

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    goto :goto_244

    :goto_272
    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->D:Lc5/t0$e;

    iget-wide v10, v2, Lc5/t0$e;->a:J

    cmp-long v2, v10, v4

    if-eqz v2, :cond_27b

    goto :goto_291

    :cond_27b
    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v10, v2, Lk6/c;->j:Lk6/l;

    if-eqz v10, :cond_288

    iget-wide v10, v10, Lk6/l;->a:J

    cmp-long v14, v10, v4

    if-eqz v14, :cond_288

    goto :goto_291

    :cond_288
    iget-wide v10, v2, Lk6/c;->g:J

    cmp-long v2, v10, v4

    if-eqz v2, :cond_28f

    goto :goto_291

    :cond_28f
    iget-wide v10, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->o:J

    :goto_291
    cmp-long v2, v10, v25

    if-gez v2, :cond_297

    move-wide/from16 v10, v25

    :cond_297
    const-wide/16 v14, 0x2

    move-wide/from16 v17, v4

    const-wide/32 v4, 0x4c4b40

    cmp-long v2, v10, v6

    if-lez v2, :cond_2b5

    div-long v10, v33, v14

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    sub-long v10, v8, v10

    invoke-static {v10, v11}, Lc5/f;->c(J)J

    move-result-wide v23

    move-wide/from16 v27, v6

    invoke-static/range {v23 .. v28}, Ld7/j0;->l(JJJ)J

    move-result-wide v10

    goto :goto_2b7

    :cond_2b5
    move-wide/from16 v27, v6

    :goto_2b7
    iget v2, v1, Lc5/t0$e;->d:F

    const v6, -0x800001

    cmpl-float v7, v2, v6

    if-eqz v7, :cond_2c3

    :goto_2c0
    move/from16 v30, v2

    goto :goto_2cf

    :cond_2c3
    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v2, v2, Lk6/c;->j:Lk6/l;

    if-eqz v2, :cond_2cc

    iget v2, v2, Lk6/l;->d:F

    goto :goto_2c0

    :cond_2cc
    const v30, -0x800001

    :goto_2cf
    iget v1, v1, Lc5/t0$e;->e:F

    cmpl-float v2, v1, v6

    if-eqz v2, :cond_2d8

    move/from16 v31, v1

    goto :goto_2e6

    :cond_2d8
    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v1, v1, Lk6/c;->j:Lk6/l;

    if-eqz v1, :cond_2e3

    iget v6, v1, Lk6/l;->e:F

    move/from16 v31, v6

    goto :goto_2e6

    :cond_2e3
    const v31, -0x800001

    :goto_2e6
    new-instance v23, Lc5/t0$e;

    move-wide/from16 v28, v27

    move-wide/from16 v26, v25

    move-wide/from16 v24, v10

    invoke-direct/range {v23 .. v31}, Lc5/t0$e;-><init>(JJJFF)V

    move-object/from16 v1, v23

    iput-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->D:Lc5/t0$e;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-wide v1, v1, Lk6/c;->a:J

    invoke-static {v12, v13}, Lc5/f;->c(J)J

    move-result-wide v6

    add-long/2addr v6, v1

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->D:Lc5/t0$e;

    iget-wide v1, v1, Lc5/t0$e;->a:J

    invoke-static {v1, v2}, Lc5/f;->b(J)J

    move-result-wide v1

    sub-long/2addr v8, v1

    div-long v1, v33, v14

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    cmp-long v4, v8, v1

    if-gez v4, :cond_318

    move-wide/from16 v35, v1

    move-wide/from16 v26, v6

    :goto_315
    move-object/from16 v1, v19

    goto :goto_325

    :cond_318
    move-wide/from16 v26, v6

    move-wide/from16 v35, v8

    goto :goto_315

    :cond_31d
    move-wide/from16 v17, v4

    move-wide/from16 v26, v17

    move-object/from16 v1, v19

    move-wide/from16 v35, v21

    :goto_325
    iget-wide v1, v1, Lk6/g;->b:J

    invoke-static {v1, v2}, Lc5/f;->b(J)J

    move-result-wide v1

    sub-long v31, v12, v1

    new-instance v23, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-wide v4, v1, Lk6/c;->a:J

    iget-wide v6, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->K:J

    iget v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->N:I

    iget-boolean v8, v1, Lk6/c;->d:Z

    if-eqz v8, :cond_340

    iget-object v8, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->D:Lc5/t0$e;

    :goto_33d
    move-object/from16 v39, v8

    goto :goto_342

    :cond_340
    const/4 v8, 0x0

    goto :goto_33d

    :goto_342
    iget-object v8, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->g:Lc5/t0;

    move-object/from16 v37, v1

    move/from16 v30, v2

    move-wide/from16 v24, v4

    move-wide/from16 v28, v6

    move-object/from16 v38, v8

    invoke-direct/range {v23 .. v39}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;-><init>(JJJIJJJLk6/c;Lc5/t0;Lc5/t0$e;)V

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Lg6/a;->t(Lc5/q1;)V

    iget-boolean v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->h:Z

    if-nez v1, :cond_467

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->v:Lah/c2;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v4, 0x1388

    if-eqz v3, :cond_434

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-wide v6, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->K:J

    invoke-static {v6, v7}, Ld7/j0;->u(J)J

    move-result-wide v6

    iget-object v8, v3, Lk6/c;->m:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-virtual {v3, v8}, Lk6/c;->b(I)Lk6/g;

    move-result-object v9

    iget-wide v10, v9, Lk6/g;->b:J

    iget-object v9, v9, Lk6/g;->c:Ljava/util/List;

    invoke-static {v10, v11}, Lc5/f;->b(J)J

    move-result-wide v10

    invoke-virtual {v3, v8}, Lk6/c;->d(I)J

    move-result-wide v12

    invoke-static {v6, v7}, Lc5/f;->b(J)J

    move-result-wide v6

    iget-wide v14, v3, Lk6/c;->a:J

    invoke-static {v14, v15}, Lc5/f;->b(J)J

    move-result-wide v14

    invoke-static {v4, v5}, Lc5/f;->b(J)J

    move-result-wide v19

    const/4 v3, 0x0

    :goto_396
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v8

    if-ge v3, v8, :cond_3dd

    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lk6/a;

    iget-object v8, v8, Lk6/a;->c:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v23

    if-eqz v23, :cond_3ac

    const/4 v4, 0x0

    goto :goto_3d8

    :cond_3ac
    const/4 v4, 0x0

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lk6/j;

    invoke-virtual {v5}, Lk6/j;->h()Lj6/c;

    move-result-object v5

    if-eqz v5, :cond_3d8

    add-long v25, v14, v10

    invoke-interface {v5, v12, v13, v6, v7}, Lj6/c;->i(JJ)J

    move-result-wide v27

    add-long v27, v27, v25

    sub-long v27, v27, v6

    const-wide/32 v25, 0x186a0

    sub-long v29, v19, v25

    cmp-long v5, v27, v29

    if-ltz v5, :cond_3d6

    cmp-long v5, v27, v19

    if-lez v5, :cond_3d8

    add-long v25, v19, v25

    cmp-long v5, v27, v25

    if-gez v5, :cond_3d8

    :cond_3d6
    move-wide/from16 v19, v27

    :cond_3d8
    :goto_3d8
    add-int/lit8 v3, v3, 0x1

    const-wide/16 v4, 0x1388

    goto :goto_396

    :cond_3dd
    sget-object v3, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v4, 0x3e8

    div-long v6, v19, v4

    mul-long v8, v4, v6

    sub-long v8, v19, v8

    cmp-long v10, v8, v21

    if-nez v10, :cond_3ef

    goto :goto_428

    :cond_3ef
    xor-long v11, v19, v4

    const/16 v13, 0x3f

    shr-long/2addr v11, v13

    long-to-int v12, v11

    or-int/lit8 v11, v12, 0x1

    sget-object v12, Lr9/c;->a:[I

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v3, v12, v3

    packed-switch v3, :pswitch_data_468

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    :pswitch_408
    invoke-static {v8, v9}, Ljava/lang/Math;->abs(J)J

    move-result-wide v8

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    sub-long/2addr v3, v8

    sub-long/2addr v8, v3

    cmp-long v3, v8, v21

    if-nez v3, :cond_41b

    sget-object v3, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    sget-object v3, Ljava/math/RoundingMode;->HALF_EVEN:Ljava/math/RoundingMode;

    goto :goto_428

    :cond_41b
    if-lez v3, :cond_428

    goto :goto_423

    :pswitch_41e
    if-lez v11, :cond_428

    goto :goto_423

    :pswitch_421
    if-gez v11, :cond_428

    :goto_423
    :pswitch_423
    int-to-long v3, v11

    add-long/2addr v6, v3

    goto :goto_428

    :pswitch_426
    if-nez v10, :cond_42c

    :cond_428
    :goto_428
    :pswitch_428
    invoke-virtual {v1, v2, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_434

    :cond_42c
    new-instance v1, Ljava/lang/ArithmeticException;

    const-string v2, "mode was UNNECESSARY, but rounding was necessary"

    invoke-direct {v1, v2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_434
    :goto_434
    iget-boolean v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->H:Z

    if-eqz v1, :cond_43c

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z()V

    return-void

    :cond_43c
    if-eqz p1, :cond_467

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-boolean v2, v1, Lk6/c;->d:Z

    if-eqz v2, :cond_467

    iget-wide v1, v1, Lk6/c;->e:J

    cmp-long v3, v1, v17

    if-eqz v3, :cond_467

    cmp-long v3, v1, v21

    if-nez v3, :cond_451

    const-wide/16 v4, 0x1388

    goto :goto_452

    :cond_451
    move-wide v4, v1

    :goto_452
    iget-wide v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->I:J

    add-long/2addr v1, v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    move-wide/from16 v3, v21

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->u:Landroidx/mediarouter/media/c0;

    invoke-virtual {v3, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_467
    return-void

    :pswitch_data_468
    .packed-switch 0x1
        :pswitch_426
        :pswitch_428
        :pswitch_421
        :pswitch_423
        :pswitch_41e
        :pswitch_408
        :pswitch_408
        :pswitch_408
    .end packed-switch
.end method

.method public final z()V
    .registers 16

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->u:Landroidx/mediarouter/media/c0;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->c()Z

    move-result v0

    if-eqz v0, :cond_10

    return-void

    :cond_10
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->H:Z

    return-void

    :cond_1c
    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->s:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1f
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->E:Landroid/net/Uri;

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_5b

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->H:Z

    new-instance v1, Lc7/z;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y:Lc7/i;

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->q:Lc7/z$a;

    const/4 v4, 0x4

    invoke-direct {v1, v2, v0, v4, v3}, Lc7/z;-><init>(Lc7/i;Landroid/net/Uri;ILc7/z$a;)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->r:Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->m:Lc7/w;

    check-cast v2, Lc7/s;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x3

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    invoke-virtual {v3, v1, v0, v2}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->p:Lg6/u$a;

    new-instance v5, Lg6/k;

    iget-object v0, v1, Lc7/z;->b:Lc7/l;

    invoke-direct {v5, v0}, Lg6/k;-><init>(Lc7/l;)V

    iget v6, v1, Lc7/z;->c:I

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v14}, Lg6/u$a;->l(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void

    :catchall_5b
    move-exception v0

    :try_start_5c
    monitor-exit v1
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw v0
.end method

###### Class com.google.android.exoplayer2.source.dash.DashMediaSource.Factory (com.google.android.exoplayer2.source.dash.DashMediaSource$Factory)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/v;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/dash/c$a;

.field public final b:Lc7/i$a;

.field public c:Lh5/e;

.field public final d:La1/h;

.field public final e:Lc7/s;

.field public final f:J

.field public final g:J

.field public h:Lpg/b;

.field public final i:Ljava/util/List;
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

    new-instance v0, Lcom/google/android/exoplayer2/source/dash/c$a;

    invoke-direct {v0, p1}, Lcom/google/android/exoplayer2/source/dash/c$a;-><init>(Lc7/i$a;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->a:Lcom/google/android/exoplayer2/source/dash/c$a;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->b:Lc7/i$a;

    new-instance p1, Lh5/c;

    invoke-direct {p1}, Lh5/c;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->c:Lh5/e;

    new-instance p1, Lc7/s;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->e:Lc7/s;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->f:J

    const-wide/16 v0, 0x7530

    iput-wide v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->g:J

    new-instance p1, La1/h;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->d:La1/h;

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$Factory;->i:Ljava/util/List;

    return-void
.end method

###### Class com.google.android.exoplayer2.source.dash.DashMediaSource.a (com.google.android.exoplayer2.source.dash.DashMediaSource$a)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$a;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    sget-object v1, Ld7/b0;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    sget-boolean v2, Ld7/b0;->c:Z

    if-eqz v2, :cond_e

    sget-wide v2, Ld7/b0;->d:J

    goto :goto_13

    :catchall_c
    move-exception v0

    goto :goto_1b

    :cond_e
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    :goto_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_c

    iput-wide v2, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->K:J

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    return-void

    :goto_1b
    :try_start_1b
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_c

    throw v0
.end method

###### Class com.google.android.exoplayer2.source.dash.DashMediaSource.b (com.google.android.exoplayer2.source.dash.DashMediaSource$b)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;
.super Lc5/q1;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final b:J

.field public final c:J

.field public final d:J

.field public final e:I

.field public final f:J

.field public final g:J

.field public final h:J

.field public final i:Lk6/c;

.field public final j:Lc5/t0;

.field public final k:Lc5/t0$e;


# direct methods
.method public constructor <init>(JJJIJJJLk6/c;Lc5/t0;Lc5/t0$e;)V
    .registers 23

    move-object/from16 v0, p14

    move-object/from16 v1, p16

    invoke-direct {p0}, Lc5/q1;-><init>()V

    iget-boolean v2, v0, Lk6/c;->d:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_f

    const/4 v5, 0x1

    goto :goto_10

    :cond_f
    const/4 v5, 0x0

    :goto_10
    if-ne v2, v5, :cond_13

    const/4 v3, 0x1

    :cond_13
    invoke-static {v3}, Ld7/a;->d(Z)V

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->b:J

    iput-wide p3, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->c:J

    iput-wide p5, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->d:J

    iput p7, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->e:I

    iput-wide p8, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->f:J

    move-wide/from16 p1, p10

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->g:J

    move-wide/from16 p1, p12

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->h:J

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->i:Lk6/c;

    move-object/from16 p1, p15

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->j:Lc5/t0;

    iput-object v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->k:Lc5/t0$e;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)I
    .registers 4

    instance-of v0, p1, Ljava/lang/Integer;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->e:I

    sub-int/2addr p1, v0

    if-ltz p1, :cond_19

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->h()I

    move-result v0

    if-lt p1, v0, :cond_18

    goto :goto_19

    :cond_18
    return p1

    :cond_19
    :goto_19
    return v1
.end method

.method public final f(ILc5/q1$b;Z)Lc5/q1$b;
    .registers 13

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->h()I

    move-result v0

    invoke-static {p1, v0}, Ld7/a;->c(II)V

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->i:Lk6/c;

    if-eqz p3, :cond_13

    invoke-virtual {v1, p1}, Lk6/c;->b(I)Lk6/g;

    move-result-object v2

    iget-object v2, v2, Lk6/g;->a:Ljava/lang/String;

    goto :goto_14

    :cond_13
    move-object v2, v0

    :goto_14
    if-eqz p3, :cond_1d

    iget p3, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->e:I

    add-int/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_1d
    invoke-virtual {v1, p1}, Lk6/c;->d(I)J

    move-result-wide v3

    invoke-virtual {v1, p1}, Lk6/c;->b(I)Lk6/g;

    move-result-object p1

    iget-wide v5, p1, Lk6/g;->b:J

    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Lk6/c;->b(I)Lk6/g;

    move-result-object p3

    iget-wide v7, p3, Lk6/g;->b:J

    sub-long/2addr v5, v7

    invoke-static {v5, v6}, Lc5/f;->b(J)J

    move-result-wide v5

    iget-wide v7, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->f:J

    sub-long/2addr v5, v7

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p3, Lh6/a;->c:Lh6/a;

    iput-object v2, p2, Lc5/q1$b;->a:Ljava/lang/Object;

    iput-object v0, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    iput p1, p2, Lc5/q1$b;->c:I

    iput-wide v3, p2, Lc5/q1$b;->d:J

    iput-wide v5, p2, Lc5/q1$b;->e:J

    iput-object p3, p2, Lc5/q1$b;->g:Lh6/a;

    iput-boolean p1, p2, Lc5/q1$b;->f:Z

    return-object p2
.end method

.method public final h()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->i:Lk6/c;

    iget-object v0, v0, Lk6/c;->m:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final l(I)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->h()I

    move-result v0

    invoke-static {p1, v0}, Ld7/a;->c(II)V

    iget v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->e:I

    add-int/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public final m(ILc5/q1$c;J)Lc5/q1$c;
    .registers 28

    move-object/from16 v0, p0

    const/4 v1, 0x1

    move/from16 v2, p1

    invoke-static {v2, v1}, Ld7/a;->c(II)V

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->i:Lk6/c;

    iget-boolean v2, v5, Lk6/c;->d:Z

    const/4 v3, 0x0

    iget-wide v6, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->h:J

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v2, :cond_ae

    iget-wide v10, v5, Lk6/c;->e:J

    cmp-long v2, v10, v8

    if-eqz v2, :cond_ae

    iget-wide v10, v5, Lk6/c;->b:J

    cmp-long v2, v10, v8

    if-nez v2, :cond_ae

    const-wide/16 v10, 0x0

    cmp-long v2, p3, v10

    if-lez v2, :cond_38

    add-long v6, v6, p3

    iget-wide v12, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->g:J

    cmp-long v2, v6, v12

    if-lez v2, :cond_38

    move-wide v6, v8

    move-wide/from16 v17, v6

    const/4 v1, 0x0

    const/16 v16, 0x1

    goto/16 :goto_b3

    :cond_38
    iget-wide v12, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->f:J

    add-long/2addr v12, v6

    invoke-virtual {v5, v3}, Lk6/c;->d(I)J

    move-result-wide v14

    const/4 v2, 0x0

    :goto_40
    iget-object v4, v5, Lk6/c;->m:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v1

    if-ge v2, v4, :cond_55

    cmp-long v4, v12, v14

    if-ltz v4, :cond_55

    sub-long/2addr v12, v14

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v5, v2}, Lk6/c;->d(I)J

    move-result-wide v14

    goto :goto_40

    :cond_55
    invoke-virtual {v5, v2}, Lk6/c;->b(I)Lk6/g;

    move-result-object v2

    iget-object v4, v2, Lk6/g;->c:Ljava/util/List;

    const/16 v16, 0x1

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    move-wide/from16 v17, v8

    const/4 v8, 0x0

    :goto_64
    const/4 v9, -0x1

    if-ge v8, v1, :cond_7c

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-wide/from16 v20, v10

    move-object/from16 v10, v19

    check-cast v10, Lk6/a;

    iget v10, v10, Lk6/a;->b:I

    const/4 v11, 0x2

    if-ne v10, v11, :cond_77

    goto :goto_7f

    :cond_77
    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v10, v20

    goto :goto_64

    :cond_7c
    move-wide/from16 v20, v10

    const/4 v8, -0x1

    :goto_7f
    if-ne v8, v9, :cond_82

    goto :goto_ac

    :cond_82
    iget-object v1, v2, Lk6/g;->c:Ljava/util/List;

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk6/a;

    iget-object v1, v1, Lk6/a;->c:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk6/j;

    invoke-virtual {v1}, Lk6/j;->h()Lj6/c;

    move-result-object v1

    if-eqz v1, :cond_ac

    invoke-interface {v1, v14, v15}, Lj6/c;->k(J)J

    move-result-wide v8

    cmp-long v2, v8, v20

    if-nez v2, :cond_a1

    goto :goto_ac

    :cond_a1
    invoke-interface {v1, v12, v13, v14, v15}, Lj6/c;->b(JJ)J

    move-result-wide v8

    invoke-interface {v1, v8, v9}, Lj6/c;->a(J)J

    move-result-wide v1

    add-long/2addr v1, v6

    sub-long v6, v1, v12

    :cond_ac
    :goto_ac
    const/4 v1, 0x0

    goto :goto_b3

    :cond_ae
    move-wide/from16 v17, v8

    const/16 v16, 0x1

    goto :goto_ac

    :goto_b3
    sget-object v3, Lc5/q1$c;->r:Ljava/lang/Object;

    iget-boolean v2, v5, Lk6/c;->d:Z

    if-eqz v2, :cond_c7

    iget-wide v8, v5, Lk6/c;->e:J

    cmp-long v2, v8, v17

    if-eqz v2, :cond_c7

    iget-wide v8, v5, Lk6/c;->b:J

    cmp-long v2, v8, v17

    if-nez v2, :cond_c7

    const/4 v13, 0x1

    goto :goto_c8

    :cond_c7
    const/4 v13, 0x0

    :goto_c8
    invoke-virtual {v0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->h()I

    move-result v1

    add-int/lit8 v20, v1, -0x1

    iget-wide v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->f:J

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->j:Lc5/t0;

    move-wide v15, v6

    iget-wide v6, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->b:J

    iget-wide v8, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->c:J

    iget-wide v10, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->d:J

    iget-object v14, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->k:Lc5/t0$e;

    move/from16 p1, v13

    iget-wide v12, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$b;->g:J

    const/16 v19, 0x0

    move-wide/from16 v21, v1

    move-wide/from16 v17, v12

    const/4 v12, 0x1

    move/from16 v13, p1

    move-object/from16 v2, p2

    invoke-virtual/range {v2 .. v22}, Lc5/q1$c;->b(Ljava/lang/Object;Lc5/t0;Ljava/lang/Object;JJJZZLc5/t0$e;JJIIJ)V

    return-object p2
.end method

.method public final o()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class com.google.android.exoplayer2.source.dash.DashMediaSource.c (com.google.android.exoplayer2.source.dash.DashMediaSource$c)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/source/dash/d$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    return-void
.end method

###### Class com.google.android.exoplayer2.source.dash.DashMediaSource.d (com.google.android.exoplayer2.source.dash.DashMediaSource$d)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource$d;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/z$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/z$a<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "(.+?)(Z|((\\+|-|\u2212)(\\d\\d)(:?(\\d\\d))?))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$d;->a:Ljava/util/regex/Pattern;

    return-void
.end method


# virtual methods
.method public final a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string p1, "Couldn\'t parse timestamp: "

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-direct {v1, p2, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    :try_start_13
    sget-object v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$d;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_8d

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd\'T\'HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p2, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v2, "UTC"

    invoke-static {v2}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-virtual {p2, p1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide p1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Z"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4c

    goto :goto_86

    :cond_4c
    const-string v2, "+"

    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    const-wide/16 v2, 0x1

    goto :goto_5e

    :cond_5c
    const-wide/16 v2, -0x1

    :goto_5e
    const/4 v4, 0x5

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const/4 v6, 0x7

    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_75

    const-wide/16 v6, 0x0

    goto :goto_79

    :cond_75
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    :goto_79
    const-wide/16 v8, 0x3c

    mul-long v4, v4, v8

    add-long/2addr v4, v6

    const-wide/32 v6, 0xea60

    mul-long v4, v4, v6

    mul-long v4, v4, v2

    sub-long/2addr p1, v4

    :goto_86
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :catch_8b
    move-exception p1

    goto :goto_9e

    :cond_8d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
    :try_end_9e
    .catch Ljava/text/ParseException; {:try_start_13 .. :try_end_9e} :catch_8b

    :goto_9e
    invoke-static {p1, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method

###### Class com.google.android.exoplayer2.source.dash.DashMediaSource.e (com.google.android.exoplayer2.source.dash.DashMediaSource$e)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/x$a<",
        "Lc7/z<",
        "Lk6/c;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    return-void
.end method


# virtual methods
.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 12

    check-cast p1, Lc7/z;

    new-instance p2, Lg6/k;

    iget-wide p3, p1, Lc7/z;->a:J

    iget-object p3, p1, Lc7/z;->d:Lc7/b0;

    iget-object p4, p3, Lc7/b0;->c:Landroid/net/Uri;

    iget-object p3, p3, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {p2, p3}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget p1, p1, Lc7/z;->c:I

    iget-object p3, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    iget-object p4, p3, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->m:Lc7/w;

    move-object p5, p4

    check-cast p5, Lc7/s;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p5, p6, Lc5/c1;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    if-nez p5, :cond_3d

    instance-of p5, p6, Ljava/io/FileNotFoundException;

    if-nez p5, :cond_3d

    instance-of p5, p6, Lc7/u$a;

    if-nez p5, :cond_3d

    instance-of p5, p6, Lc7/x$g;

    if-eqz p5, :cond_31

    goto :goto_3d

    :cond_31
    add-int/lit8 p7, p7, -0x1

    mul-int/lit16 p7, p7, 0x3e8

    const/16 p5, 0x1388

    invoke-static {p7, p5}, Ljava/lang/Math;->min(II)I

    move-result p5

    int-to-long v2, p5

    goto :goto_3e

    :cond_3d
    :goto_3d
    move-wide v2, v0

    :goto_3e
    cmp-long p5, v2, v0

    if-nez p5, :cond_45

    sget-object p5, Lc7/x;->f:Lc7/x$b;

    goto :goto_4b

    :cond_45
    new-instance p5, Lc7/x$b;

    const/4 p7, 0x0

    invoke-direct {p5, p7, v2, v3}, Lc7/x$b;-><init>(IJ)V

    :goto_4b
    invoke-virtual {p5}, Lc7/x$b;->a()Z

    move-result p7

    xor-int/lit8 v0, p7, 0x1

    iget-object p3, p3, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->p:Lg6/u$a;

    invoke-virtual {p3, p2, p1, p6, v0}, Lg6/u$a;->j(Lg6/k;ILjava/io/IOException;Z)V

    if-nez p7, :cond_5b

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_5b
    return-object p5
.end method

.method public final m(Lc7/x$d;JJZ)V
    .registers 7

    check-cast p1, Lc7/z;

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    invoke-virtual {p2, p1}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->x(Lc7/z;)V

    return-void
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 27

    move-wide/from16 v0, p2

    move-object/from16 v2, p1

    check-cast v2, Lc7/z;

    move-object/from16 v3, p0

    iget-object v4, v3, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$e;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    new-instance v5, Lg6/k;

    iget-wide v6, v2, Lc7/z;->a:J

    iget-object v6, v2, Lc7/z;->d:Lc7/b0;

    iget-object v7, v6, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v6, v6, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v5, v6}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v6, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->m:Lc7/w;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->p:Lg6/u$a;

    iget v7, v2, Lc7/z;->c:I

    invoke-virtual {v6, v5, v7}, Lg6/u$a;->f(Lg6/k;I)V

    iget-object v5, v2, Lc7/z;->f:Ljava/lang/Object;

    check-cast v5, Lk6/c;

    iget-object v6, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    const/4 v7, 0x0

    if-nez v6, :cond_2e

    const/4 v6, 0x0

    goto :goto_34

    :cond_2e
    iget-object v6, v6, Lk6/c;->m:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    :goto_34
    invoke-virtual {v5, v7}, Lk6/c;->b(I)Lk6/g;

    move-result-object v8

    iget-wide v8, v8, Lk6/g;->b:J

    const/4 v10, 0x0

    :goto_3b
    if-ge v10, v6, :cond_4c

    iget-object v11, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    invoke-virtual {v11, v10}, Lk6/c;->b(I)Lk6/g;

    move-result-object v11

    iget-wide v11, v11, Lk6/g;->b:J

    cmp-long v13, v11, v8

    if-gez v13, :cond_4c

    add-int/lit8 v10, v10, 0x1

    goto :goto_3b

    :cond_4c
    iget-boolean v8, v5, Lk6/c;->d:Z

    const/4 v9, 0x1

    if-eqz v8, :cond_c7

    sub-int v8, v6, v10

    iget-object v11, v5, Lk6/c;->m:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-le v8, v11, :cond_63

    const-string v0, "DashMediaSource"

    const-string v1, "Loaded out of sync manifest"

    invoke-static {v0, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_97

    :cond_63
    iget-wide v11, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->M:J

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v8, v11, v13

    if-eqz v8, :cond_c5

    iget-wide v13, v5, Lk6/c;->h:J

    const-wide/16 v15, 0x3e8

    mul-long v13, v13, v15

    cmp-long v8, v13, v11

    if-gtz v8, :cond_c5

    const-string v0, "DashMediaSource"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "Loaded stale dynamic manifest: "

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, v5, Lk6/c;->h:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->M:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_97
    iget v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->L:I

    add-int/lit8 v1, v0, 0x1

    iput v1, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->L:I

    iget-object v1, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->m:Lc7/w;

    iget v2, v2, Lc7/z;->c:I

    check-cast v1, Lc7/s;

    invoke-virtual {v1, v2}, Lc7/s;->b(I)I

    move-result v1

    if-ge v0, v1, :cond_bd

    iget v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->L:I

    sub-int/2addr v0, v9

    mul-int/lit16 v0, v0, 0x3e8

    const/16 v1, 0x1388

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-long v0, v0

    iget-object v2, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->C:Landroid/os/Handler;

    iget-object v4, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->u:Landroidx/mediarouter/media/c0;

    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_bd
    new-instance v0, Lj6/b;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    iput-object v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->B:Lj6/b;

    return-void

    :cond_c5
    iput v7, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->L:I

    :cond_c7
    iput-object v5, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-boolean v7, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->H:Z

    iget-boolean v5, v5, Lk6/c;->d:Z

    and-int/2addr v5, v7

    iput-boolean v5, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->H:Z

    sub-long v7, v0, p4

    iput-wide v7, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->I:J

    iput-wide v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->J:J

    iget-object v1, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->s:Ljava/lang/Object;

    monitor-enter v1

    :try_start_d9
    iget-object v0, v2, Lc7/z;->b:Lc7/l;

    iget-object v0, v0, Lc7/l;->a:Landroid/net/Uri;

    iget-object v5, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->E:Landroid/net/Uri;

    if-ne v0, v5, :cond_f2

    iget-object v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-object v0, v0, Lk6/c;->k:Landroid/net/Uri;

    if-eqz v0, :cond_e8

    goto :goto_ec

    :cond_e8
    iget-object v0, v2, Lc7/z;->d:Lc7/b0;

    iget-object v0, v0, Lc7/b0;->c:Landroid/net/Uri;

    :goto_ec
    iput-object v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->E:Landroid/net/Uri;

    goto :goto_f2

    :catchall_ef
    move-exception v0

    goto/16 :goto_205

    :cond_f2
    :goto_f2
    monitor-exit v1
    :try_end_f3
    .catchall {:try_start_d9 .. :try_end_f3} :catchall_ef

    if-nez v6, :cond_1fc

    iget-object v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->G:Lk6/c;

    iget-boolean v1, v0, Lk6/c;->d:Z

    if-eqz v1, :cond_1f8

    iget-object v0, v0, Lk6/c;->i:Lg4/k;

    if-eqz v0, :cond_1f4

    iget-object v1, v0, Lg4/k;->b:Ljava/lang/Comparable;

    check-cast v1, Ljava/lang/String;

    const-string v2, "urn:mpeg:dash:utc:direct:2014"

    invoke-static {v1, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d7

    const-string v2, "urn:mpeg:dash:utc:direct:2012"

    invoke-static {v1, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_115

    goto/16 :goto_1d7

    :cond_115
    const-string v2, "urn:mpeg:dash:utc:http-iso:2014"

    invoke-static {v1, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v5, 0x5

    if-nez v2, :cond_19b

    const-string v2, "urn:mpeg:dash:utc:http-iso:2012"

    invoke-static {v1, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_127

    goto :goto_19b

    :cond_127
    const-string v2, "urn:mpeg:dash:utc:http-xsdate:2014"

    invoke-static {v1, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15f

    const-string v2, "urn:mpeg:dash:utc:http-xsdate:2012"

    invoke-static {v1, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_138

    goto :goto_15f

    :cond_138
    const-string v0, "urn:mpeg:dash:utc:ntp:2014"

    invoke-static {v1, v0}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15b

    const-string v0, "urn:mpeg:dash:utc:ntp:2012"

    invoke-static {v1, v0}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_149

    goto :goto_15b

    :cond_149
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unsupported UTC timing scheme"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    const-string v1, "DashMediaSource"

    const-string v2, "Failed to resolve time offset."

    invoke-static {v1, v2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v4, v9}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    return-void

    :cond_15b
    :goto_15b
    invoke-virtual {v4}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->w()V

    return-void

    :cond_15f
    :goto_15f
    new-instance v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$h;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lc7/z;

    iget-object v6, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y:Lc7/i;

    iget-object v0, v0, Lg4/k;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v2, v6, v0, v5, v1}, Lc7/z;-><init>(Lc7/i;Landroid/net/Uri;ILc7/z$a;)V

    new-instance v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$g;

    invoke-direct {v0, v4}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$g;-><init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V

    iget-object v1, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    invoke-virtual {v1, v2, v0, v9}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    iget-object v10, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->p:Lg6/u$a;

    new-instance v11, Lg6/k;

    iget-object v0, v2, Lc7/z;->b:Lc7/l;

    invoke-direct {v11, v0}, Lg6/k;-><init>(Lc7/l;)V

    iget v12, v2, Lc7/z;->c:I

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v13, -0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-virtual/range {v10 .. v20}, Lg6/u$a;->l(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void

    :cond_19b
    :goto_19b
    new-instance v1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$d;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lc7/z;

    iget-object v6, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y:Lc7/i;

    iget-object v0, v0, Lg4/k;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v2, v6, v0, v5, v1}, Lc7/z;-><init>(Lc7/i;Landroid/net/Uri;ILc7/z$a;)V

    new-instance v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$g;

    invoke-direct {v0, v4}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$g;-><init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V

    iget-object v1, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    invoke-virtual {v1, v2, v0, v9}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    iget-object v10, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->p:Lg6/u$a;

    new-instance v11, Lg6/k;

    iget-object v0, v2, Lc7/z;->b:Lc7/l;

    invoke-direct {v11, v0}, Lg6/k;-><init>(Lc7/l;)V

    iget v12, v2, Lc7/z;->c:I

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v13, -0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-virtual/range {v10 .. v20}, Lg6/u$a;->l(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void

    :cond_1d7
    :goto_1d7
    :try_start_1d7
    iget-object v0, v0, Lg4/k;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ld7/j0;->H(Ljava/lang/String;)J

    move-result-wide v0

    iget-wide v5, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->J:J

    sub-long/2addr v0, v5

    iput-wide v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->K:J

    invoke-virtual {v4, v9}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V
    :try_end_1e7
    .catch Lc5/c1; {:try_start_1d7 .. :try_end_1e7} :catch_1e8

    goto :goto_1f3

    :catch_1e8
    move-exception v0

    const-string v1, "DashMediaSource"

    const-string v2, "Failed to resolve time offset."

    invoke-static {v1, v2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v4, v9}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    :goto_1f3
    return-void

    :cond_1f4
    invoke-virtual {v4}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->w()V

    return-void

    :cond_1f8
    invoke-virtual {v4, v9}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    return-void

    :cond_1fc
    iget v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->N:I

    add-int/2addr v0, v10

    iput v0, v4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->N:I

    invoke-virtual {v4, v9}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    return-void

    :goto_205
    :try_start_205
    monitor-exit v1
    :try_end_206
    .catchall {:try_start_205 .. :try_end_206} :catchall_ef

    throw v0
.end method

###### Class com.google.android.exoplayer2.source.dash.DashMediaSource.f (com.google.android.exoplayer2.source.dash.DashMediaSource$f)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource$f;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/y;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$f;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$f;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z:Lc7/x;

    invoke-virtual {v1}, Lc7/x;->a()V

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->B:Lj6/b;

    if-nez v0, :cond_c

    return-void

    :cond_c
    throw v0
.end method

###### Class com.google.android.exoplayer2.source.dash.DashMediaSource.g (com.google.android.exoplayer2.source.dash.DashMediaSource$g)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource$g;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "g"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/x$a<",
        "Lc7/z<",
        "Ljava/lang/Long;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/dash/DashMediaSource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$g;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    return-void
.end method


# virtual methods
.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 10

    check-cast p1, Lc7/z;

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$g;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    iget-object p3, p2, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->p:Lg6/u$a;

    new-instance p4, Lg6/k;

    iget-wide v0, p1, Lc7/z;->a:J

    iget-object p5, p1, Lc7/z;->d:Lc7/b0;

    iget-object p7, p5, Lc7/b0;->c:Landroid/net/Uri;

    iget-object p5, p5, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {p4, p5}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget p1, p1, Lc7/z;->c:I

    const/4 p5, 0x1

    invoke-virtual {p3, p4, p1, p6, p5}, Lg6/u$a;->j(Lg6/k;ILjava/io/IOException;Z)V

    iget-object p1, p2, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->m:Lc7/w;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "DashMediaSource"

    const-string p3, "Failed to resolve time offset."

    invoke-static {p1, p3, p6}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p2, p5}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    sget-object p1, Lc7/x;->e:Lc7/x$b;

    return-object p1
.end method

.method public final m(Lc7/x$d;JJZ)V
    .registers 7

    check-cast p1, Lc7/z;

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$g;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    invoke-virtual {p2, p1}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->x(Lc7/z;)V

    return-void
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 8

    check-cast p1, Lc7/z;

    iget-object p4, p0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource$g;->a:Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    new-instance p5, Lg6/k;

    iget-wide v0, p1, Lc7/z;->a:J

    iget-object v0, p1, Lc7/z;->d:Lc7/b0;

    iget-object v1, v0, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v0, v0, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {p5, v0}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v0, p4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->m:Lc7/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->p:Lg6/u$a;

    iget v1, p1, Lc7/z;->c:I

    invoke-virtual {v0, p5, v1}, Lg6/u$a;->f(Lg6/k;I)V

    iget-object p1, p1, Lc7/z;->f:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    sub-long/2addr v0, p2

    iput-wide v0, p4, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->K:J

    const/4 p1, 0x1

    invoke-virtual {p4, p1}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    return-void
.end method

###### Class com.google.android.exoplayer2.source.dash.DashMediaSource.h (com.google.android.exoplayer2.source.dash.DashMediaSource$h)
.class public final Lcom/google/android/exoplayer2/source/dash/DashMediaSource$h;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/z$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "h"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/z$a<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# virtual methods
.method public final a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ld7/j0;->H(Ljava/lang/String;)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
