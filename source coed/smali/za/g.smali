###### Class za.g (za.g)
.class public final Lza/g;
.super Landroidx/recyclerview/widget/p;


# instance fields
.field public final f:I

.field public final g:F

.field public h:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroidx/recyclerview/widget/a0;-><init>()V

    const/16 v0, 0x1f4

    iput v0, p0, Lza/g;->f:I

    const/high16 v0, 0x42c80000    # 100.0f

    iput v0, p0, Lza/g;->g:F

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView;)V
    .registers 3

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/a0;->a(Landroidx/recyclerview/widget/RecyclerView;)V

    instance-of v0, p1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v0, :cond_c

    check-cast p1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iput-object p1, p0, Lza/g;->h:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void

    :cond_c
    const/4 v0, 0x0

    iput-object v0, p0, Lza/g;->h:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-nez p1, :cond_12

    return-void

    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Only DpadRecyclerView can be used with DpadSnapHelper"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Landroidx/recyclerview/widget/RecyclerView$o;Landroid/view/View;)[I
    .registers 8

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput v1, v0, v1

    const/4 v2, 0x1

    aput v1, v0, v2

    instance-of v3, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-nez v3, :cond_e

    return-object v0

    :cond_e
    check-cast p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v3, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->t:Lbb/b;

    invoke-virtual {v3, p2}, Lbb/b;->b(Landroid/view/View;)I

    move-result v3

    iget-object v4, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Ldb/b;->b(Landroid/view/View;)I

    move-result p2

    const/4 v4, -0x1

    if-ne p2, v4, :cond_23

    goto :goto_28

    :cond_23
    iget-object v4, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    invoke-virtual {v4, p2, v1, v2}, Lhb/b;->c(IIZ)V

    :goto_28
    iget-object p1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    invoke-virtual {p1}, Lab/c;->a()Z

    move-result p1

    if-eqz p1, :cond_33

    aput v3, v0, v1

    return-object v0

    :cond_33
    aput v3, v0, v2

    return-object v0
.end method

.method public final c(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/RecyclerView$y;
    .registers 4

    iget-object v0, p0, Lza/g;->h:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-nez v0, :cond_5

    goto :goto_9

    :cond_5
    instance-of v1, p1, Landroidx/recyclerview/widget/RecyclerView$y$b;

    if-nez v1, :cond_b

    :goto_9
    const/4 p1, 0x0

    return-object p1

    :cond_b
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lza/g$a;

    invoke-direct {v1, p0, p1, v0}, Lza/g$a;-><init>(Lza/g;Landroidx/recyclerview/widget/RecyclerView$o;Landroid/content/Context;)V

    return-object v1
.end method

.method public final d(Landroidx/recyclerview/widget/RecyclerView$o;)Landroid/view/View;
    .registers 10

    instance-of v0, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    move-object v0, p1

    check-cast v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v2

    const v3, 0x7fffffff

    const/4 v4, 0x0

    :goto_11
    if-ge v4, v2, :cond_31

    invoke-virtual {p1, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_1a

    goto :goto_2e

    :cond_1a
    iget-object v6, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->t:Lbb/b;

    invoke-virtual {v6, v5}, Lbb/b;->b(Landroid/view/View;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-ge v6, v3, :cond_2e

    invoke-virtual {v5}, Landroid/view/View;->hasFocusable()Z

    move-result v7

    if-eqz v7, :cond_2e

    move-object v1, v5

    move v3, v6

    :cond_2e
    :goto_2e
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_31
    return-object v1
.end method

###### Class za.g.a (za.g$a)
.class public final Lza/g$a;
.super Landroidx/recyclerview/widget/o;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic q:Lza/g;

.field public final synthetic r:Landroidx/recyclerview/widget/RecyclerView$o;


# direct methods
.method public constructor <init>(Lza/g;Landroidx/recyclerview/widget/RecyclerView$o;Landroid/content/Context;)V
    .registers 4

    iput-object p1, p0, Lza/g$a;->q:Lza/g;

    iput-object p2, p0, Lza/g$a;->r:Landroidx/recyclerview/widget/RecyclerView$o;

    invoke-direct {p0, p3}, Landroidx/recyclerview/widget/o;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final e(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$y$a;)V
    .registers 8

    iget-object v0, p0, Lza/g$a;->q:Lza/g;

    iget-object v1, p0, Lza/g$a;->r:Landroidx/recyclerview/widget/RecyclerView$o;

    invoke-virtual {v0, v1, p1}, Lza/g;->b(Landroidx/recyclerview/widget/RecyclerView$o;Landroid/view/View;)[I

    move-result-object p1

    const/4 v0, 0x0

    aget v0, p1, v0

    const/4 v1, 0x1

    aget p1, p1, v1

    int-to-double v1, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    int-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/o;->k(I)I

    move-result v1

    if-lez v1, :cond_28

    iget-object v2, p0, Landroidx/recyclerview/widget/o;->j:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p2, v0, p1, v1, v2}, Landroidx/recyclerview/widget/RecyclerView$y$a;->b(IIILandroid/view/animation/Interpolator;)V

    :cond_28
    return-void
.end method

.method public final j(Landroid/util/DisplayMetrics;)F
    .registers 3

    iget-object v0, p0, Lza/g$a;->q:Lza/g;

    iget v0, v0, Lza/g;->g:F

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    div-float/2addr v0, p1

    return v0
.end method

.method public final l(I)I
    .registers 6

    iget-object v0, p0, Lza/g$a;->q:Lza/g;

    iget v0, v0, Lza/g;->f:I

    int-to-double v0, v0

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/o;->l(I)I

    move-result p1

    int-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    double-to-int p1, v0

    return p1
.end method
