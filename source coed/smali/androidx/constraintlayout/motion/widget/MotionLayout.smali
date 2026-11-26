###### Class androidx.constraintlayout.motion.widget.MotionLayout (androidx.constraintlayout.motion.widget.MotionLayout)
.class public Landroidx/constraintlayout/motion/widget/MotionLayout;
.super Landroidx/constraintlayout/widget/ConstraintLayout;

# interfaces
.implements Lt0/r;


# static fields
.field public static final synthetic F:I


# instance fields
.field public A:F

.field public B:Z

.field public C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

.field public D:Z

.field public E:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

.field public q:F

.field public r:I

.field public s:I

.field public t:F

.field public u:F

.field public v:J

.field public w:Landroidx/constraintlayout/motion/widget/MotionLayout$c;

.field public x:Lc0/b;

.field public y:Z

.field public z:I


# virtual methods
.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public final f(I)V
    .registers 2

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:Ld0/a;

    return-void
.end method

.method public getConstraintSetIds()[I
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getCurrentState()I
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    return v0
.end method

.method public getDefinedTransitions()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroidx/constraintlayout/motion/widget/a$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getDesignTool()Lc0/b;
    .registers 2

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->x:Lc0/b;

    if-nez v0, :cond_b

    new-instance v0, Lc0/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->x:Lc0/b;

    :cond_b
    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->x:Lc0/b;

    return-object v0
.end method

.method public getEndState()I
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->s:I

    return v0
.end method

.method public getNanoTime()J
    .registers 3

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getProgress()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->u:F

    return v0
.end method

.method public getScene()Landroidx/constraintlayout/motion/widget/a;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getStartState()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getTargetPosition()F
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getTransitionState()Landroid/os/Bundle;
    .registers 5

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    iget-object v1, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->e:Landroidx/constraintlayout/motion/widget/MotionLayout;

    iget v2, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->s:I

    iput v2, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    const/4 v2, -0x1

    iput v2, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->c:I

    invoke-virtual {v1}, Landroidx/constraintlayout/motion/widget/MotionLayout;->getVelocity()F

    move-result v2

    iput v2, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->b:F

    invoke-virtual {v1}, Landroidx/constraintlayout/motion/widget/MotionLayout;->getProgress()F

    move-result v1

    iput v1, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "motion.progress"

    iget v3, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string v2, "motion.velocity"

    iget v3, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->b:F

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string v2, "motion.StartState"

    iget v3, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->c:I

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "motion.EndState"

    iget v0, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    invoke-virtual {v1, v2, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v1
.end method

.method public getTransitionTimeMs()J
    .registers 3

    const/4 v0, 0x0

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float v0, v0, v1

    float-to-long v0, v0

    return-wide v0
.end method

.method public getVelocity()F
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->q:F

    return v0
.end method

.method public final i(ILandroid/view/View;)V
    .registers 3

    return-void
.end method

.method public final j(Landroid/view/View;Landroid/view/View;II)V
    .registers 5

    invoke-virtual {p0}, Landroidx/constraintlayout/motion/widget/MotionLayout;->getNanoTime()J

    return-void
.end method

.method public final k(Landroid/view/View;II[II)V
    .registers 6

    return-void
.end method

.method public final l()V
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->w:Landroidx/constraintlayout/motion/widget/MotionLayout$c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->A:F

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->t:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1c

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->z:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_14

    const/4 v0, 0x0

    throw v0

    :cond_14
    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->z:I

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->t:F

    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->A:F

    const/4 v0, 0x0

    throw v0

    :cond_1c
    return-void
.end method

.method public final m(Landroid/view/View;IIIII[I)V
    .registers 8

    if-nez p2, :cond_6

    if-eqz p3, :cond_5

    goto :goto_6

    :cond_5
    return-void

    :cond_6
    :goto_6
    const/4 p1, 0x0

    aget p2, p7, p1

    add-int/2addr p2, p4

    aput p2, p7, p1

    const/4 p1, 0x1

    aget p2, p7, p1

    add-int/2addr p2, p5

    aput p2, p7, p1

    return-void
.end method

.method public final n(Landroid/view/View;IIIII)V
    .registers 7

    return-void
.end method

.method public final o(Landroid/view/View;Landroid/view/View;II)Z
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

.method public final onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    :cond_c
    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    iget-boolean v1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->D:Z

    if-eqz v1, :cond_1b

    new-instance v0, Landroidx/constraintlayout/motion/widget/MotionLayout$a;

    invoke-direct {v0, p0}, Landroidx/constraintlayout/motion/widget/MotionLayout$a;-><init>(Landroidx/constraintlayout/motion/widget/MotionLayout;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1b
    invoke-virtual {v0}, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a()V

    return-void
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final onLayout(ZIIII)V
    .registers 8

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->B:Z

    const/4 v1, 0x0

    :try_start_4
    invoke-super/range {p0 .. p5}, Landroidx/constraintlayout/widget/ConstraintLayout;->onLayout(ZIIII)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_b

    move-object p1, p0

    iput-boolean v1, p1, Landroidx/constraintlayout/motion/widget/MotionLayout;->B:Z

    return-void

    :catchall_b
    move-exception v0

    move-object p1, p0

    move-object p2, v0

    iput-boolean v1, p1, Landroidx/constraintlayout/motion/widget/MotionLayout;->B:Z

    throw p2
.end method

.method public final onNestedFling(Landroid/view/View;FFZ)Z
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

.method public final onNestedPreFling(Landroid/view/View;FF)Z
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

.method public final onRtlPropertiesChanged(I)V
    .registers 2

    return-void
.end method

.method public final onViewAdded(Landroid/view/View;)V
    .registers 3

    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onViewAdded(Landroid/view/View;)V

    instance-of v0, p1, Landroidx/constraintlayout/motion/widget/MotionHelper;

    if-nez v0, :cond_8

    return-void

    :cond_8
    check-cast p1, Landroidx/constraintlayout/motion/widget/MotionHelper;

    const/4 p1, 0x0

    throw p1
.end method

.method public final onViewRemoved(Landroid/view/View;)V
    .registers 2

    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onViewRemoved(Landroid/view/View;)V

    return-void
.end method

.method public final p()V
    .registers 4

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->w:Landroidx/constraintlayout/motion/widget/MotionLayout$c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->z:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_11

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->w:Landroidx/constraintlayout/motion/widget/MotionLayout$c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v2

    :cond_11
    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->z:I

    throw v2
.end method

.method public setDebugMode(I)V
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setDelayedApplicationOfInitialState(Z)V
    .registers 2

    iput-boolean p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->D:Z

    return-void
.end method

.method public setInteractionEnabled(Z)V
    .registers 2

    return-void
.end method

.method public setInterpolatedProgress(F)V
    .registers 2

    invoke-virtual {p0, p1}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setProgress(F)V

    return-void
.end method

.method public setOnHide(F)V
    .registers 2

    return-void
.end method

.method public setOnShow(F)V
    .registers 2

    return-void
.end method

.method public setProgress(F)V
    .registers 8

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-ltz v2, :cond_b

    cmpl-float v3, p1, v0

    if-lez v3, :cond_12

    :cond_b
    const-string v3, "MotionLayout"

    const-string v4, "Warning! Progress is defined for values between 0.0 and 1.0 inclusive"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_1d

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    iput p1, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    return-void

    :cond_1d
    const/4 v3, -0x1

    sget-object v4, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->c:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    sget-object v5, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->b:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    if-gtz v2, :cond_3f

    iget p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->u:F

    cmpl-float p1, p1, v0

    if-nez p1, :cond_33

    iget p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->s:I

    if-ne p1, v0, :cond_33

    invoke-virtual {p0, v5}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setState(Landroidx/constraintlayout/motion/widget/MotionLayout$d;)V

    :cond_33
    iput v3, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    iget p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->u:F

    cmpl-float p1, p1, v1

    if-nez p1, :cond_5d

    invoke-virtual {p0, v4}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setState(Landroidx/constraintlayout/motion/widget/MotionLayout$d;)V

    return-void

    :cond_3f
    cmpl-float p1, p1, v0

    if-ltz p1, :cond_5e

    iget p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->u:F

    cmpl-float p1, p1, v1

    if-nez p1, :cond_50

    iget p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    if-ne p1, v3, :cond_50

    invoke-virtual {p0, v5}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setState(Landroidx/constraintlayout/motion/widget/MotionLayout$d;)V

    :cond_50
    iget p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->s:I

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    iget p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->u:F

    cmpl-float p1, p1, v0

    if-nez p1, :cond_5d

    invoke-virtual {p0, v4}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setState(Landroidx/constraintlayout/motion/widget/MotionLayout$d;)V

    :cond_5d
    return-void

    :cond_5e
    iput v3, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    invoke-virtual {p0, v5}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setState(Landroidx/constraintlayout/motion/widget/MotionLayout$d;)V

    return-void
.end method

.method public setScene(Landroidx/constraintlayout/motion/widget/a;)V
    .registers 2

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->e()Z

    const/4 p1, 0x0

    throw p1
.end method

.method public setStartState(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    if-nez v0, :cond_11

    new-instance v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    invoke-direct {v0, p0}, Landroidx/constraintlayout/motion/widget/MotionLayout$b;-><init>(Landroidx/constraintlayout/motion/widget/MotionLayout;)V

    iput-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    :cond_11
    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    iput p1, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->c:I

    iput p1, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    return-void

    :cond_18
    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    return-void
.end method

.method public setState(Landroidx/constraintlayout/motion/widget/MotionLayout$d;)V
    .registers 6

    sget-object v0, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->c:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    if-ne p1, v0, :cond_a

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_a

    goto :goto_34

    :cond_a
    iget-object v1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->E:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    iput-object p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->E:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    sget-object v2, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->b:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    if-ne v1, v2, :cond_17

    if-ne p1, v2, :cond_17

    invoke-virtual {p0}, Landroidx/constraintlayout/motion/widget/MotionLayout;->l()V

    :cond_17
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eqz v1, :cond_2a

    const/4 v3, 0x1

    if-eq v1, v3, :cond_2a

    const/4 v2, 0x2

    if-eq v1, v2, :cond_24

    goto :goto_34

    :cond_24
    if-ne p1, v0, :cond_34

    invoke-virtual {p0}, Landroidx/constraintlayout/motion/widget/MotionLayout;->p()V

    return-void

    :cond_2a
    if-ne p1, v2, :cond_2f

    invoke-virtual {p0}, Landroidx/constraintlayout/motion/widget/MotionLayout;->l()V

    :cond_2f
    if-ne p1, v0, :cond_34

    invoke-virtual {p0}, Landroidx/constraintlayout/motion/widget/MotionLayout;->p()V

    :cond_34
    :goto_34
    return-void
.end method

.method public setTransition(I)V
    .registers 2

    return-void
.end method

.method public setTransition(Landroidx/constraintlayout/motion/widget/a$a;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setTransitionDuration(I)V
    .registers 3

    const-string p1, "MotionLayout"

    const-string v0, "MotionScene not defined"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setTransitionListener(Landroidx/constraintlayout/motion/widget/MotionLayout$c;)V
    .registers 2

    iput-object p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->w:Landroidx/constraintlayout/motion/widget/MotionLayout$c;

    return-void
.end method

.method public setTransitionState(Landroid/os/Bundle;)V
    .registers 4

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    if-nez v0, :cond_b

    new-instance v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    invoke-direct {v0, p0}, Landroidx/constraintlayout/motion/widget/MotionLayout$b;-><init>(Landroidx/constraintlayout/motion/widget/MotionLayout;)V

    iput-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    :cond_b
    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "motion.progress"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v1

    iput v1, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    const-string v1, "motion.velocity"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v1

    iput v1, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->b:F

    const-string v1, "motion.StartState"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->c:I

    const-string v1, "motion.EndState"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_3b

    iget-object p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    invoke-virtual {p1}, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a()V

    :cond_3b
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, -0x1

    invoke-static {v2, v0}, Lc0/a;->a(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "->"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->s:I

    invoke-static {v2, v0}, Lc0/a;->a(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (pos:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->u:F

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " Dpos/Dt:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout;->q:F

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class androidx.constraintlayout.motion.widget.MotionLayout.a (androidx.constraintlayout.motion.widget.MotionLayout$a)
.class public final Landroidx/constraintlayout/motion/widget/MotionLayout$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/constraintlayout/motion/widget/MotionLayout;


# direct methods
.method public constructor <init>(Landroidx/constraintlayout/motion/widget/MotionLayout;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$a;->a:Landroidx/constraintlayout/motion/widget/MotionLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$a;->a:Landroidx/constraintlayout/motion/widget/MotionLayout;

    iget-object v0, v0, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    invoke-virtual {v0}, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a()V

    return-void
.end method

###### Class androidx.constraintlayout.motion.widget.MotionLayout.b (androidx.constraintlayout.motion.widget.MotionLayout$b)
.class public final Landroidx/constraintlayout/motion/widget/MotionLayout$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public a:F

.field public b:F

.field public c:I

.field public d:I

.field public final synthetic e:Landroidx/constraintlayout/motion/widget/MotionLayout;


# direct methods
.method public constructor <init>(Landroidx/constraintlayout/motion/widget/MotionLayout;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->e:Landroidx/constraintlayout/motion/widget/MotionLayout;

    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->b:F

    const/4 p1, -0x1

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->c:I

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 13

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->c:I

    iget-object v1, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->e:Landroidx/constraintlayout/motion/widget/MotionLayout;

    const/4 v2, -0x1

    if-ne v0, v2, :cond_b

    iget v3, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    if-eq v3, v2, :cond_147

    :cond_b
    const/4 v3, 0x0

    sget-object v4, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->a:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    if-ne v0, v2, :cond_51

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v5

    if-nez v5, :cond_1e

    iget-object v3, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    iput v0, v3, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    goto/16 :goto_144

    :cond_1e
    iget v5, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    if-ne v5, v0, :cond_24

    goto/16 :goto_144

    :cond_24
    if-ne v2, v0, :cond_28

    goto/16 :goto_144

    :cond_28
    iget v6, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->s:I

    if-ne v6, v0, :cond_2e

    goto/16 :goto_144

    :cond_2e
    iput v0, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->s:I

    const/4 v6, 0x0

    if-eq v5, v2, :cond_43

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_3f

    iget-object v3, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    iput v5, v3, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->c:I

    iput v0, v3, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    :cond_3f
    iput v6, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->u:F

    goto/16 :goto_144

    :cond_43
    iput v6, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->t:F

    iput v6, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->u:F

    invoke-virtual {v1}, Landroidx/constraintlayout/motion/widget/MotionLayout;->getNanoTime()J

    move-result-wide v4

    iput-wide v4, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->v:J

    invoke-virtual {v1}, Landroidx/constraintlayout/motion/widget/MotionLayout;->getNanoTime()J

    throw v3

    :cond_51
    iget v5, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    if-ne v5, v2, :cond_138

    invoke-virtual {v1, v4}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setState(Landroidx/constraintlayout/motion/widget/MotionLayout$d;)V

    iput v0, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->r:I

    iput v2, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->s:I

    iget-object v5, v1, Landroidx/constraintlayout/widget/ConstraintLayout;->k:Ld0/a;

    if-eqz v5, :cond_144

    int-to-float v6, v2

    iget-object v7, v5, Ld0/a;->a:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v8, v5, Ld0/a;->d:Landroid/util/SparseArray;

    iget v9, v5, Ld0/a;->b:I

    const/4 v10, 0x0

    if-ne v9, v0, :cond_d6

    if-ne v0, v2, :cond_73

    invoke-virtual {v8, v10}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld0/a$a;

    goto :goto_79

    :cond_73
    invoke-virtual {v8, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld0/a$a;

    :goto_79
    iget v8, v5, Ld0/a;->c:I

    if-eq v8, v2, :cond_8d

    iget-object v9, v0, Ld0/a$a;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ld0/a$b;

    invoke-virtual {v8, v6, v6}, Ld0/a$b;->a(FF)Z

    move-result v8

    if-eqz v8, :cond_8d

    goto/16 :goto_144

    :cond_8d
    iget-object v8, v0, Ld0/a$a;->b:Ljava/util/ArrayList;

    :goto_8f
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v10, v9, :cond_a5

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ld0/a$b;

    invoke-virtual {v9, v6, v6}, Ld0/a$b;->a(FF)Z

    move-result v9

    if-eqz v9, :cond_a2

    goto :goto_a6

    :cond_a2
    add-int/lit8 v10, v10, 0x1

    goto :goto_8f

    :cond_a5
    const/4 v10, -0x1

    :goto_a6
    iget-object v0, v0, Ld0/a$a;->b:Ljava/util/ArrayList;

    iget v6, v5, Ld0/a;->c:I

    if-ne v6, v10, :cond_ae

    goto/16 :goto_144

    :cond_ae
    if-ne v10, v2, :cond_b2

    move-object v6, v3

    goto :goto_ba

    :cond_b2
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ld0/a$b;

    iget-object v6, v6, Ld0/a$b;->f:Landroidx/constraintlayout/widget/b;

    :goto_ba
    if-ne v10, v2, :cond_bd

    goto :goto_c5

    :cond_bd
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld0/a$b;

    iget v0, v0, Ld0/a$b;->e:I

    :goto_c5
    if-nez v6, :cond_c9

    goto/16 :goto_144

    :cond_c9
    iput v10, v5, Ld0/a;->c:I

    invoke-virtual {v6, v7}, Landroidx/constraintlayout/widget/b;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual {v7, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->setConstraintSet(Landroidx/constraintlayout/widget/b;)V

    invoke-virtual {v7}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    goto/16 :goto_144

    :cond_d6
    iput v0, v5, Ld0/a;->b:I

    invoke-virtual {v8, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ld0/a$a;

    iget-object v9, v8, Ld0/a$a;->b:Ljava/util/ArrayList;

    :goto_e0
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v10, v11, :cond_f6

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ld0/a$b;

    invoke-virtual {v11, v6, v6}, Ld0/a$b;->a(FF)Z

    move-result v11

    if-eqz v11, :cond_f3

    goto :goto_f7

    :cond_f3
    add-int/lit8 v10, v10, 0x1

    goto :goto_e0

    :cond_f6
    const/4 v10, -0x1

    :goto_f7
    iget-object v6, v8, Ld0/a$a;->b:Ljava/util/ArrayList;

    if-ne v10, v2, :cond_fe

    iget-object v8, v8, Ld0/a$a;->d:Landroidx/constraintlayout/widget/b;

    goto :goto_106

    :cond_fe
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ld0/a$b;

    iget-object v8, v8, Ld0/a$b;->f:Landroidx/constraintlayout/widget/b;

    :goto_106
    if-ne v10, v2, :cond_109

    goto :goto_111

    :cond_109
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ld0/a$b;

    iget v6, v6, Ld0/a$b;->e:I

    :goto_111
    if-nez v8, :cond_12c

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "NO Constraint set found ! id="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", dim =-1.0, -1.0"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "ConstraintLayoutStates"

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_144

    :cond_12c
    iput v10, v5, Ld0/a;->c:I

    invoke-virtual {v8, v7}, Landroidx/constraintlayout/widget/b;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual {v7, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->setConstraintSet(Landroidx/constraintlayout/widget/b;)V

    invoke-virtual {v7}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    goto :goto_144

    :cond_138
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_144

    iget-object v3, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    iput v0, v3, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->c:I

    iput v5, v3, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    :cond_144
    :goto_144
    invoke-virtual {v1, v4}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setState(Landroidx/constraintlayout/motion/widget/MotionLayout$d;)V

    :cond_147
    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->b:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_15e

    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_158

    return-void

    :cond_158
    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    invoke-virtual {v1, v0}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setProgress(F)V

    return-void

    :cond_15e
    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    iget v3, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->b:F

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_16f

    iget-object v1, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->C:Landroidx/constraintlayout/motion/widget/MotionLayout$b;

    iput v0, v1, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    iput v3, v1, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->b:F

    goto :goto_179

    :cond_16f
    invoke-virtual {v1, v0}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setProgress(F)V

    sget-object v0, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->b:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    invoke-virtual {v1, v0}, Landroidx/constraintlayout/motion/widget/MotionLayout;->setState(Landroidx/constraintlayout/motion/widget/MotionLayout$d;)V

    iput v3, v1, Landroidx/constraintlayout/motion/widget/MotionLayout;->q:F

    :goto_179
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->a:F

    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->b:F

    iput v2, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->c:I

    iput v2, p0, Landroidx/constraintlayout/motion/widget/MotionLayout$b;->d:I

    return-void
.end method

###### Class androidx.constraintlayout.motion.widget.MotionLayout.c (androidx.constraintlayout.motion.widget.MotionLayout$c)
.class public interface abstract Landroidx/constraintlayout/motion/widget/MotionLayout$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation

###### Class androidx.constraintlayout.motion.widget.MotionLayout.d (androidx.constraintlayout.motion.widget.MotionLayout$d)
.class public final enum Landroidx/constraintlayout/motion/widget/MotionLayout$d;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Landroidx/constraintlayout/motion/widget/MotionLayout$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

.field public static final enum b:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

.field public static final enum c:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

.field public static final synthetic d:[Landroidx/constraintlayout/motion/widget/MotionLayout$d;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    const-string v1, "UNDEFINED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    const-string v3, "SETUP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->a:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    new-instance v3, Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    const-string v5, "MOVING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->b:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    new-instance v5, Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    const-string v7, "FINISHED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->c:Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    const/4 v7, 0x4

    new-array v7, v7, [Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->d:[Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/constraintlayout/motion/widget/MotionLayout$d;
    .registers 2

    const-class v0, Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    return-object p0
.end method

.method public static values()[Landroidx/constraintlayout/motion/widget/MotionLayout$d;
    .registers 1

    sget-object v0, Landroidx/constraintlayout/motion/widget/MotionLayout$d;->d:[Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    invoke-virtual {v0}, [Landroidx/constraintlayout/motion/widget/MotionLayout$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/constraintlayout/motion/widget/MotionLayout$d;

    return-object v0
.end method
