###### Class androidx.recyclerview.widget.p (androidx.recyclerview.widget.p)
.class public Landroidx/recyclerview/widget/p;
.super Landroidx/recyclerview/widget/a0;


# instance fields
.field public d:Landroidx/recyclerview/widget/s;

.field public e:Landroidx/recyclerview/widget/r;


# virtual methods
.method public d(Landroidx/recyclerview/widget/RecyclerView$o;)Landroid/view/View;
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public final e(Landroidx/recyclerview/widget/RecyclerView$o;II)I
    .registers 12

    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView$y$b;

    const/4 v1, -0x1

    if-nez v0, :cond_7

    goto/16 :goto_7c

    :cond_7
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_7c

    :cond_f
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/p;->d(Landroidx/recyclerview/widget/RecyclerView$o;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_16

    goto :goto_7c

    :cond_16
    invoke-static {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v2

    if-ne v2, v1, :cond_1d

    goto :goto_7c

    :cond_1d
    move-object v3, p1

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$y$b;

    add-int/lit8 v4, v0, -0x1

    invoke-interface {v3, v4}, Landroidx/recyclerview/widget/RecyclerView$y$b;->a(I)Landroid/graphics/PointF;

    move-result-object v3

    if-nez v3, :cond_29

    goto :goto_7c

    :cond_29
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->e()Z

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v5, :cond_4e

    iget-object v5, p0, Landroidx/recyclerview/widget/p;->e:Landroidx/recyclerview/widget/r;

    if-eqz v5, :cond_39

    iget-object v5, v5, Landroidx/recyclerview/widget/t;->a:Landroidx/recyclerview/widget/RecyclerView$o;

    if-eq v5, p1, :cond_40

    :cond_39
    new-instance v5, Landroidx/recyclerview/widget/r;

    invoke-direct {v5, p1}, Landroidx/recyclerview/widget/t;-><init>(Landroidx/recyclerview/widget/RecyclerView$o;)V

    iput-object v5, p0, Landroidx/recyclerview/widget/p;->e:Landroidx/recyclerview/widget/r;

    :cond_40
    iget-object v5, p0, Landroidx/recyclerview/widget/p;->e:Landroidx/recyclerview/widget/r;

    invoke-virtual {p0, p1, v5, p2, v7}, Landroidx/recyclerview/widget/p;->g(Landroidx/recyclerview/widget/RecyclerView$o;Landroidx/recyclerview/widget/t;II)I

    move-result p2

    iget v5, v3, Landroid/graphics/PointF;->x:F

    cmpg-float v5, v5, v6

    if-gez v5, :cond_4f

    neg-int p2, p2

    goto :goto_4f

    :cond_4e
    const/4 p2, 0x0

    :cond_4f
    :goto_4f
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->f()Z

    move-result v5

    if-eqz v5, :cond_72

    iget-object v5, p0, Landroidx/recyclerview/widget/p;->d:Landroidx/recyclerview/widget/s;

    if-eqz v5, :cond_5d

    iget-object v5, v5, Landroidx/recyclerview/widget/t;->a:Landroidx/recyclerview/widget/RecyclerView$o;

    if-eq v5, p1, :cond_64

    :cond_5d
    new-instance v5, Landroidx/recyclerview/widget/s;

    invoke-direct {v5, p1}, Landroidx/recyclerview/widget/t;-><init>(Landroidx/recyclerview/widget/RecyclerView$o;)V

    iput-object v5, p0, Landroidx/recyclerview/widget/p;->d:Landroidx/recyclerview/widget/s;

    :cond_64
    iget-object v5, p0, Landroidx/recyclerview/widget/p;->d:Landroidx/recyclerview/widget/s;

    invoke-virtual {p0, p1, v5, v7, p3}, Landroidx/recyclerview/widget/p;->g(Landroidx/recyclerview/widget/RecyclerView$o;Landroidx/recyclerview/widget/t;II)I

    move-result p3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    cmpg-float v3, v3, v6

    if-gez v3, :cond_73

    neg-int p3, p3

    goto :goto_73

    :cond_72
    const/4 p3, 0x0

    :cond_73
    :goto_73
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->f()Z

    move-result p1

    if-eqz p1, :cond_7a

    move p2, p3

    :cond_7a
    if-nez p2, :cond_7d

    :goto_7c
    return v1

    :cond_7d
    add-int/2addr v2, p2

    if-gez v2, :cond_81

    goto :goto_82

    :cond_81
    move v7, v2

    :goto_82
    if-lt v7, v0, :cond_85

    return v4

    :cond_85
    return v7
.end method

.method public final g(Landroidx/recyclerview/widget/RecyclerView$o;Landroidx/recyclerview/widget/t;II)I
    .registers 16

    iget-object v0, p0, Landroidx/recyclerview/widget/a0;->b:Landroid/widget/Scroller;

    const/high16 v7, -0x80000000

    const v8, 0x7fffffff

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v5, -0x80000000

    const v6, 0x7fffffff

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    iget-object p3, p0, Landroidx/recyclerview/widget/a0;->b:Landroid/widget/Scroller;

    invoke-virtual {p3}, Landroid/widget/Scroller;->getFinalX()I

    move-result p3

    iget-object p4, p0, Landroidx/recyclerview/widget/a0;->b:Landroid/widget/Scroller;

    invoke-virtual {p4}, Landroid/widget/Scroller;->getFinalY()I

    move-result p4

    filled-new-array {p3, p4}, [I

    move-result-object p3

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result p4

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez p4, :cond_2e

    goto :goto_7d

    :cond_2e
    const/4 v3, 0x0

    const v4, 0x7fffffff

    const/high16 v5, -0x80000000

    move-object v4, v3

    const v5, 0x7fffffff

    const/high16 v6, -0x80000000

    const/4 v7, 0x0

    :goto_3b
    if-ge v7, p4, :cond_54

    invoke-virtual {p1, v7}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v8

    invoke-static {v8}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_49

    goto :goto_51

    :cond_49
    if-ge v9, v5, :cond_4d

    move-object v3, v8

    move v5, v9

    :cond_4d
    if-le v9, v6, :cond_51

    move-object v4, v8

    move v6, v9

    :cond_51
    :goto_51
    add-int/lit8 v7, v7, 0x1

    goto :goto_3b

    :cond_54
    if-eqz v3, :cond_7d

    if-nez v4, :cond_59

    goto :goto_7d

    :cond_59
    invoke-virtual {p2, v3}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result p1

    invoke-virtual {p2, v4}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result p4

    invoke-static {p1, p4}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p2, v3}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result p4

    invoke-virtual {p2, v4}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result p2

    invoke-static {p4, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    sub-int/2addr p2, p1

    if-nez p2, :cond_75

    goto :goto_7d

    :cond_75
    int-to-float p1, p2

    mul-float p1, p1, v2

    sub-int/2addr v6, v5

    add-int/2addr v6, v1

    int-to-float p2, v6

    div-float v2, p1, p2

    :cond_7d
    :goto_7d
    const/4 p1, 0x0

    cmpg-float p1, v2, p1

    if-gtz p1, :cond_83

    return v0

    :cond_83
    aget p1, p3, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    aget p2, p3, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-le p1, p2, :cond_94

    aget p1, p3, v0

    goto :goto_96

    :cond_94
    aget p1, p3, v1

    :goto_96
    int-to-float p1, p1

    div-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method
