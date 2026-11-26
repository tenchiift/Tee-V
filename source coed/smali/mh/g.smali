###### Class mh.g (mh.g)
.class public final Lmh/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$s;


# instance fields
.field public a:Ljava/lang/Integer;

.field public b:F

.field public c:F

.field public d:J

.field public final synthetic e:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lmh/p;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmh/g;->e:Lmh/p;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z
    .registers 16

    iget-object v0, p0, Lmh/g;->e:Lmh/p;

    iget-object v1, v0, Lmh/p;->h:Ljava/util/List;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v4, p1, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/d;->e()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    :goto_14
    if-ltz v4, :cond_50

    iget-object v6, p1, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v6, v4}, Landroidx/recyclerview/widget/d;->d(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getTranslationX()F

    move-result v7

    invoke-virtual {v6}, Landroid/view/View;->getTranslationY()F

    move-result v8

    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v7

    cmpl-float v9, v2, v9

    if-ltz v9, :cond_4d

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v7

    cmpg-float v7, v2, v9

    if-gtz v7, :cond_4d

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v8

    cmpl-float v7, v3, v7

    if-ltz v7, :cond_4d

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v8

    cmpg-float v7, v3, v7

    if-gtz v7, :cond_4d

    goto :goto_51

    :cond_4d
    add-int/lit8 v4, v4, -0x1

    goto :goto_14

    :cond_50
    const/4 v6, 0x0

    :goto_51
    const/4 p1, 0x0

    if-eqz v6, :cond_117

    invoke-static {v6}, Landroidx/recyclerview/widget/RecyclerView;->O(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v2

    const/4 v3, -0x1

    if-eqz v2, :cond_60

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result v2

    goto :goto_61

    :cond_60
    const/4 v2, -0x1

    :goto_61
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-nez v4, :cond_85

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lmh/g;->a:Ljava/lang/Integer;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lmh/g;->b:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Lmh/g;->c:F

    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lmh/g;->d:J

    return p1

    :cond_85
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-ne v4, v5, :cond_117

    iget-object v4, p0, Lmh/g;->a:Ljava/lang/Integer;

    if-nez v4, :cond_91

    goto/16 :goto_10c

    :cond_91
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v2, :cond_10c

    iget v4, p0, Lmh/g;->b:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    sub-float/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v7, 0x42480000    # 50.0f

    cmpg-float v4, v4, v7

    if-gez v4, :cond_10c

    iget v4, p0, Lmh/g;->c:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p2, p2, v7

    if-gez p2, :cond_10c

    sget-object p2, Lag/g0;->c:Lcc/n;

    iget-wide v7, p0, Lmh/g;->d:J

    const/16 p2, 0xc8

    int-to-long v9, p2

    add-long/2addr v7, v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    cmp-long p2, v7, v9

    if-gez p2, :cond_cb

    goto :goto_10c

    :cond_cb
    iget-object p2, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz p2, :cond_e5

    invoke-virtual {p2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v4

    iget-object v4, v4, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v4, v4, Lab/c;->k:Z

    if-nez v4, :cond_e5

    invoke-virtual {p2, v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSelectedPosition(I)V

    invoke-virtual {p2, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothFocusChangesEnabled(Z)V

    invoke-virtual {p2, v5}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setScrollEnabled(Z)V

    invoke-virtual {p2, v5}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothFocusChangesEnabled(Z)V

    :cond_e5
    invoke-virtual {v6}, Landroid/view/View;->isFocused()Z

    move-result p2

    if-nez p2, :cond_10c

    if-ltz v2, :cond_10c

    move-object p2, v1

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    if-ge v2, p2, :cond_10c

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    iget-object v0, v0, Lmh/p;->e:Lpc/l;

    invoke-interface {v0, p2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_10c

    invoke-virtual {v6}, Landroid/view/View;->performClick()Z

    return v5

    :cond_10c
    :goto_10c
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lmh/g;->a:Ljava/lang/Integer;

    const/4 p2, 0x0

    iput p2, p0, Lmh/g;->b:F

    iput p2, p0, Lmh/g;->c:F

    :cond_117
    return p1
.end method

.method public final b(Landroid/view/MotionEvent;)V
    .registers 2

    return-void
.end method
