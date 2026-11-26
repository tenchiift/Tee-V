###### Class g6.x (g6.x)
.class public final Lg6/x;
.super Lg6/a;


# instance fields
.field public final g:Lc5/t0;

.field public final h:Lc5/t0$f;

.field public final i:Lc7/i$a;

.field public final j:Lc5/b0;

.field public final k:Lcom/google/android/exoplayer2/drm/e;

.field public final l:Lc7/w;

.field public final m:I

.field public n:Z

.field public o:J

.field public p:Z

.field public q:Z

.field public r:Lc7/c0;


# direct methods
.method public constructor <init>(Lc5/t0;Lc7/i$a;Lc5/b0;Lcom/google/android/exoplayer2/drm/e;Lc7/s;I)V
    .registers 8

    invoke-direct {p0}, Lg6/a;-><init>()V

    iget-object v0, p1, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, p0, Lg6/x;->h:Lc5/t0$f;

    iput-object p1, p0, Lg6/x;->g:Lc5/t0;

    iput-object p2, p0, Lg6/x;->i:Lc7/i$a;

    iput-object p3, p0, Lg6/x;->j:Lc5/b0;

    iput-object p4, p0, Lg6/x;->k:Lcom/google/android/exoplayer2/drm/e;

    iput-object p5, p0, Lg6/x;->l:Lc7/w;

    iput p6, p0, Lg6/x;->m:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg6/x;->n:Z

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lg6/x;->o:J

    return-void
.end method


# virtual methods
.method public final c()Lc5/t0;
    .registers 2

    iget-object v0, p0, Lg6/x;->g:Lc5/t0;

    return-object v0
.end method

.method public final k()V
    .registers 1

    return-void
.end method

.method public final l(Lg6/o;)V
    .registers 9

    check-cast p1, Lg6/w;

    iget-boolean v0, p1, Lg6/w;->u:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    iget-object v0, p1, Lg6/w;->r:[Lg6/z;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_22

    aget-object v4, v0, v3

    invoke-virtual {v4}, Lg6/z;->i()V

    iget-object v5, v4, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    if-eqz v5, :cond_1f

    iget-object v6, v4, Lg6/z;->e:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-interface {v5, v6}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    iput-object v1, v4, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    iput-object v1, v4, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_22
    iget-object v0, p1, Lg6/w;->j:Lc7/x;

    invoke-virtual {v0, p1}, Lc7/x;->e(Lc7/x$e;)V

    iget-object v0, p1, Lg6/w;->o:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iput-object v1, p1, Lg6/w;->p:Lg6/o$a;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lg6/w;->K:Z

    return-void
.end method

.method public final n(Lg6/q$a;Lc7/m;J)Lg6/o;
    .registers 16

    iget-object p3, p0, Lg6/x;->i:Lc7/i$a;

    invoke-interface {p3}, Lc7/i$a;->a()Lc7/i;

    move-result-object v2

    iget-object p3, p0, Lg6/x;->r:Lc7/c0;

    if-eqz p3, :cond_d

    invoke-interface {v2, p3}, Lc7/i;->h(Lc7/c0;)V

    :cond_d
    new-instance v0, Lg6/w;

    iget-object p3, p0, Lg6/x;->h:Lc5/t0$f;

    iget-object v1, p3, Lc5/t0$f;->a:Landroid/net/Uri;

    iget-object p3, p0, Lg6/x;->j:Lc5/b0;

    iget-object p3, p3, Lc5/b0;->a:Ljava/lang/Object;

    check-cast p3, Ll5/l;

    new-instance v3, Lg6/c;

    invoke-direct {v3, p3}, Lg6/c;-><init>(Ll5/l;)V

    new-instance v5, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object p3, p0, Lg6/a;->d:Lcom/google/android/exoplayer2/drm/d$a;

    iget-object p3, p3, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 p4, 0x0

    invoke-direct {v5, p3, p4, p1}, Lcom/google/android/exoplayer2/drm/d$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;)V

    invoke-virtual {p0, p1}, Lg6/a;->o(Lg6/q$a;)Lg6/u$a;

    move-result-object v7

    iget v10, p0, Lg6/x;->m:I

    iget-object v4, p0, Lg6/x;->k:Lcom/google/android/exoplayer2/drm/e;

    iget-object v6, p0, Lg6/x;->l:Lc7/w;

    move-object v8, p0

    move-object v9, p2

    invoke-direct/range {v0 .. v10}, Lg6/w;-><init>(Landroid/net/Uri;Lc7/i;Lg6/c;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;Lg6/x;Lc7/m;I)V

    return-object v0
.end method

.method public final s(Lc7/c0;)V
    .registers 2

    iput-object p1, p0, Lg6/x;->r:Lc7/c0;

    iget-object p1, p0, Lg6/x;->k:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {p1}, Lcom/google/android/exoplayer2/drm/e;->j()V

    invoke-virtual {p0}, Lg6/x;->v()V

    return-void
.end method

.method public final u()V
    .registers 2

    iget-object v0, p0, Lg6/x;->k:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/e;->release()V

    return-void
.end method

.method public final v()V
    .registers 7

    new-instance v0, Lg6/d0;

    iget-wide v1, p0, Lg6/x;->o:J

    iget-boolean v3, p0, Lg6/x;->p:Z

    iget-boolean v4, p0, Lg6/x;->q:Z

    iget-object v5, p0, Lg6/x;->g:Lc5/t0;

    invoke-direct/range {v0 .. v5}, Lg6/d0;-><init>(JZZLc5/t0;)V

    iget-boolean v1, p0, Lg6/x;->n:Z

    if-eqz v1, :cond_17

    new-instance v1, Lg6/x$a;

    invoke-direct {v1, v0}, Lg6/i;-><init>(Lc5/q1;)V

    move-object v0, v1

    :cond_17
    invoke-virtual {p0, v0}, Lg6/a;->t(Lc5/q1;)V

    return-void
.end method

.method public final w(JZZ)V
    .registers 8

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, p1, v0

    if-nez v2, :cond_b

    iget-wide p1, p0, Lg6/x;->o:J

    :cond_b
    iget-boolean v0, p0, Lg6/x;->n:Z

    if-nez v0, :cond_1e

    iget-wide v0, p0, Lg6/x;->o:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_1e

    iget-boolean v0, p0, Lg6/x;->p:Z

    if-ne v0, p3, :cond_1e

    iget-boolean v0, p0, Lg6/x;->q:Z

    if-ne v0, p4, :cond_1e

    return-void

    :cond_1e
    iput-wide p1, p0, Lg6/x;->o:J

    iput-boolean p3, p0, Lg6/x;->p:Z

    iput-boolean p4, p0, Lg6/x;->q:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lg6/x;->n:Z

    invoke-virtual {p0}, Lg6/x;->v()V

    return-void
.end method

###### Class g6.x.a (g6.x$a)
.class public final Lg6/x$a;
.super Lg6/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final f(ILc5/q1$b;Z)Lc5/q1$b;
    .registers 4

    invoke-super {p0, p1, p2, p3}, Lg6/i;->f(ILc5/q1$b;Z)Lc5/q1$b;

    const/4 p1, 0x1

    iput-boolean p1, p2, Lc5/q1$b;->f:Z

    return-object p2
.end method

.method public final m(ILc5/q1$c;J)Lc5/q1$c;
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Lg6/i;->m(ILc5/q1$c;J)Lc5/q1$c;

    const/4 p1, 0x1

    iput-boolean p1, p2, Lc5/q1$c;->l:Z

    return-object p2
.end method

###### Class g6.x.b (g6.x$b)
.class public final Lg6/x$b;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/v;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation
