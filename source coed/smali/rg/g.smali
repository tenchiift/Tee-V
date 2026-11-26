###### Class rg.g (rg.g)
.class public final Lrg/g;
.super Log/i0;

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field public r:Lrg/a;

.field public s:Lrg/a$b;

.field public t:Lcom/google/android/exoplayer/text/SubtitleLayout;


# virtual methods
.method public final A(J)V
    .registers 6

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_21

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->b:Lc4/m;

    iput-wide p1, v0, Lc4/m;->t:J

    iget-object v1, v0, Lc4/m;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v0, v0, Lc4/m;->a:Landroid/os/Handler;

    sget v1, Lb5/r;->a:I

    const/16 v1, 0x20

    ushr-long v1, p1, v1

    long-to-int v2, v1

    long-to-int p2, p1

    const/4 p1, 0x6

    invoke-virtual {v0, p1, v2, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_21
    return-void
.end method

.method public final B(Ljava/lang/String;)V
    .registers 9

    iget-object v0, p0, Log/i0;->a:Lnh/u;

    iget-object v1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v0, Lnh/u;->b:Lng/e;

    const/16 v6, 0x74

    const/4 v3, 0x0

    move-object v5, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lrg/b;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Log/i0;I)Lrg/a$b;

    move-result-object p1

    iput-object p1, v5, Lrg/g;->s:Lrg/a$b;

    iget-object p1, v5, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Lrg/a;->x()V

    :cond_18
    iget-object p1, v5, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_20

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lrg/a;->B(Z)V

    :cond_20
    return-void
.end method

.method public final E(II)V
    .registers 5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1b

    const/4 v0, 0x2

    if-eq p1, v0, :cond_12

    const/4 v1, 0x3

    if-eq p1, v1, :cond_a

    goto :goto_22

    :cond_a
    iget-object p1, p0, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_22

    invoke-virtual {p1, v0, p2}, Lrg/a;->C(II)V

    return-void

    :cond_12
    iget-object p1, p0, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_22

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Lrg/a;->C(II)V

    return-void

    :cond_1b
    iget-object p1, p0, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_22

    invoke-virtual {p1, v0, p2}, Lrg/a;->C(II)V

    :cond_22
    :goto_22
    return-void
.end method

.method public final H()V
    .registers 3

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_e

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->b:Lc4/m;

    iget-object v0, v0, Lc4/m;->a:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_e
    return-void
.end method

.method public final I()Lqg/a;
    .registers 12

    iget v0, p0, Log/i0;->g:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Log/i0;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    iget-object v0, v0, Lrg/a;->m:Le4/o;

    if-eqz v0, :cond_22

    iget v0, v0, Le4/o;->c:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v4, v0

    goto :goto_23

    :cond_22
    move-object v4, v1

    :goto_23
    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_34

    iget-object v0, v0, Lrg/a;->m:Le4/o;

    if-eqz v0, :cond_34

    iget v0, v0, Le4/o;->f:F

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    move-object v5, v0

    goto :goto_35

    :cond_34
    move-object v5, v1

    :goto_35
    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_45

    iget-object v0, v0, Lrg/a;->n:Le4/o;

    if-eqz v0, :cond_45

    iget v0, v0, Le4/o;->g:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v6, v0

    goto :goto_46

    :cond_45
    move-object v6, v1

    :goto_46
    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    const/4 v2, 0x0

    if-eqz v0, :cond_5c

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    aget-object v0, v0, v2

    if-eqz v0, :cond_55

    array-length v0, v0

    goto :goto_56

    :cond_55
    const/4 v0, 0x0

    :goto_56
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v8, v0

    goto :goto_5d

    :cond_5c
    move-object v8, v1

    :goto_5d
    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_73

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    const/4 v7, 0x1

    aget-object v0, v0, v7

    if-eqz v0, :cond_6c

    array-length v0, v0

    goto :goto_6d

    :cond_6c
    const/4 v0, 0x0

    :goto_6d
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v7, v0

    goto :goto_74

    :cond_73
    move-object v7, v1

    :goto_74
    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_86

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-eqz v0, :cond_82

    array-length v2, v0

    :cond_82
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_86
    move-object v9, v1

    new-instance v2, Lqg/a;

    const/16 v10, 0x380

    invoke-direct/range {v2 .. v10}, Lqg/a;-><init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;I)V

    return-object v2
