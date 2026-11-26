###### Class tg.a (tg.a)
.class public final Ltg/a;
.super Ltg/h;

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field public h:Lrg/a;


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b()V
    .registers 4

    iget-object v0, p0, Ltg/a;->h:Lrg/a;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x0

    iput-object v1, v0, Lrg/a;->j:Landroid/view/Surface;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lrg/a;->y(Z)V

    iget-object v0, p0, Ltg/a;->h:Lrg/a;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lrg/a;->z()V

    :cond_13
    iget-object v0, p0, Ltg/h;->c:Landroid/view/SurfaceView;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    :cond_20
    iput-object v1, p0, Ltg/a;->h:Lrg/a;

    return-void
.end method

.method public final c()Ljava/lang/Integer;
    .registers 3

    iget-object v0, p0, Ltg/a;->h:Lrg/a;

    if-eqz v0, :cond_15

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    if-eqz v0, :cond_f

    array-length v0, v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_15
    const/4 v0, 0x0

    return-object v0
.end method

.method public final d()V
    .registers 1

    invoke-virtual {p0}, Ltg/a;->b()V

    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Ltg/a;->h:Lrg/a;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lrg/a;->B(Z)V

    :cond_8
    return-void
.end method

.method public final f()V
    .registers 3

    iget-object v0, p0, Ltg/a;->h:Lrg/a;

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lrg/a;->B(Z)V

    :cond_8
    return-void
.end method

.method public final g()Lcc/o;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcc/o<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Ltg/a;->h:Lrg/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    iget-object v2, v0, Lrg/a;->c:Lc4/l;

    iget-object v3, v2, Lc4/l;->e:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    if-eqz v0, :cond_29

    iget-object v0, v2, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    aget-object v0, v0, v4

    aget-object v0, v0, v3

    if-nez v0, :cond_17

    goto :goto_29

    :cond_17
    new-instance v2, Lcc/o;

    iget v3, v0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, v0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v2, v3, v0, v1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :cond_29
    :goto_29
    return-object v1
.end method

.method public final i(Ljava/lang/String;Lng/e;)V
    .registers 10

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz v0, :cond_b

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_b
    new-instance v0, Lrg/a;

    const/4 v5, 0x0

    const/16 v6, 0xf4

    iget-object v1, p0, Ltg/h;->a:Landroid/content/Context;

    const/4 v3, 0x0

    move-object v2, p1

    move-object v4, p2

    invoke-static/range {v1 .. v6}, Lrg/b;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Log/i0;I)Lrg/a$b;

    move-result-object p1

    new-instance p2, Ldh/g;

    const/16 v1, 0xf

    invoke-direct {p2, p0, v1}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, p1, p2}, Lrg/a;-><init>(Lrg/a$b;Lpc/a;)V

    iget-boolean p1, p0, Ltg/h;->e:Z

    if-eqz p1, :cond_2b

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lrg/a;->A(F)V

    :cond_2b
    invoke-virtual {v0}, Lrg/a;->x()V

    iget-object p1, p0, Ltg/h;->c:Landroid/view/SurfaceView;

    if-eqz p1, :cond_45

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    if-eqz p1, :cond_45

    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    iput-object p1, v0, Lrg/a;->j:Landroid/view/Surface;

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lrg/a;->y(Z)V

    :cond_45
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lrg/a;->B(Z)V

    iput-object v0, p0, Ltg/a;->h:Lrg/a;

    return-void
.end method

.method public final j()V
    .registers 1

    invoke-virtual {p0}, Ltg/a;->b()V

    return-void
.end method

.method public final l()V
    .registers 6

    iget-object v0, p0, Ltg/a;->h:Lrg/a;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget v1, v0, Lrg/a;->d:F

    const/4 v2, 0x0

    const v3, 0x3c23d70a    # 0.01f

    cmpl-float v4, v1, v3

    if-lez v4, :cond_13

    invoke-virtual {v0, v2}, Lrg/a;->A(F)V

    return-void

    :cond_13
    cmpl-float v1, v1, v3

    if-lez v1, :cond_18

    goto :goto_1a

    :cond_18
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_1a
    invoke-virtual {v0, v2}, Lrg/a;->A(F)V

    return-void
.end method

.method public final m(F)V
    .registers 3

    iget-object v0, p0, Ltg/a;->h:Lrg/a;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lrg/a;->A(F)V

    :cond_7
    return-void
.end method

.method public final surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    return-void
.end method

.method public final surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 3

    iget-object v0, p0, Ltg/a;->h:Lrg/a;

    if-eqz v0, :cond_e

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    iput-object p1, v0, Lrg/a;->j:Landroid/view/Surface;

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lrg/a;->y(Z)V

    :cond_e
    return-void
.end method

.method public final surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 3

    iget-object p1, p0, Ltg/a;->h:Lrg/a;

    if-eqz p1, :cond_b

    const/4 v0, 0x0

    iput-object v0, p1, Lrg/a;->j:Landroid/view/Surface;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lrg/a;->y(Z)V

    :cond_b
    return-void
.end method
