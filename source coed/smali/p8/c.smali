###### Class p8.c (p8.c)
.class public abstract Lp8/c;
.super Lp8/e;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Landroid/view/View;",
        ">",
        "Lp8/e<",
        "TV;>;"
    }
.end annotation


# instance fields
.field public c:Lp8/c$a;

.field public d:Landroid/widget/OverScroller;

.field public e:Z

.field public f:I

.field public g:I

.field public h:I

.field public i:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lp8/e;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lp8/c;->f:I

    iput v0, p0, Lp8/c;->h:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lp8/e;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    iput p1, p0, Lp8/c;->f:I

    iput p1, p0, Lp8/c;->h:I

    return-void
.end method


# virtual methods
.method public final A(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V
    .registers 10

    const/high16 v4, -0x80000000

    const v5, 0x7fffffff

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v5}, Lp8/c;->z(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I

    return-void
.end method

.method public final g(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
            "TV;",
            "Landroid/view/MotionEvent;",
            ")Z"
        }
    .end annotation

    iget v0, p0, Lp8/c;->h:I

    if-gez v0, :cond_12

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lp8/c;->h:I

    :cond_12
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-ne v0, v1, :cond_40

    iget-boolean v0, p0, Lp8/c;->e:Z

    if-eqz v0, :cond_40

    iget v0, p0, Lp8/c;->f:I

    if-ne v0, v3, :cond_25

    goto :goto_8e

    :cond_25
    invoke-virtual {p3, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-ne v0, v3, :cond_2c

    goto :goto_8e

    :cond_2c
    invoke-virtual {p3, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    iget v1, p0, Lp8/c;->g:I

    sub-int v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v5, p0, Lp8/c;->h:I

    if-le v1, v5, :cond_40

    iput v0, p0, Lp8/c;->g:I

    return v2

    :cond_40
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_87

    iput v3, p0, Lp8/c;->f:I

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, p2}, Lp8/c;->v(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_60

    invoke-virtual {p1, p2, v0, v1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->l(Landroid/view/View;II)Z

    move-result p1

    if-eqz p1, :cond_60

    const/4 p1, 0x1

    goto :goto_61

    :cond_60
    const/4 p1, 0x0

    :goto_61
    iput-boolean p1, p0, Lp8/c;->e:Z

    if-eqz p1, :cond_87

    iput v1, p0, Lp8/c;->g:I

    invoke-virtual {p3, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lp8/c;->f:I

    iget-object p1, p0, Lp8/c;->i:Landroid/view/VelocityTracker;

    if-nez p1, :cond_77

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object p1

    iput-object p1, p0, Lp8/c;->i:Landroid/view/VelocityTracker;

    :cond_77
    iget-object p1, p0, Lp8/c;->d:Landroid/widget/OverScroller;

    if-eqz p1, :cond_87

    invoke-virtual {p1}, Landroid/widget/OverScroller;->isFinished()Z

    move-result p1

    if-nez p1, :cond_87

    iget-object p1, p0, Lp8/c;->d:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->abortAnimation()V

    return v2

    :cond_87
    iget-object p1, p0, Lp8/c;->i:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_8e

    invoke-virtual {p1, p3}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_8e
    :goto_8e
    return v4
.end method

.method public final r(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
            "TV;",
            "Landroid/view/MotionEvent;",
            ")Z"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v6, p3

    invoke-virtual {v6}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eq v1, v8, :cond_5b

    const/4 v5, 0x2

    if-eq v1, v5, :cond_34

    const/4 v2, 0x3

    if-eq v1, v2, :cond_bf

    const/4 v2, 0x6

    if-eq v1, v2, :cond_1a

    goto :goto_58

    :cond_1a
    invoke-virtual {v6}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    if-nez v1, :cond_22

    const/4 v1, 0x1

    goto :goto_23

    :cond_22
    const/4 v1, 0x0

    :goto_23
    invoke-virtual {v6, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    iput v2, v0, Lp8/c;->f:I

    invoke-virtual {v6, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lp8/c;->g:I

    goto :goto_58

    :cond_34
    iget v1, v0, Lp8/c;->f:I

    invoke-virtual {v6, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    if-ne v1, v4, :cond_3e

    goto/16 :goto_db

    :cond_3e
    invoke-virtual {v6, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    iget v3, v0, Lp8/c;->g:I

    sub-int/2addr v3, v1

    iput v1, v0, Lp8/c;->g:I

    invoke-virtual {v0, v2}, Lp8/c;->w(Landroid/view/View;)I

    move-result v4

    invoke-virtual {v0}, Lp8/c;->t()I

    move-result v1

    sub-int v3, v1, v3

    const/4 v5, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v5}, Lp8/c;->z(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I

    :goto_58
    const/4 v1, 0x0

    goto/16 :goto_cd

    :cond_5b
    iget-object v1, v0, Lp8/c;->i:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_bf

    invoke-virtual {v1, v6}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    iget-object v1, v0, Lp8/c;->i:Landroid/view/VelocityTracker;

    const/16 v5, 0x3e8

    invoke-virtual {v1, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    iget-object v1, v0, Lp8/c;->i:Landroid/view/VelocityTracker;

    iget v5, v0, Lp8/c;->f:I

    invoke-virtual {v1, v5}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v1

    invoke-virtual {v0, v2}, Lp8/c;->x(Landroid/view/View;)I

    move-result v5

    neg-int v5, v5

    iget-object v9, v0, Lp8/c;->c:Lp8/c$a;

    if-eqz v9, :cond_7f

    invoke-virtual {v2, v9}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iput-object v3, v0, Lp8/c;->c:Lp8/c$a;

    :cond_7f
    iget-object v9, v0, Lp8/c;->d:Landroid/widget/OverScroller;

    if-nez v9, :cond_8e

    new-instance v9, Landroid/widget/OverScroller;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lp8/c;->d:Landroid/widget/OverScroller;

    :cond_8e
    iget-object v9, v0, Lp8/c;->d:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Lp8/e;->s()I

    move-result v11

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/16 v17, 0x0

    move/from16 v16, v5

    invoke-virtual/range {v9 .. v17}, Landroid/widget/OverScroller;->fling(IIIIIIII)V

    iget-object v1, v0, Lp8/c;->d:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v1

    if-eqz v1, :cond_b8

    new-instance v1, Lp8/c$a;

    move-object/from16 v5, p1

    invoke-direct {v1, v0, v5, v2}, Lp8/c$a;-><init>(Lp8/c;Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)V

    iput-object v1, v0, Lp8/c;->c:Lp8/c$a;

    invoke-virtual {v2, v1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_bd

    :cond_b8
    move-object/from16 v5, p1

    invoke-virtual/range {p0 .. p2}, Lp8/c;->y(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)V

    :goto_bd
    const/4 v1, 0x1

    goto :goto_c0

    :cond_bf
    const/4 v1, 0x0

    :goto_c0
    iput-boolean v7, v0, Lp8/c;->e:Z

    iput v4, v0, Lp8/c;->f:I

    iget-object v2, v0, Lp8/c;->i:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_cd

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->recycle()V

    iput-object v3, v0, Lp8/c;->i:Landroid/view/VelocityTracker;

    :cond_cd
    :goto_cd
    iget-object v2, v0, Lp8/c;->i:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_d4

    invoke-virtual {v2, v6}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    :cond_d4
    iget-boolean v2, v0, Lp8/c;->e:Z

    if-nez v2, :cond_dc

    if-eqz v1, :cond_db

    goto :goto_dc

    :cond_db
    :goto_db
    return v7

    :cond_dc
    :goto_dc
    return v8
.end method

.method public v(Landroid/view/View;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public w(Landroid/view/View;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)I"
        }
    .end annotation

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    neg-int p1, p1

    return p1
.end method

.method public x(Landroid/view/View;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)I"
        }
    .end annotation

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    return p1
.end method

.method public y(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
            "TV;)V"
        }
    .end annotation

    return-void
.end method

.method public z(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
            "TV;III)I"
        }
    .end annotation

    invoke-virtual {p0}, Lp8/e;->s()I

    move-result p1

    if-eqz p4, :cond_1c

    if-lt p1, p4, :cond_1c

    if-gt p1, p5, :cond_1c

    invoke-static {p3, p4, p5}, Landroidx/appcompat/widget/i;->h(III)I

    move-result p2

    if-eq p1, p2, :cond_1c

    iget-object p3, p0, Lp8/e;->a:Lp8/f;

    if-eqz p3, :cond_18

    invoke-virtual {p3, p2}, Lp8/f;->b(I)Z

    goto :goto_1a

    :cond_18
    iput p2, p0, Lp8/e;->b:I

    :goto_1a
    sub-int/2addr p1, p2

    return p1

    :cond_1c
    const/4 p1, 0x0

    return p1
.end method

###### Class p8.c.a (p8.c$a)
.class public final Lp8/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final a:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field public final b:Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field

.field public final synthetic c:Lp8/c;


# direct methods
.method public constructor <init>(Lp8/c;Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
            "TV;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp8/c$a;->c:Lp8/c;

    iput-object p2, p0, Lp8/c$a;->a:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object p3, p0, Lp8/c$a;->b:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lp8/c$a;->b:Landroid/view/View;

    if-eqz v0, :cond_22

    iget-object v1, p0, Lp8/c$a;->c:Lp8/c;

    iget-object v2, v1, Lp8/c;->d:Landroid/widget/OverScroller;

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v2

    iget-object v3, p0, Lp8/c$a;->a:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    if-eqz v2, :cond_1f

    iget-object v2, v1, Lp8/c;->d:Landroid/widget/OverScroller;

    invoke-virtual {v2}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v2

    invoke-virtual {v1, v3, v0, v2}, Lp8/c;->A(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V

    invoke-virtual {v0, p0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    :cond_1f
    invoke-virtual {v1, v3, v0}, Lp8/c;->y(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)V

    :cond_22
    return-void
.end method