.end method

.method public final J()V
    .registers 4

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget v1, v0, Lrg/a;->d:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_12

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lrg/a;->A(F)V

    return-void

    :cond_12
    invoke-virtual {v0, v2}, Lrg/a;->A(F)V

    return-void
.end method

.method public final K(Lnh/u;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final b()V
    .registers 13

    iget-object v0, p0, Lrg/g;->t:Lcom/google/android/exoplayer/text/SubtitleLayout;

    if-nez v0, :cond_c9

    new-instance v0, Lcom/google/android/exoplayer/text/SubtitleLayout;

    iget-object v1, p0, Log/i0;->a:Lnh/u;

    iget-object v2, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v1, Lnh/u;->z:Lcc/n;

    invoke-direct {v0, v2}, Lcom/google/android/exoplayer/text/SubtitleLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnh/u$b;

    iget-object v2, v2, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x11

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sget-object v5, Lcc/r;->a:Lcc/r;

    invoke-virtual {v2, v0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnh/u$b;

    iput-object v0, v2, Lnh/u$b;->h:Lcom/google/android/exoplayer/text/SubtitleLayout;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/google/android/exoplayer/text/SubtitleLayout;->setApplyEmbeddedStyles(Z)V

    sget-object v3, Lkg/f3;->b0:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->d()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    const/high16 v4, 0x41900000    # 18.0f

    mul-float v3, v3, v4

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    if-nez v4, :cond_4d

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v4

    goto :goto_51

    :cond_4d
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    :goto_51
    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v5, v3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    iget v4, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->c:I

    if-ne v4, v5, :cond_65

    iget v4, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->d:F

    cmpl-float v4, v4, v3

    if-nez v4, :cond_65

    goto :goto_6c

    :cond_65
    iput v5, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->c:I

    iput v3, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->d:F

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :goto_6c
    new-instance v6, Lu4/a;

    sget-object v3, Lkg/x2;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v3, Lkg/d3;->e:Lcc/n;

    sget-object v3, Lkg/f3;->Y:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkg/d3$a;->a(Ljava/lang/String;)Lkg/d3$a$a;

    move-result-object v3

    if-eqz v3, :cond_81

    iget v3, v3, Lkg/d3$a$a;->d:I

    goto :goto_84

    :cond_81
    const v3, 0xffffff

    :goto_84
    const/16 v4, 0x64

    invoke-static {v3, v4}, Lkg/x2;->c(II)I

    move-result v7

    sget-object v3, Lkg/f3;->Z:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lkg/d3$a;->a(Ljava/lang/String;)Lkg/d3$a$a;

    move-result-object v8

    if-eqz v8, :cond_99

    iget v8, v8, Lkg/d3$a$a;->d:I

    goto :goto_9a

    :cond_99
    const/4 v8, 0x0

    :goto_9a
    sget-object v9, Lkg/f3;->a0:Lcg/z;

    invoke-virtual {v9}, Lcg/z;->d()I

    move-result v10

    invoke-static {v8, v10}, Lkg/x2;->c(II)I

    move-result v8

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkg/d3$a;->a(Ljava/lang/String;)Lkg/d3$a$a;

    move-result-object v3

    if-eqz v3, :cond_b0

    iget v2, v3, Lkg/d3$a$a;->d:I

    :cond_b0
    invoke-virtual {v9}, Lcg/z;->d()I

    move-result v3

    add-int/2addr v3, v4

    div-int/2addr v3, v5

    invoke-static {v2, v3}, Lkg/x2;->c(II)I

    move-result v10

    const/high16 v2, 0x7f090000

    invoke-static {v2, v1}, Lk0/h;->b(ILandroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v11

    const/4 v9, 0x1

    invoke-direct/range {v6 .. v11}, Lu4/a;-><init>(IIIILandroid/graphics/Typeface;)V

    invoke-virtual {v0, v6}, Lcom/google/android/exoplayer/text/SubtitleLayout;->setStyle(Lu4/a;)V

    iput-object v0, p0, Lrg/g;->t:Lcom/google/android/exoplayer/text/SubtitleLayout;

    :cond_c9
    iget-object v0, p0, Lrg/g;->t:Lcom/google/android/exoplayer/text/SubtitleLayout;

    if-eqz v0, :cond_d2

    sget-object v1, Ldc/u;->a:Ldc/u;

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer/text/SubtitleLayout;->setCues(Ljava/util/List;)V

    :cond_d2
    new-instance v0, Lrg/a;

    new-instance v1, Lrg/g$a;

    invoke-direct {v1, p0}, Lrg/g$a;-><init>(Lrg/g;)V

    new-instance v2, Lah/c5;

    const/16 v3, 0xb

    invoke-direct {v2, p0, v3}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v1, v2}, Lrg/a;-><init>(Lrg/a$b;Lpc/a;)V

    iput-object v0, p0, Lrg/g;->r:Lrg/a;

    new-instance v1, Lrg/g$b;

    invoke-direct {v1, p0}, Lrg/g$b;-><init>(Lrg/g;)V

    iget-object v0, v0, Lrg/a;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_fa

    new-instance v1, Lrg/g$c;

    invoke-direct {v1, p0}, Lrg/g$c;-><init>(Lrg/g;)V

    iput-object v1, v0, Lrg/a;->o:Lrg/g$c;

    :cond_fa
    iget-object v0, p0, Log/i0;->d:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    return-void
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    iput-object v1, v0, Lrg/a;->j:Landroid/view/Surface;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lrg/a;->y(Z)V

    :cond_b
    iget-object v0, p0, Log/i0;->d:Landroid/view/SurfaceHolder;

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_1e

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->b:Lc4/m;

    iget-object v0, v0, Lc4/m;->a:Landroid/os/Handler;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1e
    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lrg/a;->z()V

    :cond_25
    iput-object v1, p0, Lrg/g;->r:Lrg/a;

    iput-object v1, p0, Lrg/g;->s:Lrg/a$b;

    return-void
.end method

.method public final e()I
    .registers 12

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_3d

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v2, v0, Lc4/l;->b:Lc4/m;

    iget-wide v3, v2, Lc4/m;->x:J

    const-wide/16 v5, 0x3e8

    const-wide/16 v7, -0x1

    cmp-long v9, v3, v7

    if-nez v9, :cond_15

    move-wide v2, v7

    goto :goto_18

    :cond_15
    iget-wide v2, v2, Lc4/m;->x:J

    div-long/2addr v2, v5

    :goto_18
    iget-object v0, v0, Lc4/l;->b:Lc4/m;

    iget-wide v9, v0, Lc4/m;->v:J

    cmp-long v4, v9, v7

    if-nez v4, :cond_22

    move-wide v9, v7

    goto :goto_25

    :cond_22
    iget-wide v9, v0, Lc4/m;->v:J

    div-long/2addr v9, v5

    :goto_25
    cmp-long v0, v2, v7

    if-eqz v0, :cond_3d

    cmp-long v0, v9, v7

    if-nez v0, :cond_2e

    goto :goto_3d

    :cond_2e
    const-wide/16 v0, 0x0

    const-wide/16 v4, 0x64

    cmp-long v6, v9, v0

    if-nez v6, :cond_37

    goto :goto_3b

    :cond_37
    mul-long v2, v2, v4

    div-long v4, v2, v9

    :goto_3b
    long-to-int v0, v4

    return v0

    :cond_3d
    :goto_3d
    return v1
.end method

.method public final f()J
    .registers 5

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_19

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->b:Lc4/m;

    iget-object v1, v0, Lc4/m;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    if-lez v1, :cond_13

    iget-wide v0, v0, Lc4/m;->t:J

    return-wide v0

    :cond_13
    iget-wide v0, v0, Lc4/m;->w:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0

    :cond_19
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final g()D
    .registers 3

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_c

    iget-object v0, v0, Lrg/a;->m:Le4/o;

    if-eqz v0, :cond_c

    iget v0, v0, Le4/o;->f:F

    float-to-double v0, v0

    return-wide v0

    :cond_c
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final l(I)Ljava/util/List;
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lqg/d;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v6, 0x1

    if-eq v1, v6, :cond_22

    if-eq v1, v4, :cond_19

    if-eq v1, v3, :cond_10

    :cond_e
    const/4 v7, 0x0

    goto :goto_2a

    :cond_10
    iget-object v7, v0, Lrg/g;->r:Lrg/a;

    if-eqz v7, :cond_e

    invoke-virtual {v7, v4}, Lrg/a;->t(I)Ljava/util/List;

    move-result-object v7

    goto :goto_2a

    :cond_19
    iget-object v7, v0, Lrg/g;->r:Lrg/a;

    if-eqz v7, :cond_e

    invoke-virtual {v7, v2}, Lrg/a;->t(I)Ljava/util/List;

    move-result-object v7

    goto :goto_2a

    :cond_22
    iget-object v7, v0, Lrg/g;->r:Lrg/a;

    if-eqz v7, :cond_e

    invoke-virtual {v7, v6}, Lrg/a;->t(I)Ljava/util/List;

    move-result-object v7

    :goto_2a
    if-eqz v7, :cond_1e4

    move-object v8, v7

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_36

    goto :goto_37

    :cond_36
    const/4 v7, 0x0

    :goto_37
    if-eqz v7, :cond_1e4

    check-cast v7, Ljava/lang/Iterable;

    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v7}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v9, 0x0

    :goto_49
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/4 v11, -0x1

    if-eqz v10, :cond_1b8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v12, v9, 0x1

    if-ltz v9, :cond_1b2

    check-cast v10, Lcom/google/android/exoplayer/MediaFormat;

    iget-boolean v13, v10, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    iget v14, v10, Lcom/google/android/exoplayer/MediaFormat;->r:I

    iget v15, v10, Lcom/google/android/exoplayer/MediaFormat;->q:I

    const/16 v16, 0x0

    iget v2, v10, Lcom/google/android/exoplayer/MediaFormat;->i:I

    const/16 v17, 0x0

    iget v5, v10, Lcom/google/android/exoplayer/MediaFormat;->h:I

    iget-object v3, v10, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    if-eqz v13, :cond_7b

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v11, 0x7f13004d

    invoke-virtual {v3, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_16a

    :cond_7b
    invoke-static {v3}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v4, "video"

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c3

    if-eq v5, v11, :cond_a1

    if-ne v2, v11, :cond_8c

    goto :goto_a1

    :cond_8c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_a3

    :cond_a1
    :goto_a1
    move-object/from16 v3, v17

    :goto_a3
    invoke-static {v10}, Lrg/b;->a(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v10}, Lrg/b;->c(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v3, v4, v11}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v18

    const/16 v22, 0x0

    const/16 v23, 0x3f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v18 .. v23}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_16a

    :cond_c3
    invoke-static {v3}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "audio"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_148

    invoke-static {v10}, Lrg/b;->b(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;

    move-result-object v3

    if-ne v15, v11, :cond_d8

    move-object/from16 v4, v17

    goto :goto_fb

    :cond_d8
    if-ne v15, v6, :cond_dd

    const-string v4, "mono"

    goto :goto_fb

    :cond_dd
    const/4 v4, 0x2

    if-ne v15, v4, :cond_e3

    const-string v4, "stereo"

    goto :goto_fb

    :cond_e3
    const/4 v4, 0x6

    if-gt v4, v15, :cond_ee

    const/16 v4, 0x8

    if-ge v15, v4, :cond_f0

    const-string v13, "5.1"

    move-object v4, v13

    goto :goto_fb

    :cond_ee
    const/16 v4, 0x8

    :cond_f0
    if-ne v15, v4, :cond_f5

    const-string v4, "7.1"

    goto :goto_fb

    :cond_f5
    const-string v4, "ch"

    invoke-static {v15, v4}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_fb
    if-ne v14, v11, :cond_100

    move-object/from16 v0, v17

    goto :goto_119

    :cond_100
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-float v13, v14

    const/high16 v18, 0x447a0000    # 1000.0f

    div-float v13, v13, v18

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    new-array v0, v6, [Ljava/lang/Object;

    aput-object v13, v0, v16

    invoke-static {v0, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v13, "%.1fKHz"

    invoke-static {v11, v13, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_119
    filled-new-array {v4, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v18

    const/16 v22, 0x0

    const/16 v23, 0x3f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v18 .. v23}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10}, Lrg/b;->a(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v10}, Lrg/b;->c(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v3, v0, v4, v11}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v18

    invoke-static/range {v18 .. v23}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_16a

    :cond_148
    invoke-static {v10}, Lrg/b;->b(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10}, Lrg/b;->a(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v10}, Lrg/b;->c(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v18

    const/16 v22, 0x0

    const/16 v23, 0x3f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v18 .. v23}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    :goto_16a
    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_172

    const-string v0, "unknown"

    :cond_172
    new-instance v3, Lqg/d;

    invoke-static {v10}, Lrg/b;->b(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;

    move-result-object v4

    const/16 v10, 0x8

    invoke-direct {v3, v9, v0, v10, v4}, Lqg/d;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    if-eq v1, v6, :cond_198

    const/4 v4, 0x2

    if-eq v1, v4, :cond_183

    goto :goto_1a8

    :cond_183
    new-instance v0, Lcc/o;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-direct {v0, v5, v2, v9}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, v3, Lqg/d;->e:Lcc/o;

    goto :goto_1a8

    :cond_198
    const/4 v4, 0x2

    new-instance v0, Lcc/j;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v0, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, v3, Lqg/d;->f:Lcc/j;

    :goto_1a8
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move v9, v12

    const/4 v2, 0x0

    const/4 v3, 0x3

    goto/16 :goto_49

    :cond_1b2
    const/16 v17, 0x0

    invoke-static {}, Ldc/l;->N()V

    throw v17

    :cond_1b8
    const/16 v17, 0x0

    invoke-static {v8}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1e3

    new-instance v1, Lqg/d;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130069

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xc

    move-object/from16 v4, v17

    invoke-direct {v1, v11, v2, v3, v4}, Lqg/d;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    :cond_1e3
    return-object v0

    :cond_1e4
    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0
.end method

.method public final m()Log/i0$c;
    .registers 6

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-eqz v0, :cond_1a

    iget v3, v0, Lrg/a;->g:I

    if-ne v3, v2, :cond_b

    goto :goto_14

    :cond_b
    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget v0, v0, Lc4/l;->g:I

    if-ne v3, v1, :cond_15

    const/4 v3, 0x1

    if-ne v0, v3, :cond_15

    :goto_14
    const/4 v0, 0x2

    :cond_15
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    if-nez v0, :cond_1e

    goto :goto_28

    :cond_1e
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_28

    sget-object v0, Log/i0$c;->c:Log/i0$c;

    return-object v0

    :cond_28
    :goto_28
    if-nez v0, :cond_2b

    goto :goto_32

    :cond_2b
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_32

    goto :goto_4b

    :cond_32
    :goto_32
    if-nez v0, :cond_35

    goto :goto_3e

    :cond_35
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v1, :cond_3e

    sget-object v0, Log/i0$c;->b:Log/i0$c;

    return-object v0

    :cond_3e
    :goto_3e
    if-nez v0, :cond_41

    goto :goto_4b

    :cond_41
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_4b

    sget-object v0, Log/i0$c;->d:Log/i0$c;

    return-object v0

    :cond_4b
    :goto_4b
    sget-object v0, Log/i0$c;->a:Log/i0$c;

    return-object v0
.end method

.method public final q()Z
    .registers 2

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_c

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-boolean v0, v0, Lc4/l;->f:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final r()Z
    .registers 2

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final s()V
    .registers 4

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_19

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lrg/a;->A(F)V

    :cond_19
    return-void
.end method

.method public final surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    return-void
.end method

.method public final surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 3

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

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

    iget-object p1, p0, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_b

    const/4 v0, 0x0

    iput-object v0, p1, Lrg/a;->j:Landroid/view/Surface;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lrg/a;->y(Z)V

    :cond_b
    return-void
.end method

.method public final t()V
    .registers 1

    return-void
.end method

.method public final w(Z)V
    .registers 3

    invoke-super {p0, p1}, Log/i0;->w(Z)V

    iget-object p1, p0, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_b

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lrg/a;->B(Z)V

    :cond_b
    return-void
.end method

.method public final y(Ljava/lang/String;)Z
    .registers 9

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_e

    iget-object v0, v0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->b:Lc4/m;

    iget-object v0, v0, Lc4/m;->a:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_e
    iget-object v0, p0, Log/i0;->a:Lnh/u;

    iget-object v1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v0, Lnh/u;->b:Lng/e;

    const/16 v6, 0x74

    const/4 v3, 0x0

    move-object v5, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lrg/b;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Log/i0;I)Lrg/a$b;

    move-result-object p1

    iput-object p1, v5, Lrg/g;->s:Lrg/a$b;

    iget-object p1, v5, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Lrg/a;->x()V

    :cond_26
    sget-object p1, Lkg/g3;->s1:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_48

    iget-object p1, v5, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_48

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {p1, v1}, Lrg/a;->A(F)V

    :cond_48
    iget-object p1, v5, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_58

    iget-object v1, v5, Log/i0;->d:Landroid/view/SurfaceHolder;

    invoke-interface {v1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v1

    iput-object v1, p1, Lrg/a;->j:Landroid/view/Surface;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lrg/a;->y(Z)V

    :cond_58
    iget-object p1, v5, Lrg/g;->r:Lrg/a;

    if-eqz p1, :cond_5f

    invoke-virtual {p1, v0}, Lrg/a;->B(Z)V

    :cond_5f
    return v0
.end method

.method public final z(Z)V
    .registers 3

    invoke-super {p0, p1}, Log/i0;->z(Z)V

    iget-object v0, p0, Lrg/g;->r:Lrg/a;

    if-eqz v0, :cond_c

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lrg/a;->B(Z)V

    :cond_c
    return-void
.end method

###### Class rg.g.a (rg.g$a)
.class public final Lrg/g$a;
.super Ljava/lang/Object;

# interfaces
.implements Lrg/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lrg/g;


# direct methods
.method public constructor <init>(Lrg/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/g$a;->a:Lrg/g;

    return-void
.end method


# virtual methods
.method public final a(Lrg/a;)V
    .registers 3

    iget-object v0, p0, Lrg/g$a;->a:Lrg/g;

    iget-object v0, v0, Lrg/g;->s:Lrg/a$b;

    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Lrg/a$b;->a(Lrg/a;)V

    :cond_9
    return-void
.end method

.method public final cancel()V
    .registers 2

    iget-object v0, p0, Lrg/g$a;->a:Lrg/g;

    iget-object v0, v0, Lrg/g;->s:Lrg/a$b;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Lrg/a$b;->cancel()V

    :cond_9
    return-void
.end method

###### Class rg.g.b (rg.g$b)
.class public final Lrg/g$b;
.super Ljava/lang/Object;

# interfaces
.implements Lrg/a$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lrg/g;


# direct methods
.method public constructor <init>(Lrg/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/g$b;->a:Lrg/g;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x4

    iget-object v1, p0, Lrg/g$b;->a:Lrg/g;

    if-eq p1, v0, :cond_16

    const/4 v0, 0x5

    if-eq p1, v0, :cond_b

    return-void

    :cond_b
    iget-object p1, v1, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-string v0, "ended"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_16
    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Log/i0;->u(Z)V

    return-void
.end method

.method public final b(IFI)V
    .registers 13

    sget-object v0, Lag/g0;->c:Lcc/n;

    if-lez p1, :cond_3b

    if-gtz p3, :cond_7

    goto :goto_3b

    :cond_7
    iget-object v0, p0, Lrg/g$b;->a:Lrg/g;

    iput p1, v0, Log/i0;->g:I

    iput p3, v0, Log/i0;->h:I

    const/4 v1, 0x1

    :goto_e
    const/16 v2, 0x32

    if-ge v1, v2, :cond_34

    int-to-float v2, v1

    mul-float v2, v2, p2

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    float-to-double v3, p2

    int-to-double v5, v2

    int-to-double v7, v1

    div-double/2addr v5, v7

    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    const-wide v5, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v7, v3, v5

    if-gez v7, :cond_31

    iput v2, v0, Log/i0;->k:I

    iput v1, v0, Log/i0;->l:I

    goto :goto_34

    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_34
    :goto_34
    iput p1, v0, Log/i0;->i:I

    iput p3, v0, Log/i0;->j:I

    invoke-virtual {v0}, Log/i0;->a()V

    :cond_3b
    :goto_3b
    return-void
.end method

.method public final c(Ljava/lang/Exception;)V
    .registers 11

    iget-object v0, p0, Lrg/g$b;->a:Lrg/g;

    iget-object v1, v0, Log/i0;->a:Lnh/u;

    sget-object v2, Lag/g0;->c:Lcc/n;

    instance-of v2, p1, Lc4/a;

    const/4 v3, 0x1

    if-eqz v2, :cond_13

    iget-object p1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-string v0, "behind live window"

    invoke-virtual {p1, v0, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_13
    instance-of v2, p1, La5/o;

    if-eqz v2, :cond_1b

    move-object v2, p1

    check-cast v2, La5/o;

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    :goto_1c
    const/4 v4, 0x0

    if-eqz v2, :cond_22

    iget v2, v2, La5/o;->a:I

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v5

    instance-of v6, p1, Ljava/net/ConnectException;

    if-eqz v6, :cond_40

    iget-object p1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130199

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {p1, v0, v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_40
    instance-of v6, p1, La5/o;

    const-string v7, " "

    if-eqz v6, :cond_77

    const/16 v8, 0x194

    if-eq v2, v8, :cond_5e

    const/16 v8, 0x195

    if-eq v2, v8, :cond_5e

    const/16 v8, 0x19a

    if-eq v2, v8, :cond_5e

    const/16 v8, 0x1f4

    if-eq v2, v8, :cond_5e

    const/16 v8, 0x1f6

    if-eq v2, v8, :cond_5e

    const/16 v8, 0x1f7

    if-ne v2, v8, :cond_77

    :cond_5e
    iget-object p1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f13019a

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v7, v0}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {p1, v0, v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_77
    if-eqz v6, :cond_96

    const/16 v6, 0x190

    if-lt v2, v6, :cond_96

    iget-object p1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130198

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v7, v0}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {p1, v0, v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_96
    instance-of v2, p1, Lc4/b0;

    if-eqz v2, :cond_db

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_db

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x7

    if-eqz v2, :cond_be

    const-string v6, "#EXTM3U"

    invoke-static {v2, v6, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-ne v2, v3, :cond_be

    sget-object p1, Lah/e2;->a:Lah/e2;

    new-instance v1, Lag/a;

    const-string v2, "ts"

    invoke-direct {v1, v5, v0, v2}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-void

    :cond_be
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_12b

    const-string v6, "application/x-mpegURL"

    invoke-static {v2, v6, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-ne v2, v3, :cond_12b

    sget-object p1, Lah/e2;->a:Lah/e2;

    new-instance v1, Lag/a;

    const-string v2, "hls"

    invoke-direct {v1, v5, v0, v2}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-void

    :cond_db
    instance-of v0, p1, Lc4/h;

    if-eqz v0, :cond_11b

    instance-of v0, v5, Lc4/w$a;

    if-eqz v0, :cond_11b

    move-object p1, v5

    check-cast p1, Lc4/w$a;

    iget-object v0, p1, Lc4/w$a;->a:Ljava/lang/String;

    iget-object v2, p1, Lc4/w$a;->c:Ljava/lang/String;

    if-nez v2, :cond_f3

    instance-of v3, v5, Lc4/x$b;

    if-eqz v3, :cond_f3

    const-string p1, "no device decoders"

    goto :goto_113

    :cond_f3
    if-nez v2, :cond_100

    iget-boolean v3, p1, Lc4/w$a;->b:Z

    if-eqz v3, :cond_100

    const-string p1, "no secure decoder for "

    invoke-static {p1, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_113

    :cond_100
    if-nez v2, :cond_109

    const-string p1, "no decoder for "

    invoke-static {p1, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_113

    :cond_109
    iget-object p1, p1, Lc4/w$a;->d:Ljava/lang/String;

    const-string v0, "decoder failed init "

    const-string v3, ": "

    invoke-static {v0, v2, v3, p1}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_113
    iget-object v0, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {v0, p1, v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_11b
    instance-of v0, p1, Lh4/b;

    if-eqz v0, :cond_12b

    check-cast p1, Lh4/b;

    iget-object p1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    const-string v0, "DRM error"

    invoke-virtual {p1, v0, v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_12b
    invoke-static {p1}, Log/b0;->b(Ljava/lang/Exception;)V

    iget-object v0, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    sget v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {v0, p1, v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void
.end method

###### Class rg.g.c (rg.g$c)
.class public final Lrg/g$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lrg/g;


# direct methods
.method public constructor <init>(Lrg/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/g$c;->a:Lrg/g;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lu4/b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lrg/g$c;->a:Lrg/g;

    iget-object v0, v0, Lrg/g;->t:Lcom/google/android/exoplayer/text/SubtitleLayout;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcom/google/android/exoplayer/text/SubtitleLayout;->setCues(Ljava/util/List;)V

    :cond_9
    return-void
.end method

###### Class rg.g.d (rg.g$d)
.class public final Lrg/g$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lrg/g;


# direct methods
.method public constructor <init>(Lrg/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/g$d;->a:Lrg/g;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lrg/g$d;->a:Lrg/g;

    iget-object v0, v0, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->z()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
