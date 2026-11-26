###### Class androidx.recyclerview.widget.u (androidx.recyclerview.widget.u)
.class public final Landroidx/recyclerview/widget/u;
.super Landroidx/recyclerview/widget/a0;


# instance fields
.field public d:Landroidx/recyclerview/widget/s;

.field public e:Landroidx/recyclerview/widget/r;


# direct methods
.method public static g(Landroid/view/View;Landroidx/recyclerview/widget/t;)I
    .registers 3

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v0

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    add-int/2addr p0, v0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t;->k()I

    move-result v0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t;->l()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    add-int/2addr p1, v0

    sub-int/2addr p0, p1

    return p0
.end method

.method public static h(Landroidx/recyclerview/widget/RecyclerView$o;Landroidx/recyclerview/widget/t;)Landroid/view/View;
    .registers 10

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    invoke-virtual {p1}, Landroidx/recyclerview/widget/t;->k()I

    move-result v2

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t;->l()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v2

    const v2, 0x7fffffff

    const/4 v4, 0x0

    :goto_17
    if-ge v4, v0, :cond_34

    invoke-virtual {p0, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v6

    invoke-virtual {p1, v5}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v7, v6

    sub-int/2addr v7, v3

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-ge v6, v2, :cond_31

    move-object v1, v5

    move v2, v6

    :cond_31
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    :cond_34
    return-object v1
.end method


# virtual methods
.method public final b(Landroidx/recyclerview/widget/RecyclerView$o;Landroid/view/View;)[I
    .registers 7

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->e()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_15

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/u;->i(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/t;

    move-result-object v1

    invoke-static {p2, v1}, Landroidx/recyclerview/widget/u;->g(Landroid/view/View;Landroidx/recyclerview/widget/t;)I

    move-result v1

    aput v1, v0, v2

    goto :goto_17

    :cond_15
    aput v2, v0, v2

    :goto_17
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->f()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_29

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/u;->j(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/t;

    move-result-object p1

    invoke-static {p2, p1}, Landroidx/recyclerview/widget/u;->g(Landroid/view/View;Landroidx/recyclerview/widget/t;)I

    move-result p1

    aput p1, v0, v3

    return-object v0

    :cond_29
    aput v2, v0, v3

    return-object v0
.end method

.method public final c(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/RecyclerView$y;
    .registers 3

    instance-of p1, p1, Landroidx/recyclerview/widget/RecyclerView$y$b;

    if-nez p1, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    new-instance p1, Landroidx/recyclerview/widget/u$a;

    iget-object v0, p0, Landroidx/recyclerview/widget/a0;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Landroidx/recyclerview/widget/u$a;-><init>(Landroidx/recyclerview/widget/u;Landroid/content/Context;)V

    return-object p1
.end method

.method public final d(Landroidx/recyclerview/widget/RecyclerView$o;)Landroid/view/View;
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->f()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/u;->j(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/t;

    move-result-object v0

    invoke-static {p1, v0}, Landroidx/recyclerview/widget/u;->h(Landroidx/recyclerview/widget/RecyclerView$o;Landroidx/recyclerview/widget/t;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_f
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->e()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/u;->i(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/t;

    move-result-object v0

    invoke-static {p1, v0}, Landroidx/recyclerview/widget/u;->h(Landroidx/recyclerview/widget/RecyclerView$o;Landroidx/recyclerview/widget/t;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method public final e(Landroidx/recyclerview/widget/RecyclerView$o;II)I
    .registers 16
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_9

    goto/16 :goto_a7

    :cond_9
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->f()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_15

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/u;->j(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/t;

    move-result-object v2

    goto :goto_21

    :cond_15
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->e()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/u;->i(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/t;

    move-result-object v2

    goto :goto_21

    :cond_20
    move-object v2, v3

    :goto_21
    if-nez v2, :cond_25

    goto/16 :goto_a7

    :cond_25
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v4

    const/4 v5, 0x0

    const/high16 v6, -0x80000000

    const v7, 0x7fffffff

    move-object v6, v3

    const/high16 v7, -0x80000000

    const v8, 0x7fffffff

    const/4 v9, 0x0

    :goto_36
    if-ge v9, v4, :cond_52

    invoke-virtual {p1, v9}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v10

    if-nez v10, :cond_3f

    goto :goto_4f

    :cond_3f
    invoke-static {v10, v2}, Landroidx/recyclerview/widget/u;->g(Landroid/view/View;Landroidx/recyclerview/widget/t;)I

    move-result v11

    if-gtz v11, :cond_49

    if-le v11, v7, :cond_49

    move-object v6, v10

    move v7, v11

    :cond_49
    if-ltz v11, :cond_4f

    if-ge v11, v8, :cond_4f

    move-object v3, v10

    move v8, v11

    :cond_4f
    :goto_4f
    add-int/lit8 v9, v9, 0x1

    goto :goto_36

    :cond_52
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->e()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_5f

    if-lez p2, :cond_5d

    :goto_5b
    const/4 p2, 0x1

    goto :goto_62

    :cond_5d
    const/4 p2, 0x0

    goto :goto_62

    :cond_5f
    if-lez p3, :cond_5d

    goto :goto_5b

    :goto_62
    if-eqz p2, :cond_6b

    if-eqz v3, :cond_6b

    invoke-static {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p1

    return p1

    :cond_6b
    if-nez p2, :cond_74

    if-eqz v6, :cond_74

    invoke-static {v6}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p1

    return p1

    :cond_74
    if-eqz p2, :cond_77

    move-object v3, v6

    :cond_77
    if-nez v3, :cond_7a

    goto :goto_a7

    :cond_7a
    invoke-static {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p3

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v2

    instance-of v3, p1, Landroidx/recyclerview/widget/RecyclerView$y$b;

    if-eqz v3, :cond_9d

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$y$b;

    sub-int/2addr v2, v4

    invoke-interface {p1, v2}, Landroidx/recyclerview/widget/RecyclerView$y$b;->a(I)Landroid/graphics/PointF;

    move-result-object p1

    if-eqz p1, :cond_9d

    iget v2, p1, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_9c

    iget p1, p1, Landroid/graphics/PointF;->y:F

    cmpg-float p1, p1, v3

    if-gez p1, :cond_9d

    :cond_9c
    const/4 v5, 0x1

    :cond_9d
    if-ne v5, p2, :cond_a0

    const/4 v4, -0x1

    :cond_a0
    add-int/2addr p3, v4

    if-ltz p3, :cond_a7

    if-lt p3, v0, :cond_a6

    goto :goto_a7

    :cond_a6
    return p3

    :cond_a7
    :goto_a7
    return v1
.end method

.method public final i(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/t;
    .registers 3

    iget-object v0, p0, Landroidx/recyclerview/widget/u;->e:Landroidx/recyclerview/widget/r;

    if-eqz v0, :cond_8

    iget-object v0, v0, Landroidx/recyclerview/widget/t;->a:Landroidx/recyclerview/widget/RecyclerView$o;

    if-eq v0, p1, :cond_f

    :cond_8
    new-instance v0, Landroidx/recyclerview/widget/r;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/t;-><init>(Landroidx/recyclerview/widget/RecyclerView$o;)V

    iput-object v0, p0, Landroidx/recyclerview/widget/u;->e:Landroidx/recyclerview/widget/r;

    :cond_f
    iget-object p1, p0, Landroidx/recyclerview/widget/u;->e:Landroidx/recyclerview/widget/r;

    return-object p1
.end method

.method public final j(Landroidx/recyclerview/widget/RecyclerView$o;)Landroidx/recyclerview/widget/t;
    .registers 3

    iget-object v0, p0, Landroidx/recyclerview/widget/u;->d:Landroidx/recyclerview/widget/s;

    if-eqz v0, :cond_8

    iget-object v0, v0, Landroidx/recyclerview/widget/t;->a:Landroidx/recyclerview/widget/RecyclerView$o;

    if-eq v0, p1, :cond_f

    :cond_8
    new-instance v0, Landroidx/recyclerview/widget/s;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/t;-><init>(Landroidx/recyclerview/widget/RecyclerView$o;)V

    iput-object v0, p0, Landroidx/recyclerview/widget/u;->d:Landroidx/recyclerview/widget/s;

    :cond_f
    iget-object p1, p0, Landroidx/recyclerview/widget/u;->d:Landroidx/recyclerview/widget/s;

    return-object p1
.end method

###### Class androidx.recyclerview.widget.u.a (androidx.recyclerview.widget.u$a)
.class public final Landroidx/recyclerview/widget/u$a;
.super Landroidx/recyclerview/widget/o;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic q:Landroidx/recyclerview/widget/u;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/u;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Landroidx/recyclerview/widget/u$a;->q:Landroidx/recyclerview/widget/u;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/o;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final e(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$y$a;)V
    .registers 6

    iget-object v0, p0, Landroidx/recyclerview/widget/u$a;->q:Landroidx/recyclerview/widget/u;

    iget-object v1, v0, Landroidx/recyclerview/widget/a0;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroidx/recyclerview/widget/u;->b(Landroidx/recyclerview/widget/RecyclerView$o;Landroid/view/View;)[I

    move-result-object p1

    const/4 v0, 0x0

    aget v0, p1, v0

    const/4 v1, 0x1

    aget p1, p1, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/o;->k(I)I

    move-result v1

    if-lez v1, :cond_29

    iget-object v2, p0, Landroidx/recyclerview/widget/o;->j:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p2, v0, p1, v1, v2}, Landroidx/recyclerview/widget/RecyclerView$y$a;->b(IIILandroid/view/animation/Interpolator;)V

    :cond_29
    return-void
.end method

.method public final j(Landroid/util/DisplayMetrics;)F
    .registers 3

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr v0, p1

    return v0
.end method

.method public final l(I)I
    .registers 3

    const/16 v0, 0x64

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/o;->l(I)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method
