###### Class z0.c (z0.c)
.class public final Lz0/c;
.super Ljava/lang/Object;


# static fields
.field public static final v:Lz0/c$a;


# instance fields
.field public a:I

.field public final b:I

.field public c:I

.field public d:[F

.field public e:[F

.field public f:[F

.field public g:[F

.field public h:[I

.field public i:[I

.field public j:[I

.field public k:I

.field public l:Landroid/view/VelocityTracker;

.field public final m:F

.field public final n:F

.field public final o:I

.field public final p:Landroid/widget/OverScroller;

.field public final q:Lz0/c$c;

.field public r:Landroid/view/View;

.field public s:Z

.field public final t:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field public final u:Lz0/c$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lz0/c$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lz0/c;->v:Lz0/c$a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lz0/c$c;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lz0/c;->c:I

    new-instance v0, Lz0/c$b;

    invoke-direct {v0, p0}, Lz0/c$b;-><init>(Lz0/c;)V

    iput-object v0, p0, Lz0/c;->u:Lz0/c$b;

    if-eqz p3, :cond_49

    iput-object p2, p0, Lz0/c;->t:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object p3, p0, Lz0/c;->q:Lz0/c$c;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float p3, p3, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p3, v0

    float-to-int p3, p3

    iput p3, p0, Lz0/c;->o:I

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p3

    iput p3, p0, Lz0/c;->b:I

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lz0/c;->m:F

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lz0/c;->n:F

    new-instance p2, Landroid/widget/OverScroller;

    sget-object p3, Lz0/c;->v:Lz0/c$a;

    invoke-direct {p2, p1, p3}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p2, p0, Lz0/c;->p:Landroid/widget/OverScroller;

    return-void

    :cond_49
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Callback may not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()V
    .registers 3

    const/4 v0, -0x1

    iput v0, p0, Lz0/c;->c:I

    iget-object v0, p0, Lz0/c;->d:[F

    if-nez v0, :cond_8

    goto :goto_2d

    :cond_8
    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lz0/c;->e:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lz0/c;->f:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lz0/c;->g:[F

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lz0/c;->h:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    iget-object v0, p0, Lz0/c;->i:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    iget-object v0, p0, Lz0/c;->j:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    iput v1, p0, Lz0/c;->k:I

    :goto_2d
    iget-object v0, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    :cond_37
    return-void
.end method

.method public final b(ILandroid/view/View;)V
    .registers 5

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lz0/c;->t:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    if-ne v0, v1, :cond_16

    iput-object p2, p0, Lz0/c;->r:Landroid/view/View;

    iput p1, p0, Lz0/c;->c:I

    iget-object v0, p0, Lz0/c;->q:Lz0/c$c;

    invoke-virtual {v0, p1, p2}, Lz0/c$c;->e(ILandroid/view/View;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lz0/c;->p(I)V

    return-void

    :cond_16
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "captureChildView: parameter must be a descendant of the ViewDragHelper\'s tracked parent view ("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(FFII)Z
    .registers 5

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    iget-object p1, p0, Lz0/c;->h:[I

    aget p1, p1, p3

    const/4 p1, 0x0

    return p1
.end method

.method public final d(Landroid/view/View;FF)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    goto :goto_48

    :cond_4
    iget-object v1, p0, Lz0/c;->q:Lz0/c$c;

    invoke-virtual {v1, p1}, Lz0/c$c;->c(Landroid/view/View;)I

    move-result p1

    const/4 v2, 0x1

    if-lez p1, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    invoke-virtual {v1}, Lz0/c$c;->d()I

    move-result v1

    if-lez v1, :cond_18

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    if-eqz p1, :cond_2c

    if-eqz v1, :cond_2c

    mul-float p2, p2, p2

    mul-float p3, p3, p3

    add-float/2addr p3, p2

    iget p1, p0, Lz0/c;->b:I

    mul-int p1, p1, p1

    int-to-float p1, p1

    cmpl-float p1, p3, p1

    if-lez p1, :cond_48

    goto :goto_47

    :cond_2c
    if-eqz p1, :cond_3a

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lz0/c;->b:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_48

    goto :goto_47

    :cond_3a
    if-eqz v1, :cond_48

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lz0/c;->b:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_48

    :goto_47
    return v2

    :cond_48
    :goto_48
    return v0
.end method

.method public final e(I)V
    .registers 6

    iget-object v0, p0, Lz0/c;->d:[F

    if-eqz v0, :cond_2c

    iget v1, p0, Lz0/c;->k:I

    const/4 v2, 0x1

    shl-int/2addr v2, p1

    and-int v3, v1, v2

    if-eqz v3, :cond_2c

    const/4 v3, 0x0

    aput v3, v0, p1

    iget-object v0, p0, Lz0/c;->e:[F

    aput v3, v0, p1

    iget-object v0, p0, Lz0/c;->f:[F

    aput v3, v0, p1

    iget-object v0, p0, Lz0/c;->g:[F

    aput v3, v0, p1

    iget-object v0, p0, Lz0/c;->h:[I

    const/4 v3, 0x0

    aput v3, v0, p1

    iget-object v0, p0, Lz0/c;->i:[I

    aput v3, v0, p1

    iget-object v0, p0, Lz0/c;->j:[I

    aput v3, v0, p1

    not-int p1, v2

    and-int/2addr p1, v1

    iput p1, p0, Lz0/c;->k:I

    :cond_2c
    return-void
.end method

.method public final f(III)I
    .registers 8

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    iget-object v0, p0, Lz0/c;->t:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    div-int/lit8 v1, v0, 0x2

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    int-to-float v0, v0

    div-float/2addr v2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v1, v1

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v2, v3

    const v3, 0x3ef1463b

    mul-float v2, v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v2, v2, v1

    add-float/2addr v2, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-lez p2, :cond_42

    int-to-float p1, p2

    div-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x447a0000    # 1000.0f

    mul-float p1, p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    goto :goto_4f

    :cond_42
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    int-to-float p2, p3

    div-float/2addr p1, p2

    add-float/2addr p1, v0

    const/high16 p2, 0x43800000    # 256.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    :goto_4f
    const/16 p2, 0x258

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method public final g()Z
    .registers 10

    iget v0, p0, Lz0/c;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_58

    iget-object v0, p0, Lz0/c;->p:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v3

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v4

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v5

    iget-object v6, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v6

    sub-int v6, v4, v6

    iget-object v7, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v7

    sub-int v7, v5, v7

    if-eqz v6, :cond_2b

    iget-object v8, p0, Lz0/c;->r:Landroid/view/View;

    invoke-static {v6, v8}, Lt0/i0;->k(ILandroid/view/View;)V

    :cond_2b
    if-eqz v7, :cond_32

    iget-object v8, p0, Lz0/c;->r:Landroid/view/View;

    invoke-static {v7, v8}, Lt0/i0;->l(ILandroid/view/View;)V

    :cond_32
    if-nez v6, :cond_36

    if-eqz v7, :cond_3d

    :cond_36
    iget-object v6, p0, Lz0/c;->q:Lz0/c$c;

    iget-object v7, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v6, v7, v4, v5}, Lz0/c$c;->g(Landroid/view/View;II)V

    :cond_3d
    if-eqz v3, :cond_4f

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getFinalX()I

    move-result v6

    if-ne v4, v6, :cond_4f

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getFinalY()I

    move-result v4

    if-ne v5, v4, :cond_4f

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    const/4 v3, 0x0

    :cond_4f
    if-nez v3, :cond_58

    iget-object v0, p0, Lz0/c;->t:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iget-object v3, p0, Lz0/c;->u:Lz0/c$b;

    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_58
    iget v0, p0, Lz0/c;->a:I

    if-ne v0, v2, :cond_5e

    const/4 v0, 0x1

    return v0

    :cond_5e
    return v1
.end method

.method public final h(II)Landroid/view/View;
    .registers 7

    iget-object v0, p0, Lz0/c;->t:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_8
    if-ltz v1, :cond_2f

    iget-object v2, p0, Lz0/c;->q:Lz0/c$c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    if-lt p1, v3, :cond_2c

    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v3

    if-ge p1, v3, :cond_2c

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    if-lt p2, v3, :cond_2c

    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v3

    if-ge p2, v3, :cond_2c

    return-object v2

    :cond_2c
    add-int/lit8 v1, v1, -0x1

    goto :goto_8

    :cond_2f
    const/4 p1, 0x0

    return-object p1
.end method

.method public final i(IIII)Z
    .registers 15

    iget-object v0, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    iget-object v0, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int v4, p1, v2

    sub-int v5, p2, v3

    const/4 p1, 0x0

    iget-object v1, p0, Lz0/c;->p:Landroid/widget/OverScroller;

    if-nez v4, :cond_1e

    if-nez v5, :cond_1e

    invoke-virtual {v1}, Landroid/widget/OverScroller;->abortAnimation()V

    invoke-virtual {p0, p1}, Lz0/c;->p(I)V

    return p1

    :cond_1e
    iget-object p2, p0, Lz0/c;->r:Landroid/view/View;

    iget v0, p0, Lz0/c;->n:F

    float-to-int v0, v0

    iget v6, p0, Lz0/c;->m:F

    float-to-int v6, v6

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result v7

    if-ge v7, v0, :cond_2e

    const/4 p3, 0x0

    goto :goto_35

    :cond_2e
    if-le v7, v6, :cond_35

    if-lez p3, :cond_34

    move p3, v6

    goto :goto_35

    :cond_34
    neg-int p3, v6

    :cond_35
    :goto_35
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result v7

    if-ge v7, v0, :cond_3d

    const/4 p4, 0x0

    goto :goto_44

    :cond_3d
    if-le v7, v6, :cond_44

    if-lez p4, :cond_43

    move p4, v6

    goto :goto_44

    :cond_43
    neg-int p4, v6

    :cond_44
    :goto_44
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result v6

    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result v7

    add-int v8, v6, v7

    add-int v9, p1, v0

    if-eqz p3, :cond_5e

    int-to-float p1, v6

    int-to-float v6, v8

    :goto_5c
    div-float/2addr p1, v6

    goto :goto_61

    :cond_5e
    int-to-float p1, p1

    int-to-float v6, v9

    goto :goto_5c

    :goto_61
    if-eqz p4, :cond_67

    int-to-float v0, v7

    int-to-float v6, v8

    :goto_65
    div-float/2addr v0, v6

    goto :goto_6a

    :cond_67
    int-to-float v0, v0

    int-to-float v6, v9

    goto :goto_65

    :goto_6a
    iget-object v6, p0, Lz0/c;->q:Lz0/c$c;

    invoke-virtual {v6, p2}, Lz0/c$c;->c(Landroid/view/View;)I

    move-result p2

    invoke-virtual {p0, v4, p3, p2}, Lz0/c;->f(III)I

    move-result p2

    invoke-virtual {v6}, Lz0/c$c;->d()I

    move-result p3

    invoke-virtual {p0, v5, p4, p3}, Lz0/c;->f(III)I

    move-result p3

    int-to-float p2, p2

    mul-float p2, p2, p1

    int-to-float p1, p3

    mul-float p1, p1, v0

    add-float/2addr p1, p2

    float-to-int v6, p1

    invoke-virtual/range {v1 .. v6}, Landroid/widget/OverScroller;->startScroll(IIIII)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lz0/c;->p(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public final j(I)Z
    .registers 5

    iget v0, p0, Lz0/c;->k:I

    const/4 v1, 0x1

    shl-int v2, v1, p1

    and-int/2addr v0, v2

    if-eqz v0, :cond_9

    return v1

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring pointerId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " because ACTION_DOWN was not received for this pointer before ACTION_MOVE. It likely happened because  ViewDragHelper did not receive all the events in the event stream."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ViewDragHelper"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method

.method public final k(Landroid/view/MotionEvent;)V
    .registers 11

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    if-nez v0, :cond_d

    invoke-virtual {p0}, Lz0/c;->a()V

    :cond_d
    iget-object v2, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    if-nez v2, :cond_17

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    :cond_17
    iget-object v2, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 v2, 0x0

    if-eqz v0, :cond_198

    const/4 v3, 0x1

    if-eq v0, v3, :cond_18d

    const/4 v4, 0x2

    iget-object v5, p0, Lz0/c;->q:Lz0/c$c;

    if-eq v0, v4, :cond_d8

    const/4 v4, 0x3

    if-eq v0, v4, :cond_bf

    const/4 v4, 0x5

    if-eq v0, v4, :cond_76

    const/4 v4, 0x6

    if-eq v0, v4, :cond_32

    goto/16 :goto_e4

    :cond_32
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iget v1, p0, Lz0/c;->a:I

    if-ne v1, v3, :cond_72

    iget v1, p0, Lz0/c;->c:I

    if-ne v0, v1, :cond_72

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    :goto_42
    const/4 v3, -0x1

    if-ge v2, v1, :cond_6c

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    iget v5, p0, Lz0/c;->c:I

    if-ne v4, v5, :cond_4e

    goto :goto_69

    :cond_4e
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    float-to-int v5, v5

    float-to-int v6, v6

    invoke-virtual {p0, v5, v6}, Lz0/c;->h(II)Landroid/view/View;

    move-result-object v5

    iget-object v6, p0, Lz0/c;->r:Landroid/view/View;

    if-ne v5, v6, :cond_69

    invoke-virtual {p0, v4, v6}, Lz0/c;->s(ILandroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_69

    iget p1, p0, Lz0/c;->c:I

    goto :goto_6d

    :cond_69
    :goto_69
    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    :cond_6c
    const/4 p1, -0x1

    :goto_6d
    if-ne p1, v3, :cond_72

    invoke-virtual {p0}, Lz0/c;->l()V

    :cond_72
    invoke-virtual {p0, v0}, Lz0/c;->e(I)V

    return-void

    :cond_76
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-virtual {p0, v4, p1, v0}, Lz0/c;->n(FFI)V

    iget v1, p0, Lz0/c;->a:I

    if-nez v1, :cond_97

    float-to-int v1, v4

    float-to-int p1, p1

    invoke-virtual {p0, v1, p1}, Lz0/c;->h(II)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lz0/c;->s(ILandroid/view/View;)Z

    iget-object p1, p0, Lz0/c;->h:[I

    aget p1, p1, v0

    return-void

    :cond_97
    float-to-int v1, v4

    float-to-int p1, p1

    iget-object v4, p0, Lz0/c;->r:Landroid/view/View;

    if-nez v4, :cond_9e

    goto :goto_b7

    :cond_9e
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v5

    if-lt v1, v5, :cond_b7

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v5

    if-ge v1, v5, :cond_b7

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v1

    if-lt p1, v1, :cond_b7

    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v1

    if-ge p1, v1, :cond_b7

    const/4 v2, 0x1

    :cond_b7
    :goto_b7
    if-eqz v2, :cond_e4

    iget-object p1, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {p0, v0, p1}, Lz0/c;->s(ILandroid/view/View;)Z

    return-void

    :cond_bf
    iget p1, p0, Lz0/c;->a:I

    if-ne p1, v3, :cond_d4

    iput-boolean v3, p0, Lz0/c;->s:Z

    iget-object p1, p0, Lz0/c;->r:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {v5, p1, v0, v0}, Lz0/c$c;->h(Landroid/view/View;FF)V

    iput-boolean v2, p0, Lz0/c;->s:Z

    iget p1, p0, Lz0/c;->a:I

    if-ne p1, v3, :cond_d4

    invoke-virtual {p0, v2}, Lz0/c;->p(I)V

    :cond_d4
    invoke-virtual {p0}, Lz0/c;->a()V

    return-void

    :cond_d8
    iget v0, p0, Lz0/c;->a:I

    if-ne v0, v3, :cond_146

    iget v0, p0, Lz0/c;->c:I

    invoke-virtual {p0, v0}, Lz0/c;->j(I)Z

    move-result v0

    if-nez v0, :cond_e5

    :cond_e4
    :goto_e4
    return-void

    :cond_e5
    iget v0, p0, Lz0/c;->c:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iget-object v2, p0, Lz0/c;->f:[F

    iget v3, p0, Lz0/c;->c:I

    aget v2, v2, v3

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iget-object v2, p0, Lz0/c;->g:[F

    aget v2, v2, v3

    sub-float/2addr v0, v2

    float-to-int v0, v0

    iget-object v2, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    add-int/2addr v2, v1

    iget-object v3, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v3, v0

    iget-object v4, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    iget-object v6, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v6

    if-eqz v1, :cond_12a

    iget-object v7, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v5, v2, v7}, Lz0/c$c;->a(ILandroid/view/View;)I

    move-result v2

    iget-object v7, p0, Lz0/c;->r:Landroid/view/View;

    sub-int v4, v2, v4

    invoke-static {v4, v7}, Lt0/i0;->k(ILandroid/view/View;)V

    :cond_12a
    if-eqz v0, :cond_139

    iget-object v4, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v5, v3, v4}, Lz0/c$c;->b(ILandroid/view/View;)I

    move-result v3

    iget-object v4, p0, Lz0/c;->r:Landroid/view/View;

    sub-int v6, v3, v6

    invoke-static {v6, v4}, Lt0/i0;->l(ILandroid/view/View;)V

    :cond_139
    if-nez v1, :cond_13d

    if-eqz v0, :cond_142

    :cond_13d
    iget-object v0, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v5, v0, v2, v3}, Lz0/c$c;->g(Landroid/view/View;II)V

    :cond_142
    invoke-virtual {p0, p1}, Lz0/c;->o(Landroid/view/MotionEvent;)V

    return-void

    :cond_146
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    :goto_14a
    if-ge v2, v0, :cond_189

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lz0/c;->j(I)Z

    move-result v4

    if-nez v4, :cond_157

    goto :goto_186

    :cond_157
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    iget-object v6, p0, Lz0/c;->d:[F

    aget v6, v6, v1

    sub-float v6, v4, v6

    iget-object v7, p0, Lz0/c;->e:[F

    aget v7, v7, v1

    sub-float v7, v5, v7

    invoke-virtual {p0, v6, v7, v1}, Lz0/c;->m(FFI)V

    iget v8, p0, Lz0/c;->a:I

    if-ne v8, v3, :cond_173

    goto :goto_189

    :cond_173
    float-to-int v4, v4

    float-to-int v5, v5

    invoke-virtual {p0, v4, v5}, Lz0/c;->h(II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {p0, v4, v6, v7}, Lz0/c;->d(Landroid/view/View;FF)Z

    move-result v5

    if-eqz v5, :cond_186

    invoke-virtual {p0, v1, v4}, Lz0/c;->s(ILandroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_186

    goto :goto_189

    :cond_186
    :goto_186
    add-int/lit8 v2, v2, 0x1

    goto :goto_14a

    :cond_189
    :goto_189
    invoke-virtual {p0, p1}, Lz0/c;->o(Landroid/view/MotionEvent;)V

    return-void

    :cond_18d
    iget p1, p0, Lz0/c;->a:I

    if-ne p1, v3, :cond_194

    invoke-virtual {p0}, Lz0/c;->l()V

    :cond_194
    invoke-virtual {p0}, Lz0/c;->a()V

    return-void

    :cond_198
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    float-to-int v2, v0

    float-to-int v3, v1

    invoke-virtual {p0, v2, v3}, Lz0/c;->h(II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0, v1, p1}, Lz0/c;->n(FFI)V

    invoke-virtual {p0, p1, v2}, Lz0/c;->s(ILandroid/view/View;)Z

    iget-object v0, p0, Lz0/c;->h:[I

    aget p1, v0, p1

    return-void
.end method

.method public final l()V
    .registers 7

    iget-object v0, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    iget v2, p0, Lz0/c;->m:F

    invoke-virtual {v0, v1, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    iget-object v0, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    iget v1, p0, Lz0/c;->c:I

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Lz0/c;->n:F

    const/4 v4, 0x0

    cmpg-float v5, v1, v3

    if-gez v5, :cond_1e

    const/4 v0, 0x0

    goto :goto_29

    :cond_1e
    cmpl-float v1, v1, v2

    if-lez v1, :cond_29

    cmpl-float v0, v0, v4

    if-lez v0, :cond_28

    move v0, v2

    goto :goto_29

    :cond_28
    neg-float v0, v2

    :cond_29
    :goto_29
    iget-object v1, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    iget v5, p0, Lz0/c;->c:I

    invoke-virtual {v1, v5}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v3, v5, v3

    if-gez v3, :cond_3b

    const/4 v2, 0x0

    goto :goto_47

    :cond_3b
    cmpl-float v3, v5, v2

    if-lez v3, :cond_46

    cmpl-float v1, v1, v4

    if-lez v1, :cond_44

    goto :goto_47

    :cond_44
    neg-float v2, v2

    goto :goto_47

    :cond_46
    move v2, v1

    :goto_47
    const/4 v1, 0x1

    iput-boolean v1, p0, Lz0/c;->s:Z

    iget-object v3, p0, Lz0/c;->q:Lz0/c$c;

    iget-object v4, p0, Lz0/c;->r:Landroid/view/View;

    invoke-virtual {v3, v4, v0, v2}, Lz0/c$c;->h(Landroid/view/View;FF)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lz0/c;->s:Z

    iget v2, p0, Lz0/c;->a:I

    if-ne v2, v1, :cond_5b

    invoke-virtual {p0, v0}, Lz0/c;->p(I)V

    :cond_5b
    return-void
.end method

.method public final m(FFI)V
    .registers 5

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lz0/c;->c(FFII)Z

    const/4 v0, 0x4

    invoke-virtual {p0, p2, p1, p3, v0}, Lz0/c;->c(FFII)Z

    const/4 v0, 0x2

    invoke-virtual {p0, p1, p2, p3, v0}, Lz0/c;->c(FFII)Z

    const/16 v0, 0x8

    invoke-virtual {p0, p2, p1, p3, v0}, Lz0/c;->c(FFII)Z

    return-void
.end method

.method public final n(FFI)V
    .registers 14

    iget-object v0, p0, Lz0/c;->d:[F

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    array-length v2, v0

    if-gt v2, p3, :cond_50

    :cond_8
    add-int/lit8 v2, p3, 0x1

    new-array v3, v2, [F

    new-array v4, v2, [F

    new-array v5, v2, [F

    new-array v6, v2, [F

    new-array v7, v2, [I

    new-array v8, v2, [I

    new-array v2, v2, [I

    if-eqz v0, :cond_42

    array-length v9, v0

    invoke-static {v0, v1, v3, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lz0/c;->e:[F

    array-length v9, v0

    invoke-static {v0, v1, v4, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lz0/c;->f:[F

    array-length v9, v0

    invoke-static {v0, v1, v5, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lz0/c;->g:[F

    array-length v9, v0

    invoke-static {v0, v1, v6, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lz0/c;->h:[I

    array-length v9, v0

    invoke-static {v0, v1, v7, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lz0/c;->i:[I

    array-length v9, v0

    invoke-static {v0, v1, v8, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lz0/c;->j:[I

    array-length v9, v0

    invoke-static {v0, v1, v2, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_42
    iput-object v3, p0, Lz0/c;->d:[F

    iput-object v4, p0, Lz0/c;->e:[F

    iput-object v5, p0, Lz0/c;->f:[F

    iput-object v6, p0, Lz0/c;->g:[F

    iput-object v7, p0, Lz0/c;->h:[I

    iput-object v8, p0, Lz0/c;->i:[I

    iput-object v2, p0, Lz0/c;->j:[I

    :cond_50
    iget-object v0, p0, Lz0/c;->d:[F

    iget-object v2, p0, Lz0/c;->f:[F

    aput p1, v2, p3

    aput p1, v0, p3

    iget-object v0, p0, Lz0/c;->e:[F

    iget-object v2, p0, Lz0/c;->g:[F

    aput p2, v2, p3

    aput p2, v0, p3

    iget-object v0, p0, Lz0/c;->h:[I

    float-to-int p1, p1

    float-to-int p2, p2

    iget-object v2, p0, Lz0/c;->t:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    iget v4, p0, Lz0/c;->o:I

    add-int/2addr v3, v4

    const/4 v4, 0x1

    if-ge p1, v3, :cond_71

    const/4 v1, 0x1

    :cond_71
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    iget v5, p0, Lz0/c;->o:I

    add-int/2addr v3, v5

    if-ge p2, v3, :cond_7c

    or-int/lit8 v1, v1, 0x4

    :cond_7c
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v3

    iget v5, p0, Lz0/c;->o:I

    sub-int/2addr v3, v5

    if-le p1, v3, :cond_87

    or-int/lit8 v1, v1, 0x2

    :cond_87
    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result p1

    iget v2, p0, Lz0/c;->o:I

    sub-int/2addr p1, v2

    if-le p2, p1, :cond_92

    or-int/lit8 v1, v1, 0x8

    :cond_92
    aput v1, v0, p3

    iget p1, p0, Lz0/c;->k:I

    shl-int p2, v4, p3

    or-int/2addr p1, p2

    iput p1, p0, Lz0/c;->k:I

    return-void
.end method

.method public final o(Landroid/view/MotionEvent;)V
    .registers 8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_25

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    invoke-virtual {p0, v2}, Lz0/c;->j(I)Z

    move-result v3

    if-nez v3, :cond_12

    goto :goto_22

    :cond_12
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    iget-object v5, p0, Lz0/c;->f:[F

    aput v3, v5, v2

    iget-object v3, p0, Lz0/c;->g:[F

    aput v4, v3, v2

    :goto_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_25
    return-void
.end method

.method public final p(I)V
    .registers 4

    iget-object v0, p0, Lz0/c;->t:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iget-object v1, p0, Lz0/c;->u:Lz0/c$b;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget v0, p0, Lz0/c;->a:I

    if-eq v0, p1, :cond_19

    iput p1, p0, Lz0/c;->a:I

    iget-object v0, p0, Lz0/c;->q:Lz0/c$c;

    invoke-virtual {v0, p1}, Lz0/c$c;->f(I)V

    iget p1, p0, Lz0/c;->a:I

    if-nez p1, :cond_19

    const/4 p1, 0x0

    iput-object p1, p0, Lz0/c;->r:Landroid/view/View;

    :cond_19
    return-void
.end method

.method public final q(II)Z
    .registers 6

    iget-boolean v0, p0, Lz0/c;->s:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    iget v1, p0, Lz0/c;->c:I

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    float-to-int v0, v0

    iget-object v1, p0, Lz0/c;->l:Landroid/view/VelocityTracker;

    iget v2, p0, Lz0/c;->c:I

    invoke-virtual {v1, v2}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, p1, p2, v0, v1}, Lz0/c;->i(IIII)Z

    move-result p1

    return p1

    :cond_1b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot settleCapturedViewAt outside of a call to Callback#onViewReleased"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final r(Landroid/view/MotionEvent;)Z
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    if-nez v2, :cond_11

    invoke-virtual {v0}, Lz0/c;->a()V

    :cond_11
    iget-object v4, v0, Lz0/c;->l:Landroid/view/VelocityTracker;

    if-nez v4, :cond_1b

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v4

    iput-object v4, v0, Lz0/c;->l:Landroid/view/VelocityTracker;

    :cond_1b
    iget-object v4, v0, Lz0/c;->l:Landroid/view/VelocityTracker;

    invoke-virtual {v4, v1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_f1

    if-eq v2, v6, :cond_ed

    if-eq v2, v4, :cond_67

    const/4 v7, 0x3

    if-eq v2, v7, :cond_ed

    const/4 v7, 0x5

    if-eq v2, v7, :cond_3d

    const/4 v4, 0x6

    if-eq v2, v4, :cond_34

    goto/16 :goto_115

    :cond_34
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lz0/c;->e(I)V

    goto/16 :goto_115

    :cond_3d
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    invoke-virtual {v0, v7, v1, v2}, Lz0/c;->n(FFI)V

    iget v3, v0, Lz0/c;->a:I

    if-nez v3, :cond_56

    iget-object v1, v0, Lz0/c;->h:[I

    aget v1, v1, v2

    goto/16 :goto_115

    :cond_56
    if-ne v3, v4, :cond_115

    float-to-int v3, v7

    float-to-int v1, v1

    invoke-virtual {v0, v3, v1}, Lz0/c;->h(II)Landroid/view/View;

    move-result-object v1

    iget-object v3, v0, Lz0/c;->r:Landroid/view/View;

    if-ne v1, v3, :cond_115

    invoke-virtual {v0, v2, v1}, Lz0/c;->s(ILandroid/view/View;)Z

    goto/16 :goto_115

    :cond_67
    iget-object v2, v0, Lz0/c;->d:[F

    if-eqz v2, :cond_115

    iget-object v2, v0, Lz0/c;->e:[F

    if-nez v2, :cond_71

    goto/16 :goto_115

    :cond_71
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    const/4 v3, 0x0

    :goto_76
    if-ge v3, v2, :cond_e9

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    invoke-virtual {v0, v4}, Lz0/c;->j(I)Z

    move-result v7

    if-nez v7, :cond_83

    goto :goto_e6

    :cond_83
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    iget-object v9, v0, Lz0/c;->d:[F

    aget v9, v9, v4

    sub-float v9, v7, v9

    iget-object v10, v0, Lz0/c;->e:[F

    aget v10, v10, v4

    sub-float v10, v8, v10

    float-to-int v7, v7

    float-to-int v8, v8

    invoke-virtual {v0, v7, v8}, Lz0/c;->h(II)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_a7

    invoke-virtual {v0, v7, v9, v10}, Lz0/c;->d(Landroid/view/View;FF)Z

    move-result v8

    if-eqz v8, :cond_a7

    const/4 v8, 0x1

    goto :goto_a8

    :cond_a7
    const/4 v8, 0x0

    :goto_a8
    if-eqz v8, :cond_d5

    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v11

    float-to-int v12, v9

    add-int/2addr v12, v11

    iget-object v13, v0, Lz0/c;->q:Lz0/c$c;

    invoke-virtual {v13, v12, v7}, Lz0/c$c;->a(ILandroid/view/View;)I

    move-result v12

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v14

    float-to-int v15, v10

    add-int/2addr v15, v14

    invoke-virtual {v13, v15, v7}, Lz0/c$c;->b(ILandroid/view/View;)I

    move-result v15

    invoke-virtual {v13, v7}, Lz0/c$c;->c(Landroid/view/View;)I

    move-result v16

    invoke-virtual {v13}, Lz0/c$c;->d()I

    move-result v13

    if-eqz v16, :cond_ce

    if-lez v16, :cond_d5

    if-ne v12, v11, :cond_d5

    :cond_ce
    if-eqz v13, :cond_e9

    if-lez v13, :cond_d5

    if-ne v15, v14, :cond_d5

    goto :goto_e9

    :cond_d5
    invoke-virtual {v0, v9, v10, v4}, Lz0/c;->m(FFI)V

    iget v9, v0, Lz0/c;->a:I

    if-ne v9, v6, :cond_dd

    goto :goto_e9

    :cond_dd
    if-eqz v8, :cond_e6

    invoke-virtual {v0, v4, v7}, Lz0/c;->s(ILandroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_e6

    goto :goto_e9

    :cond_e6
    :goto_e6
    add-int/lit8 v3, v3, 0x1

    goto :goto_76

    :cond_e9
    :goto_e9
    invoke-virtual/range {p0 .. p1}, Lz0/c;->o(Landroid/view/MotionEvent;)V

    goto :goto_115

    :cond_ed
    invoke-virtual {v0}, Lz0/c;->a()V

    goto :goto_115

    :cond_f1
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v5}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v1}, Lz0/c;->n(FFI)V

    float-to-int v2, v2

    float-to-int v3, v3

    invoke-virtual {v0, v2, v3}, Lz0/c;->h(II)Landroid/view/View;

    move-result-object v2

    iget-object v3, v0, Lz0/c;->r:Landroid/view/View;

    if-ne v2, v3, :cond_111

    iget v3, v0, Lz0/c;->a:I

    if-ne v3, v4, :cond_111

    invoke-virtual {v0, v1, v2}, Lz0/c;->s(ILandroid/view/View;)Z

    :cond_111
    iget-object v2, v0, Lz0/c;->h:[I

    aget v1, v2, v1

    :cond_115
    :goto_115
    iget v1, v0, Lz0/c;->a:I

    if-ne v1, v6, :cond_11a

    return v6

    :cond_11a
    return v5
.end method

.method public final s(ILandroid/view/View;)Z
    .registers 5

    iget-object v0, p0, Lz0/c;->r:Landroid/view/View;

    const/4 v1, 0x1

    if-ne p2, v0, :cond_a

    iget v0, p0, Lz0/c;->c:I

    if-ne v0, p1, :cond_a

    return v1

    :cond_a
    if-eqz p2, :cond_1a

    iget-object v0, p0, Lz0/c;->q:Lz0/c$c;

    invoke-virtual {v0, p1, p2}, Lz0/c$c;->i(ILandroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iput p1, p0, Lz0/c;->c:I

    invoke-virtual {p0, p1, p2}, Lz0/c;->b(ILandroid/view/View;)V

    return v1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

###### Class z0.c.a (z0.c$a)
.class public final Lz0/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final getInterpolation(F)F
    .registers 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    mul-float v1, p1, p1

    mul-float v1, v1, p1

    mul-float v1, v1, p1

    mul-float v1, v1, p1

    add-float/2addr v1, v0

    return v1
.end method

###### Class z0.c.b (z0.c$b)
.class public final Lz0/c$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lz0/c;


# direct methods
.method public constructor <init>(Lz0/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz0/c$b;->a:Lz0/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lz0/c$b;->a:Lz0/c;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lz0/c;->p(I)V

    return-void
.end method

###### Class z0.c.AbstractC0401c (z0.c$c)
.class public abstract Lz0/c$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation


# virtual methods
.method public abstract a(ILandroid/view/View;)I
.end method

.method public abstract b(ILandroid/view/View;)I
.end method

.method public c(Landroid/view/View;)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public d()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public e(ILandroid/view/View;)V
    .registers 3

    return-void
.end method

.method public abstract f(I)V
.end method

.method public abstract g(Landroid/view/View;II)V
.end method

.method public abstract h(Landroid/view/View;FF)V
.end method

.method public abstract i(ILandroid/view/View;)Z
.end method
