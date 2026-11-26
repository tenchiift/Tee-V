###### Class com.google.android.material.carousel.CarouselLayoutManager (com.google.android.material.carousel.CarouselLayoutManager)
.class public Lcom/google/android/material/carousel/CarouselLayoutManager;
.super Landroidx/recyclerview/widget/RecyclerView$o;

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$y$b;


# instance fields
.field public A:I

.field public B:I

.field public final C:I

.field public p:I

.field public q:I

.field public r:I

.field public final s:Lcom/google/android/material/carousel/CarouselLayoutManager$a;

.field public final t:Lu8/i;

.field public u:Lcom/google/android/material/carousel/c;

.field public v:Lcom/google/android/material/carousel/b;

.field public w:I

.field public x:Ljava/util/HashMap;

.field public y:Lu8/f;

.field public final z:Landroid/view/View$OnLayoutChangeListener;


# direct methods
.method public constructor <init>()V
    .registers 4

    new-instance v0, Lu8/i;

    invoke-direct {v0}, Lu8/i;-><init>()V

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$o;-><init>()V

    new-instance v1, Lcom/google/android/material/carousel/CarouselLayoutManager$a;

    invoke-direct {v1}, Lcom/google/android/material/carousel/CarouselLayoutManager$a;-><init>()V

    iput-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->s:Lcom/google/android/material/carousel/CarouselLayoutManager$a;

    const/4 v1, 0x0

    iput v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    new-instance v2, Lu8/b;

    invoke-direct {v2, p0}, Lu8/b;-><init>(Lcom/google/android/material/carousel/CarouselLayoutManager;)V

    iput-object v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->z:Landroid/view/View$OnLayoutChangeListener;

    const/4 v2, -0x1

    iput v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->B:I

    iput v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->C:I

    iput-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->t:Lu8/i;

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->h1()V

    invoke-virtual {p0, v1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->j1(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$o;-><init>()V

    new-instance p3, Lcom/google/android/material/carousel/CarouselLayoutManager$a;

    invoke-direct {p3}, Lcom/google/android/material/carousel/CarouselLayoutManager$a;-><init>()V

    iput-object p3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->s:Lcom/google/android/material/carousel/CarouselLayoutManager$a;

    const/4 p3, 0x0

    iput p3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    new-instance p4, Lu8/b;

    invoke-direct {p4, p0}, Lu8/b;-><init>(Lcom/google/android/material/carousel/CarouselLayoutManager;)V

    iput-object p4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->z:Landroid/view/View$OnLayoutChangeListener;

    const/4 p4, -0x1

    iput p4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->B:I

    iput p3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->C:I

    new-instance p4, Lu8/i;

    invoke-direct {p4}, Lu8/i;-><init>()V

    iput-object p4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->t:Lu8/i;

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->h1()V

    if-eqz p2, :cond_3e

    sget-object p4, Ln8/a;->d:[I

    invoke-virtual {p1, p2, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, p3, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->C:I

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->h1()V

    invoke-virtual {p1, p3, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->j1(I)V

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_3e
    return-void
.end method

.method public static b1(Ljava/util/List;FZ)Lcom/google/android/material/carousel/CarouselLayoutManager$b;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/material/carousel/b$b;",
            ">;FZ)",
            "Lcom/google/android/material/carousel/CarouselLayoutManager$b;"
        }
    .end annotation

    const/4 v0, -0x1

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    const v2, -0x800001

    const/4 v3, 0x0

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    const v4, -0x800001

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    :goto_16
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v10

    if-ge v5, v10, :cond_52

    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/google/android/material/carousel/b$b;

    if-eqz p2, :cond_27

    iget v10, v10, Lcom/google/android/material/carousel/b$b;->b:F

    goto :goto_29

    :cond_27
    iget v10, v10, Lcom/google/android/material/carousel/b$b;->a:F

    :goto_29
    sub-float v11, v10, p1

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpg-float v12, v10, p1

    if-gtz v12, :cond_39

    cmpg-float v12, v11, v1

    if-gtz v12, :cond_39

    move v6, v5

    move v1, v11

    :cond_39
    cmpl-float v12, v10, p1

    if-lez v12, :cond_43

    cmpg-float v12, v11, v2

    if-gtz v12, :cond_43

    move v8, v5

    move v2, v11

    :cond_43
    cmpg-float v11, v10, v3

    if-gtz v11, :cond_49

    move v7, v5

    move v3, v10

    :cond_49
    cmpl-float v11, v10, v4

    if-lez v11, :cond_4f

    move v9, v5

    move v4, v10

    :cond_4f
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    :cond_52
    if-ne v6, v0, :cond_55

    move v6, v7

    :cond_55
    if-ne v8, v0, :cond_58

    move v8, v9

    :cond_58
    new-instance p1, Lcom/google/android/material/carousel/CarouselLayoutManager$b;

    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/carousel/b$b;

    invoke-interface {p0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/material/carousel/b$b;

    invoke-direct {p1, p2, p0}, Lcom/google/android/material/carousel/CarouselLayoutManager$b;-><init>(Lcom/google/android/material/carousel/b$b;Lcom/google/android/material/carousel/b$b;)V

    return-object p1
.end method


# virtual methods
.method public final A(Landroid/graphics/Rect;Landroid/view/View;)V
    .registers 7

    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$o;->A(Landroid/graphics/Rect;Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    int-to-float p2, p2

    :cond_13
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget-object v0, v0, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    const/4 v1, 0x1

    invoke-static {v0, p2, v1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->b1(Ljava/util/List;FZ)Lcom/google/android/material/carousel/CarouselLayoutManager$b;

    move-result-object v0

    iget-object v1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->a:Lcom/google/android/material/carousel/b$b;

    iget v2, v1, Lcom/google/android/material/carousel/b$b;->d:F

    iget-object v0, v0, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->b:Lcom/google/android/material/carousel/b$b;

    iget v3, v0, Lcom/google/android/material/carousel/b$b;->d:F

    iget v1, v1, Lcom/google/android/material/carousel/b$b;->b:F

    iget v0, v0, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-static {v2, v3, v1, v0, p2}, Lo8/a;->b(FFFFF)F

    move-result p2

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    const/4 v1, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v0, :cond_3d

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, p2

    div-float/2addr v0, v2

    goto :goto_3e

    :cond_3d
    const/4 v0, 0x0

    :goto_3e
    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v3

    if-eqz v3, :cond_45

    goto :goto_4c

    :cond_45
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, p2

    div-float/2addr v1, v2

    :goto_4c
    iget p2, p1, Landroid/graphics/Rect;->left:I

    int-to-float p2, p2

    add-float/2addr p2, v0

    float-to-int p2, p2

    iget v2, p1, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    add-float/2addr v2, v1

    float-to-int v2, v2

    iget v3, p1, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    sub-float/2addr v3, v0

    float-to-int v0, v3

    iget v3, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    sub-float/2addr v3, v1

    float-to-int v1, v3

    invoke-virtual {p1, p2, v2, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public final B0(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 5

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->i1(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public final C0(I)V
    .registers 4

    iput p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->B:I

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p0, p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Y0(I)Lcom/google/android/material/carousel/b;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Z0(ILcom/google/android/material/carousel/b;)I

    move-result v0

    iput v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p1, v1, v0}, Landroidx/appcompat/widget/i;->h(III)I

    move-result p1

    iput p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    iget-object p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    invoke-virtual {p0, p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->l1(Lcom/google/android/material/carousel/c;)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    return-void
.end method

.method public final D0(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 5

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->f()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->i1(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public final M0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .registers 4

    new-instance v0, Lu8/c;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lu8/c;-><init>(Lcom/google/android/material/carousel/CarouselLayoutManager;Landroid/content/Context;)V

    iput p2, v0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->N0(Landroidx/recyclerview/widget/RecyclerView$y;)V

    return-void
.end method

.method public final P0(FF)F
    .registers 4

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v0

    if-eqz v0, :cond_8

    sub-float/2addr p1, p2

    return p1

    :cond_8
    add-float/2addr p1, p2

    return p1
.end method

.method public final Q()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final Q0(Landroidx/recyclerview/widget/RecyclerView$v;II)V
    .registers 9

    if-ltz p2, :cond_44

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    if-lt p2, v0, :cond_9

    goto :goto_44

    :cond_9
    invoke-virtual {p0, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->U0(I)F

    move-result v0

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView$v;->d(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->V(Landroid/view/View;)V

    iget-object p2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget p2, p2, Lcom/google/android/material/carousel/b;->a:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    invoke-virtual {p0, v0, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->P0(FF)F

    move-result p2

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget-object v0, v0, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    const/4 v2, 0x0

    invoke-static {v0, p2, v2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->b1(Ljava/util/List;FZ)Lcom/google/android/material/carousel/CarouselLayoutManager$b;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->T0(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)F

    move-result v3

    iget-object v4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v4, v4, Lcom/google/android/material/carousel/b;->a:F

    div-float/2addr v4, v1

    invoke-virtual {p0, p1, p3, v2}, Landroidx/recyclerview/widget/RecyclerView$o;->b(Landroid/view/View;IZ)V

    invoke-virtual {p0, p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->V(Landroid/view/View;)V

    sub-float p3, v3, v4

    float-to-int p3, p3

    add-float/2addr v3, v4

    float-to-int v1, v3

    iget-object v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v2, p1, p3, v1}, Lu8/f;->h(Landroid/view/View;II)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->k1(Landroid/view/View;FLcom/google/android/material/carousel/CarouselLayoutManager$b;)V

    :cond_44
    :goto_44
    return-void
.end method

.method public final R0(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 12

    invoke-virtual {p0, p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->U0(I)F

    move-result v0

    :goto_4
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v1

    if-ge p1, v1, :cond_58

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v1, v1, Lcom/google/android/material/carousel/b;->a:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->P0(FF)F

    move-result v1

    iget-object v3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget-object v3, v3, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    const/4 v4, 0x0

    invoke-static {v3, v1, v4}, Lcom/google/android/material/carousel/CarouselLayoutManager;->b1(Ljava/util/List;FZ)Lcom/google/android/material/carousel/CarouselLayoutManager$b;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->T0(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)F

    move-result v5

    invoke-virtual {p0, v5, v3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->e1(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)Z

    move-result v6

    if-eqz v6, :cond_29

    goto :goto_58

    :cond_29
    iget-object v6, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v6, v6, Lcom/google/android/material/carousel/b;->a:F

    invoke-virtual {p0, v0, v6}, Lcom/google/android/material/carousel/CarouselLayoutManager;->P0(FF)F

    move-result v0

    invoke-virtual {p0, v5, v3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->f1(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)Z

    move-result v6

    if-eqz v6, :cond_38

    goto :goto_55

    :cond_38
    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/RecyclerView$v;->d(I)Landroid/view/View;

    move-result-object v6

    iget-object v7, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v7, v7, Lcom/google/android/material/carousel/b;->a:F

    div-float/2addr v7, v2

    const/4 v2, -0x1

    invoke-virtual {p0, v6, v2, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->b(Landroid/view/View;IZ)V

    invoke-virtual {p0, v6}, Lcom/google/android/material/carousel/CarouselLayoutManager;->V(Landroid/view/View;)V

    sub-float v2, v5, v7

    float-to-int v2, v2

    add-float/2addr v5, v7

    float-to-int v4, v5

    iget-object v5, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v5, v6, v2, v4}, Lu8/f;->h(Landroid/view/View;II)V

    invoke-virtual {p0, v6, v1, v3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->k1(Landroid/view/View;FLcom/google/android/material/carousel/CarouselLayoutManager$b;)V

    :goto_55
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_58
    :goto_58
    return-void
.end method

.method public final S0(Landroidx/recyclerview/widget/RecyclerView$v;I)V
    .registers 11

    invoke-virtual {p0, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->U0(I)F

    move-result v0

    :goto_4
    if-ltz p2, :cond_58

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v1, v1, Lcom/google/android/material/carousel/b;->a:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->P0(FF)F

    move-result v1

    iget-object v3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget-object v3, v3, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    const/4 v4, 0x0

    invoke-static {v3, v1, v4}, Lcom/google/android/material/carousel/CarouselLayoutManager;->b1(Ljava/util/List;FZ)Lcom/google/android/material/carousel/CarouselLayoutManager$b;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->T0(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)F

    move-result v5

    invoke-virtual {p0, v5, v3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->f1(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)Z

    move-result v6

    if-eqz v6, :cond_25

    goto :goto_58

    :cond_25
    iget-object v6, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v6, v6, Lcom/google/android/material/carousel/b;->a:F

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v7

    if-eqz v7, :cond_31

    add-float/2addr v0, v6

    goto :goto_32

    :cond_31
    sub-float/2addr v0, v6

    :goto_32
    invoke-virtual {p0, v5, v3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->e1(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)Z

    move-result v6

    if-eqz v6, :cond_39

    goto :goto_55

    :cond_39
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView$v;->d(I)Landroid/view/View;

    move-result-object v6

    iget-object v7, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v7, v7, Lcom/google/android/material/carousel/b;->a:F

    div-float/2addr v7, v2

    invoke-virtual {p0, v6, v4, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->b(Landroid/view/View;IZ)V

    invoke-virtual {p0, v6}, Lcom/google/android/material/carousel/CarouselLayoutManager;->V(Landroid/view/View;)V

    sub-float v2, v5, v7

    float-to-int v2, v2

    add-float/2addr v5, v7

    float-to-int v4, v5

    iget-object v5, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v5, v6, v2, v4}, Lu8/f;->h(Landroid/view/View;II)V

    invoke-virtual {p0, v6, v1, v3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->k1(Landroid/view/View;FLcom/google/android/material/carousel/CarouselLayoutManager$b;)V

    :goto_55
    add-int/lit8 p2, p2, -0x1

    goto :goto_4

    :cond_58
    :goto_58
    return-void
.end method

.method public final T0(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)F
    .registers 8

    iget-object v0, p2, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->a:Lcom/google/android/material/carousel/b$b;

    iget v1, v0, Lcom/google/android/material/carousel/b$b;->b:F

    iget-object p2, p2, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->b:Lcom/google/android/material/carousel/b$b;

    iget v2, p2, Lcom/google/android/material/carousel/b$b;->b:F

    iget v3, v0, Lcom/google/android/material/carousel/b$b;->a:F

    iget v4, p2, Lcom/google/android/material/carousel/b$b;->a:F

    invoke-static {v1, v2, v3, v4, p1}, Lo8/a;->b(FFFFF)F

    move-result v1

    iget-object v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->b()Lcom/google/android/material/carousel/b$b;

    move-result-object v2

    if-eq p2, v2, :cond_22

    iget-object v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->d()Lcom/google/android/material/carousel/b$b;

    move-result-object v2

    if-ne v0, v2, :cond_21

    goto :goto_22

    :cond_21
    return v1

    :cond_22
    :goto_22
    sub-float/2addr p1, v4

    const/high16 v0, 0x3f800000    # 1.0f

    iget p2, p2, Lcom/google/android/material/carousel/b$b;->c:F

    invoke-static {v0, p2, p1, v1}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result p1

    return p1
.end method

.method public final U0(I)F
    .registers 4

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v0}, Lu8/f;->f()I

    move-result v0

    iget v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v1, v1, Lcom/google/android/material/carousel/b;->a:F

    int-to-float p1, p1

    mul-float v1, v1, p1

    invoke-virtual {p0, v0, v1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->P0(FF)F

    move-result p1

    return p1
.end method

.method public final V(Landroid/view/View;)V
    .registers 11

    instance-of v0, p1, Lu8/h;

    if-eqz v0, :cond_7d

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$p;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v1, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->d(Landroid/graphics/Rect;Landroid/view/View;)V

    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v3, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v3

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v1

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    if-eqz v1, :cond_2b

    iget-object v4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    iget v4, v4, Lu8/f;->a:I

    if-nez v4, :cond_2b

    iget-object v4, v1, Lcom/google/android/material/carousel/c;->a:Lcom/google/android/material/carousel/b;

    iget v4, v4, Lcom/google/android/material/carousel/b;->a:F

    goto :goto_2e

    :cond_2b
    iget v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    int-to-float v4, v4

    :goto_2e
    if-eqz v1, :cond_3c

    iget-object v5, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    iget v5, v5, Lu8/f;->a:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_3c

    iget-object v1, v1, Lcom/google/android/material/carousel/c;->a:Lcom/google/android/material/carousel/b;

    iget v1, v1, Lcom/google/android/material/carousel/b;->a:F

    goto :goto_3f

    :cond_3c
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    int-to-float v1, v1

    :goto_3f
    iget v5, p0, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    iget v6, p0, Landroidx/recyclerview/widget/RecyclerView$o;->l:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->I()I

    move-result v7

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->J()I

    move-result v8

    add-int/2addr v8, v7

    iget v7, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v8, v7

    iget v7, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v8, v7

    add-int/2addr v8, v2

    float-to-int v2, v4

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v4

    invoke-static {v5, v6, v8, v2, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->x(IIIIZ)I

    move-result v2

    iget v4, p0, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    iget v5, p0, Landroidx/recyclerview/widget/RecyclerView$o;->m:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->K()I

    move-result v6

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->H()I

    move-result v7

    add-int/2addr v7, v6

    iget v6, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v7, v6

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v7, v0

    add-int/2addr v7, v3

    float-to-int v0, v1

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->f()Z

    move-result v1

    invoke-static {v4, v5, v7, v0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->x(IIIIZ)I

    move-result v0

    invoke-virtual {p1, v2, v0}, Landroid/view/View;->measure(II)V

    return-void

    :cond_7d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "All children of a RecyclerView using CarouselLayoutManager must use MaskableFrameLayout as their root ViewGroup."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final V0(Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 8

    :goto_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_22

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->X0(Landroid/view/View;)F

    move-result v3

    iget-object v4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget-object v4, v4, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    invoke-static {v4, v3, v2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->b1(Ljava/util/List;FZ)Lcom/google/android/material/carousel/CarouselLayoutManager$b;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/google/android/material/carousel/CarouselLayoutManager;->f1(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-virtual {p0, v0, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->x0(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$v;)V

    goto :goto_0

    :cond_22
    :goto_22
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    sub-int/2addr v0, v2

    if-ltz v0, :cond_48

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->X0(Landroid/view/View;)F

    move-result v3

    iget-object v4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget-object v4, v4, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    invoke-static {v4, v3, v2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->b1(Ljava/util/List;FZ)Lcom/google/android/material/carousel/CarouselLayoutManager$b;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/google/android/material/carousel/CarouselLayoutManager;->e1(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)Z

    move-result v3

    if-eqz v3, :cond_48

    invoke-virtual {p0, v0, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->x0(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$v;)V

    goto :goto_22

    :cond_48
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    if-nez v0, :cond_5a

    iget v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    sub-int/2addr v0, v2

    invoke-virtual {p0, p1, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->S0(Landroidx/recyclerview/widget/RecyclerView$v;I)V

    iget v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    invoke-virtual {p0, v0, p1, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->R0(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V

    return-void

    :cond_5a
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v1

    sub-int/2addr v0, v2

    invoke-virtual {p0, p1, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->S0(Landroidx/recyclerview/widget/RecyclerView$v;I)V

    add-int/2addr v1, v2

    invoke-virtual {p0, v1, p1, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->R0(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V

    return-void
.end method

.method public final W0()I
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    if-eqz v0, :cond_9

    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    return v0

    :cond_9
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    return v0
.end method

.method public final X0(Landroid/view/View;)F
    .registers 3

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-super {p0, v0, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->A(Landroid/graphics/Rect;Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    :goto_12
    int-to-float p1, p1

    return p1

    :cond_14
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    goto :goto_12
.end method

.method public final Y0(I)Lcom/google/android/material/carousel/b;
    .registers 5

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->x:Ljava/util/HashMap;

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p1, v2, v1}, Landroidx/appcompat/widget/i;->h(III)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/carousel/b;

    if-eqz p1, :cond_20

    return-object p1

    :cond_20
    iget-object p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    iget-object p1, p1, Lcom/google/android/material/carousel/c;->a:Lcom/google/android/material/carousel/b;

    return-object p1
.end method

.method public final Z0(ILcom/google/android/material/carousel/b;)I
    .registers 6

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_1e

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->W0()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Lcom/google/android/material/carousel/b;->c()Lcom/google/android/material/carousel/b$b;

    move-result-object v2

    iget v2, v2, Lcom/google/android/material/carousel/b$b;->a:F

    sub-float/2addr v0, v2

    int-to-float p1, p1

    iget p2, p2, Lcom/google/android/material/carousel/b;->a:F

    mul-float p1, p1, p2

    sub-float/2addr v0, p1

    div-float/2addr p2, v1

    sub-float/2addr v0, p2

    float-to-int p1, v0

    return p1

    :cond_1e
    int-to-float p1, p1

    iget v0, p2, Lcom/google/android/material/carousel/b;->a:F

    mul-float p1, p1, v0

    invoke-virtual {p2}, Lcom/google/android/material/carousel/b;->a()Lcom/google/android/material/carousel/b$b;

    move-result-object v0

    iget v0, v0, Lcom/google/android/material/carousel/b$b;->a:F

    sub-float/2addr p1, v0

    iget p2, p2, Lcom/google/android/material/carousel/b;->a:F

    div-float/2addr p2, v1

    add-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method

.method public final a(I)Landroid/graphics/PointF;
    .registers 4

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    invoke-virtual {p0, p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Y0(I)Lcom/google/android/material/carousel/b;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Z0(ILcom/google/android/material/carousel/b;)I

    move-result p1

    iget v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    new-instance v0, Landroid/graphics/PointF;

    int-to-float p1, p1

    invoke-direct {v0, p1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0

    :cond_1f
    new-instance v0, Landroid/graphics/PointF;

    int-to-float p1, p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public final a0(Landroidx/recyclerview/widget/RecyclerView;)V
    .registers 7

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->t:Lu8/i;

    iget v2, v1, Lu8/g;->a:F

    const/4 v3, 0x0

    cmpl-float v4, v2, v3

    if-lez v4, :cond_e

    goto :goto_19

    :cond_e
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f070222

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    :goto_19
    iput v2, v1, Lu8/g;->a:F

    iget v2, v1, Lu8/g;->b:F

    cmpl-float v3, v2, v3

    if-lez v3, :cond_22

    goto :goto_2d

    :cond_22
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070221

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    :goto_2d
    iput v2, v1, Lu8/g;->b:F

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->h1()V

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->z:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

.method public final a1(ILcom/google/android/material/carousel/b;)I
    .registers 9

    iget-object v0, p2, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    iget v1, p2, Lcom/google/android/material/carousel/b;->d:I

    iget v2, p2, Lcom/google/android/material/carousel/b;->e:I

    add-int/lit8 v2, v2, 0x1

    invoke-interface {v0, v1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const v1, 0x7fffffff

    :cond_13
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/carousel/b$b;

    int-to-float v3, p1

    iget v4, p2, Lcom/google/android/material/carousel/b;->a:F

    mul-float v3, v3, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v4, v3

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->W0()I

    move-result v3

    int-to-float v3, v3

    iget v2, v2, Lcom/google/android/material/carousel/b$b;->a:F

    sub-float/2addr v3, v2

    sub-float/2addr v3, v4

    float-to-int v2, v3

    goto :goto_3d

    :cond_39
    iget v2, v2, Lcom/google/android/material/carousel/b$b;->a:F

    sub-float/2addr v4, v2

    float-to-int v2, v4

    :goto_3d
    iget v3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    sub-int/2addr v2, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-le v3, v4, :cond_13

    move v1, v2

    goto :goto_13

    :cond_4c
    return v1
.end method

.method public final b0(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$v;)V
    .registers 3

    iget-object p2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->z:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

.method public final c0(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)Landroid/view/View;
    .registers 9

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result p4

    if-nez p4, :cond_8

    goto/16 :goto_77

    :cond_8
    iget-object p4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    iget p4, p4, Lu8/f;->a:I

    const/high16 v0, -0x80000000

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq p2, v2, :cond_34

    const/4 v3, 0x2

    if-eq p2, v3, :cond_2a

    const/16 v3, 0x11

    if-eq p2, v3, :cond_39

    const/16 v3, 0x21

    if-eq p2, v3, :cond_36

    const/16 v3, 0x42

    if-eq p2, v3, :cond_2c

    const/16 v3, 0x82

    if-eq p2, v3, :cond_28

    :cond_25
    const/high16 p2, -0x80000000

    goto :goto_42

    :cond_28
    if-ne p4, v2, :cond_25

    :cond_2a
    :goto_2a
    const/4 p2, 0x1

    goto :goto_42

    :cond_2c
    if-nez p4, :cond_25

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result p2

    if-eqz p2, :cond_2a

    :cond_34
    :goto_34
    const/4 p2, -0x1

    goto :goto_42

    :cond_36
    if-ne p4, v2, :cond_25

    goto :goto_34

    :cond_39
    if-nez p4, :cond_25

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result p2

    if-eqz p2, :cond_34

    goto :goto_2a

    :goto_42
    if-ne p2, v0, :cond_45

    goto :goto_77

    :cond_45
    const/4 p4, 0x0

    if-ne p2, v1, :cond_6c

    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p1

    if-nez p1, :cond_4f

    goto :goto_77

    :cond_4f
    invoke-virtual {p0, p4}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p1

    sub-int/2addr p1, v2

    invoke-virtual {p0, p3, p1, p4}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Q0(Landroidx/recyclerview/widget/RecyclerView$v;II)V

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result p1

    if-eqz p1, :cond_67

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result p1

    add-int/lit8 p4, p1, -0x1

    :cond_67
    invoke-virtual {p0, p4}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_6c
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result p2

    sub-int/2addr p2, v2

    if-ne p1, p2, :cond_79

    :goto_77
    const/4 p1, 0x0

    return-object p1

    :cond_79
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result p1

    sub-int/2addr p1, v2

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p1

    add-int/2addr p1, v2

    invoke-virtual {p0, p3, p1, v1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Q0(Landroidx/recyclerview/widget/RecyclerView$v;II)V

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result p1

    if-eqz p1, :cond_91

    goto :goto_97

    :cond_91
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result p1

    add-int/lit8 p4, p1, -0x1

    :goto_97
    invoke-virtual {p0, p4}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final c1()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    iget v0, v0, Lu8/f;->a:I

    if-nez v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final d0(Landroid/view/accessibility/AccessibilityEvent;)V
    .registers 3

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->d0(Landroid/view/accessibility/AccessibilityEvent;)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    if-lez v0, :cond_26

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    :cond_26
    return-void
.end method

.method public final d1()Z
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$o;->b:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    return v1

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public final e()Z
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    return v0
.end method

.method public final e1(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)Z
    .registers 6

    iget-object v0, p2, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->a:Lcom/google/android/material/carousel/b$b;

    iget v1, v0, Lcom/google/android/material/carousel/b$b;->d:F

    iget-object p2, p2, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->b:Lcom/google/android/material/carousel/b$b;

    iget v2, p2, Lcom/google/android/material/carousel/b$b;->d:F

    iget v0, v0, Lcom/google/android/material/carousel/b$b;->b:F

    iget p2, p2, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-static {v1, v2, v0, p2, p1}, Lo8/a;->b(FFFFF)F

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v0

    if-eqz v0, :cond_1b

    add-float/2addr p1, p2

    goto :goto_1c

    :cond_1b
    sub-float/2addr p1, p2

    :goto_1c
    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result p2

    if-eqz p2, :cond_28

    const/4 p2, 0x0

    cmpg-float p1, p1, p2

    if-gez p1, :cond_33

    goto :goto_31

    :cond_28
    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->W0()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_33

    :goto_31
    const/4 p1, 0x1

    return p1

    :cond_33
    const/4 p1, 0x0

    return p1
.end method

.method public final f()Z
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final f1(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)Z
    .registers 6

    iget-object v0, p2, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->a:Lcom/google/android/material/carousel/b$b;

    iget v1, v0, Lcom/google/android/material/carousel/b$b;->d:F

    iget-object p2, p2, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->b:Lcom/google/android/material/carousel/b$b;

    iget v2, p2, Lcom/google/android/material/carousel/b$b;->d:F

    iget v0, v0, Lcom/google/android/material/carousel/b$b;->b:F

    iget p2, p2, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-static {v1, v2, v0, p2, p1}, Lo8/a;->b(FFFFF)F

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->P0(FF)F

    move-result p1

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result p2

    if-eqz p2, :cond_27

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->W0()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2e

    goto :goto_2c

    :cond_27
    const/4 p2, 0x0

    cmpg-float p1, p1, p2

    if-gez p1, :cond_2e

    :goto_2c
    const/4 p1, 0x1

    return p1

    :cond_2e
    const/4 p1, 0x0

    return p1
.end method

.method public final g1(Landroidx/recyclerview/widget/RecyclerView$v;)V
    .registers 31

    move-object/from16 v0, p0

    const/4 v1, 0x0

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView$v;->d(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->V(Landroid/view/View;)V

    iget-object v3, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->t:Lu8/i;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v4, v0, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v5

    if-eqz v5, :cond_1b

    iget v4, v0, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    :cond_1b
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView$p;

    iget v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v7, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v6, v7

    int-to-float v6, v6

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v8

    if-eqz v8, :cond_3d

    iget v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v6, v5

    int-to-float v6, v6

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    int-to-float v7, v5

    :cond_3d
    iget v5, v3, Lu8/g;->a:F

    add-float v10, v5, v6

    iget v5, v3, Lu8/g;->b:F

    add-float/2addr v5, v6

    invoke-static {v5, v10}, Ljava/lang/Math;->max(FF)F

    move-result v11

    add-float v5, v7, v6

    int-to-float v8, v4

    invoke-static {v5, v8}, Ljava/lang/Math;->min(FF)F

    move-result v15

    const/high16 v5, 0x40400000    # 3.0f

    div-float/2addr v7, v5

    add-float/2addr v7, v6

    add-float v5, v10, v6

    add-float v9, v11, v6

    invoke-static {v7, v5, v9}, Landroidx/appcompat/widget/i;->g(FFF)F

    move-result v9

    add-float v5, v15, v9

    const/high16 v7, 0x40000000    # 2.0f

    div-float v13, v5, v7

    mul-float v5, v10, v7

    const/4 v12, 0x1

    cmpg-float v14, v8, v5

    if-gtz v14, :cond_6f

    new-array v14, v12, [I

    aput v1, v14, v1

    :goto_6c
    const/high16 p1, 0x40000000    # 2.0f

    goto :goto_72

    :cond_6f
    sget-object v14, Lu8/i;->d:[I

    goto :goto_6c

    :goto_72
    iget v7, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->C:I

    sget-object v16, Lu8/i;->e:[I

    if-ne v7, v12, :cond_9b

    array-length v7, v14

    const/16 v17, 0x1

    new-array v12, v7, [I

    move-object/from16 v18, v2

    :goto_7f
    const/4 v2, 0x2

    if-ge v1, v7, :cond_8b

    aget v19, v14, v1

    mul-int/lit8 v19, v19, 0x2

    aput v19, v12, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_7f

    :cond_8b
    new-array v1, v2, [I

    const/4 v7, 0x0

    :goto_8e
    if-ge v7, v2, :cond_99

    aget v14, v16, v7

    mul-int/lit8 v14, v14, 0x2

    aput v14, v1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_8e

    :cond_99
    move-object v14, v1

    goto :goto_a2

    :cond_9b
    move-object/from16 v18, v2

    const/16 v17, 0x1

    move-object v12, v14

    move-object/from16 v14, v16

    :goto_a2
    array-length v1, v14

    const/high16 v2, -0x80000000

    const/4 v7, 0x0

    :goto_a6
    if-ge v7, v1, :cond_b4

    move/from16 v19, v1

    aget v1, v14, v7

    if-le v1, v2, :cond_af

    move v2, v1

    :cond_af
    add-int/lit8 v7, v7, 0x1

    move/from16 v1, v19

    goto :goto_a6

    :cond_b4
    int-to-float v1, v2

    mul-float v1, v1, v13

    sub-float v1, v8, v1

    array-length v2, v12

    move/from16 v16, v1

    const/4 v1, 0x0

    const/high16 v7, -0x80000000

    :goto_bf
    if-ge v1, v2, :cond_cb

    move/from16 v19, v1

    aget v1, v12, v19

    if-le v1, v7, :cond_c8

    move v7, v1

    :cond_c8
    add-int/lit8 v1, v19, 0x1

    goto :goto_bf

    :cond_cb
    int-to-float v1, v7

    mul-float v1, v1, v11

    sub-float v1, v16, v1

    div-float/2addr v1, v15

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    move/from16 v16, v8

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    double-to-int v1, v1

    div-float v8, v16, v15

    float-to-double v7, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-int v2, v7

    sub-int v1, v2, v1

    add-int/lit8 v1, v1, 0x1

    new-array v7, v1, [I

    const/4 v8, 0x0

    :goto_ee
    if-ge v8, v1, :cond_f7

    sub-int v19, v2, v8

    aput v19, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_ee

    :cond_f7
    move/from16 v8, v16

    move-object/from16 v16, v7

    const/4 v7, 0x1

    invoke-static/range {v8 .. v16}, Lu8/a;->a(FFFF[IF[IF[I)Lu8/a;

    move-result-object v1

    iget v2, v1, Lu8/a;->c:I

    iget v12, v1, Lu8/a;->g:I

    iget v14, v1, Lu8/a;->d:I

    add-int/2addr v2, v14

    add-int/2addr v2, v12

    iput v2, v3, Lu8/i;->c:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v2

    iget v3, v1, Lu8/a;->c:I

    iget v14, v1, Lu8/a;->d:I

    add-int v16, v3, v14

    add-int v16, v16, v12

    sub-int v16, v16, v2

    if-lez v16, :cond_120

    if-gtz v3, :cond_11e

    if-le v14, v7, :cond_120

    :cond_11e
    const/4 v2, 0x1

    goto :goto_121

    :cond_120
    const/4 v2, 0x0

    :goto_121
    if-lez v16, :cond_137

    iget v3, v1, Lu8/a;->c:I

    if-lez v3, :cond_12c

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lu8/a;->c:I

    goto :goto_134

    :cond_12c
    iget v3, v1, Lu8/a;->d:I

    if-le v3, v7, :cond_134

    add-int/lit8 v3, v3, -0x1

    iput v3, v1, Lu8/a;->d:I

    :cond_134
    :goto_134
    add-int/lit8 v16, v16, -0x1

    goto :goto_121

    :cond_137
    iget v3, v1, Lu8/a;->d:I

    if-nez v3, :cond_146

    iget v14, v1, Lu8/a;->c:I

    if-nez v14, :cond_146

    cmpl-float v5, v8, v5

    if-lez v5, :cond_146

    iput v7, v1, Lu8/a;->c:I

    const/4 v2, 0x1

    :cond_146
    if-eqz v2, :cond_15b

    iget v1, v1, Lu8/a;->c:I

    filled-new-array {v1}, [I

    move-result-object v1

    filled-new-array {v3}, [I

    move-result-object v14

    filled-new-array {v12}, [I

    move-result-object v16

    move-object v12, v1

    invoke-static/range {v8 .. v16}, Lu8/a;->a(FFFF[IF[IF[I)Lu8/a;

    move-result-object v1

    :cond_15b
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->C:I

    const v5, 0x7f07021f

    const/4 v9, 0x0

    if-ne v3, v7, :cond_2bd

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    add-float/2addr v2, v6

    iget v3, v1, Lu8/a;->f:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v13

    div-float v2, v13, p1

    sub-float v11, v9, v2

    iget v3, v1, Lu8/a;->b:F

    iget v5, v1, Lu8/a;->c:I

    invoke-static {v9, v3, v5}, Lcom/google/android/material/carousel/a;->b(FFI)F

    move-result v3

    iget v5, v1, Lu8/a;->b:F

    iget v10, v1, Lu8/a;->c:I

    int-to-float v10, v10

    div-float v10, v10, p1

    float-to-double v14, v10

    invoke-static {v14, v15}, Ljava/lang/Math;->floor(D)D

    move-result-wide v14

    double-to-int v10, v14

    invoke-static {v3, v5, v10}, Lcom/google/android/material/carousel/a;->a(FFI)F

    move-result v5

    iget v10, v1, Lu8/a;->b:F

    iget v12, v1, Lu8/a;->c:I

    invoke-static {v9, v5, v10, v12}, Lcom/google/android/material/carousel/a;->c(FFFI)F

    move-result v5

    iget v10, v1, Lu8/a;->e:F

    iget v12, v1, Lu8/a;->d:I

    invoke-static {v5, v10, v12}, Lcom/google/android/material/carousel/a;->b(FFI)F

    move-result v10

    iget v12, v1, Lu8/a;->e:F

    iget v14, v1, Lu8/a;->d:I

    int-to-float v14, v14

    div-float v14, v14, p1

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->floor(D)D

    move-result-wide v14

    double-to-int v14, v14

    invoke-static {v10, v12, v14}, Lcom/google/android/material/carousel/a;->a(FFI)F

    move-result v12

    iget v14, v1, Lu8/a;->e:F

    iget v15, v1, Lu8/a;->d:I

    invoke-static {v5, v12, v14, v15}, Lcom/google/android/material/carousel/a;->c(FFFI)F

    move-result v5

    iget v12, v1, Lu8/a;->f:F

    iget v14, v1, Lu8/a;->g:I

    invoke-static {v5, v12, v14}, Lcom/google/android/material/carousel/a;->b(FFI)F

    move-result v12

    iget v15, v1, Lu8/a;->f:F

    invoke-static {v12, v15, v14}, Lcom/google/android/material/carousel/a;->a(FFI)F

    move-result v15

    const/16 v17, 0x1

    iget v7, v1, Lu8/a;->f:F

    invoke-static {v5, v15, v7, v14}, Lcom/google/android/material/carousel/a;->c(FFFI)F

    move-result v5

    iget v7, v1, Lu8/a;->e:F

    iget v14, v1, Lu8/a;->d:I

    invoke-static {v5, v7, v14}, Lcom/google/android/material/carousel/a;->b(FFI)F

    move-result v7

    iget v14, v1, Lu8/a;->e:F

    iget v15, v1, Lu8/a;->d:I

    int-to-float v15, v15

    div-float v15, v15, p1

    move/from16 v19, v10

    const/16 v16, 0x0

    float-to-double v9, v15

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v9, v9

    invoke-static {v7, v14, v9}, Lcom/google/android/material/carousel/a;->a(FFI)F

    move-result v9

    iget v10, v1, Lu8/a;->e:F

    iget v14, v1, Lu8/a;->d:I

    invoke-static {v5, v9, v10, v14}, Lcom/google/android/material/carousel/a;->c(FFFI)F

    move-result v5

    iget v9, v1, Lu8/a;->b:F

    iget v10, v1, Lu8/a;->c:I

    invoke-static {v5, v9, v10}, Lcom/google/android/material/carousel/a;->b(FFI)F

    move-result v5

    add-float/2addr v8, v2

    iget v2, v1, Lu8/a;->f:F

    invoke-static {v13, v2, v6}, Lu8/g;->a(FFF)F

    move-result v2

    iget v9, v1, Lu8/a;->b:F

    iget v10, v1, Lu8/a;->f:F

    invoke-static {v9, v10, v6}, Lu8/g;->a(FFF)F

    move-result v20

    iget v9, v1, Lu8/a;->e:F

    iget v10, v1, Lu8/a;->f:F

    invoke-static {v9, v10, v6}, Lu8/g;->a(FFF)F

    move-result v6

    new-instance v10, Lcom/google/android/material/carousel/b$a;

    iget v9, v1, Lu8/a;->f:F

    invoke-direct {v10, v4, v9}, Lcom/google/android/material/carousel/b$a;-><init>(IF)V

    const/4 v14, 0x0

    const/4 v15, 0x1

    move v4, v12

    move v12, v2

    move/from16 v2, v19

    invoke-virtual/range {v10 .. v15}, Lcom/google/android/material/carousel/b$a;->a(FFFZZ)V

    move-object/from16 v18, v10

    iget v9, v1, Lu8/a;->c:I

    if-lez v9, :cond_242

    iget v10, v1, Lu8/a;->b:F

    int-to-float v9, v9

    div-float v9, v9, p1

    float-to-double v14, v9

    invoke-static {v14, v15}, Ljava/lang/Math;->floor(D)D

    move-result-wide v14

    double-to-int v9, v14

    const/16 v23, 0x0

    move/from16 v19, v3

    move/from16 v22, v9

    move/from16 v21, v10

    invoke-virtual/range {v18 .. v23}, Lcom/google/android/material/carousel/b$a;->c(FFFIZ)V

    :cond_242
    move/from16 v3, v20

    iget v9, v1, Lu8/a;->d:I

    if-lez v9, :cond_263

    iget v10, v1, Lu8/a;->e:F

    int-to-float v9, v9

    div-float v9, v9, p1

    float-to-double v14, v9

    invoke-static {v14, v15}, Ljava/lang/Math;->floor(D)D

    move-result-wide v14

    double-to-int v9, v14

    const/16 v23, 0x0

    move/from16 v19, v2

    move/from16 v20, v6

    move/from16 v22, v9

    move/from16 v21, v10

    invoke-virtual/range {v18 .. v23}, Lcom/google/android/material/carousel/b$a;->c(FFFIZ)V

    move/from16 v2, v20

    goto :goto_264

    :cond_263
    move v2, v6

    :goto_264
    iget v6, v1, Lu8/a;->f:F

    iget v9, v1, Lu8/a;->g:I

    const/16 v23, 0x1

    const/16 v20, 0x0

    move/from16 v19, v4

    move/from16 v21, v6

    move/from16 v22, v9

    invoke-virtual/range {v18 .. v23}, Lcom/google/android/material/carousel/b$a;->c(FFFIZ)V

    iget v4, v1, Lu8/a;->d:I

    if-lez v4, :cond_291

    iget v6, v1, Lu8/a;->e:F

    int-to-float v4, v4

    div-float v4, v4, p1

    float-to-double v9, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v4, v9

    const/16 v23, 0x0

    move/from16 v20, v2

    move/from16 v22, v4

    move/from16 v21, v6

    move/from16 v19, v7

    invoke-virtual/range {v18 .. v23}, Lcom/google/android/material/carousel/b$a;->c(FFFIZ)V

    :cond_291
    iget v2, v1, Lu8/a;->c:I

    if-lez v2, :cond_2af

    iget v1, v1, Lu8/a;->b:F

    int-to-float v2, v2

    div-float v2, v2, p1

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v2, v6

    const/16 v25, 0x0

    move/from16 v23, v1

    move/from16 v24, v2

    move/from16 v22, v3

    move/from16 v21, v5

    move-object/from16 v20, v18

    invoke-virtual/range {v20 .. v25}, Lcom/google/android/material/carousel/b$a;->c(FFFIZ)V

    :cond_2af
    const/4 v14, 0x0

    const/4 v15, 0x1

    move v11, v8

    move-object/from16 v10, v18

    invoke-virtual/range {v10 .. v15}, Lcom/google/android/material/carousel/b$a;->a(FFFZZ)V

    invoke-virtual/range {v18 .. v18}, Lcom/google/android/material/carousel/b$a;->d()Lcom/google/android/material/carousel/b;

    move-result-object v1

    goto/16 :goto_369

    :cond_2bd
    const/16 v16, 0x0

    const/16 v17, 0x1

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    add-float/2addr v2, v6

    iget v3, v1, Lu8/a;->f:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v12

    div-float v2, v12, p1

    sub-float v10, v16, v2

    iget v3, v1, Lu8/a;->f:F

    iget v5, v1, Lu8/a;->g:I

    const/4 v7, 0x0

    invoke-static {v7, v3, v5}, Lcom/google/android/material/carousel/a;->b(FFI)F

    move-result v3

    iget v9, v1, Lu8/a;->f:F

    invoke-static {v3, v9, v5}, Lcom/google/android/material/carousel/a;->a(FFI)F

    move-result v9

    iget v11, v1, Lu8/a;->f:F

    invoke-static {v7, v9, v11, v5}, Lcom/google/android/material/carousel/a;->c(FFFI)F

    move-result v5

    iget v7, v1, Lu8/a;->e:F

    iget v9, v1, Lu8/a;->d:I

    invoke-static {v5, v7, v9}, Lcom/google/android/material/carousel/a;->b(FFI)F

    move-result v7

    iget v9, v1, Lu8/a;->e:F

    iget v11, v1, Lu8/a;->d:I

    invoke-static {v5, v7, v9, v11}, Lcom/google/android/material/carousel/a;->c(FFFI)F

    move-result v5

    iget v9, v1, Lu8/a;->b:F

    iget v11, v1, Lu8/a;->c:I

    invoke-static {v5, v9, v11}, Lcom/google/android/material/carousel/a;->b(FFI)F

    move-result v5

    add-float/2addr v8, v2

    iget v2, v1, Lu8/a;->f:F

    invoke-static {v12, v2, v6}, Lu8/g;->a(FFF)F

    move-result v11

    iget v2, v1, Lu8/a;->b:F

    iget v9, v1, Lu8/a;->f:F

    invoke-static {v2, v9, v6}, Lu8/g;->a(FFF)F

    move-result v2

    iget v9, v1, Lu8/a;->e:F

    iget v13, v1, Lu8/a;->f:F

    invoke-static {v9, v13, v6}, Lu8/g;->a(FFF)F

    move-result v6

    new-instance v9, Lcom/google/android/material/carousel/b$a;

    iget v13, v1, Lu8/a;->f:F

    invoke-direct {v9, v4, v13}, Lcom/google/android/material/carousel/b$a;-><init>(IF)V

    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-virtual/range {v9 .. v14}, Lcom/google/android/material/carousel/b$a;->a(FFFZZ)V

    move-object/from16 v18, v9

    iget v4, v1, Lu8/a;->f:F

    iget v9, v1, Lu8/a;->g:I

    const/16 v23, 0x1

    const/16 v20, 0x0

    move/from16 v19, v3

    move/from16 v21, v4

    move/from16 v22, v9

    invoke-virtual/range {v18 .. v23}, Lcom/google/android/material/carousel/b$a;->c(FFFIZ)V

    iget v3, v1, Lu8/a;->d:I

    if-lez v3, :cond_34a

    iget v3, v1, Lu8/a;->e:F

    const/16 v22, 0x0

    const/16 v23, 0x0

    move/from16 v21, v3

    move/from16 v20, v6

    move/from16 v19, v7

    invoke-virtual/range {v18 .. v23}, Lcom/google/android/material/carousel/b$a;->a(FFFZZ)V

    :cond_34a
    iget v3, v1, Lu8/a;->c:I

    if-lez v3, :cond_35d

    iget v1, v1, Lu8/a;->b:F

    const/16 v23, 0x0

    move/from16 v21, v1

    move/from16 v20, v2

    move/from16 v22, v3

    move/from16 v19, v5

    invoke-virtual/range {v18 .. v23}, Lcom/google/android/material/carousel/b$a;->c(FFFIZ)V

    :cond_35d
    const/4 v13, 0x0

    const/4 v14, 0x1

    move v10, v8

    move-object/from16 v9, v18

    invoke-virtual/range {v9 .. v14}, Lcom/google/android/material/carousel/b$a;->a(FFFZZ)V

    invoke-virtual/range {v18 .. v18}, Lcom/google/android/material/carousel/b$a;->d()Lcom/google/android/material/carousel/b;

    move-result-object v1

    :goto_369
    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v2

    if-eqz v2, :cond_3be

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->W0()I

    move-result v2

    new-instance v3, Lcom/google/android/material/carousel/b$a;

    iget v4, v1, Lcom/google/android/material/carousel/b;->a:F

    invoke-direct {v3, v2, v4}, Lcom/google/android/material/carousel/b$a;-><init>(IF)V

    int-to-float v2, v2

    invoke-virtual {v1}, Lcom/google/android/material/carousel/b;->d()Lcom/google/android/material/carousel/b$b;

    move-result-object v4

    iget v4, v4, Lcom/google/android/material/carousel/b$b;->b:F

    sub-float/2addr v2, v4

    invoke-virtual {v1}, Lcom/google/android/material/carousel/b;->d()Lcom/google/android/material/carousel/b$b;

    move-result-object v4

    iget v4, v4, Lcom/google/android/material/carousel/b$b;->d:F

    div-float v4, v4, p1

    sub-float/2addr v2, v4

    iget-object v9, v1, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    move v10, v4

    :goto_394
    if-ltz v10, :cond_3ba

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Lcom/google/android/material/carousel/b$b;

    iget v6, v11, Lcom/google/android/material/carousel/b$b;->d:F

    div-float v4, v6, p1

    add-float/2addr v4, v2

    iget v5, v1, Lcom/google/android/material/carousel/b;->d:I

    if-lt v10, v5, :cond_3ac

    iget v5, v1, Lcom/google/android/material/carousel/b;->e:I

    if-gt v10, v5, :cond_3ac

    const/4 v7, 0x1

    goto :goto_3ad

    :cond_3ac
    const/4 v7, 0x0

    :goto_3ad
    iget v5, v11, Lcom/google/android/material/carousel/b$b;->c:F

    iget-boolean v8, v11, Lcom/google/android/material/carousel/b$b;->e:Z

    invoke-virtual/range {v3 .. v8}, Lcom/google/android/material/carousel/b$a;->a(FFFZZ)V

    iget v4, v11, Lcom/google/android/material/carousel/b$b;->d:F

    add-float/2addr v2, v4

    add-int/lit8 v10, v10, -0x1

    goto :goto_394

    :cond_3ba
    invoke-virtual {v3}, Lcom/google/android/material/carousel/b$a;->d()Lcom/google/android/material/carousel/b;

    move-result-object v1

    :cond_3be
    move-object v2, v1

    iget-object v1, v2, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v3

    if-lez v3, :cond_3e3

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v4, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    iget v4, v4, Lu8/f;->a:I

    if-nez v4, :cond_3de

    iget v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    :goto_3dc
    add-int/2addr v3, v4

    goto :goto_3e4

    :cond_3de
    iget v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    goto :goto_3dc

    :cond_3e3
    const/4 v3, 0x0

    :goto_3e4
    int-to-float v9, v3

    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$o;->b:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_3ef

    iget-boolean v3, v3, Landroidx/recyclerview/widget/RecyclerView;->h:Z

    if-eqz v3, :cond_3ef

    const/4 v12, 0x1

    goto :goto_3f0

    :cond_3ef
    const/4 v12, 0x0

    :goto_3f0
    if-eqz v12, :cond_3f4

    const/4 v3, 0x0

    goto :goto_404

    :cond_3f4
    iget-object v3, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    iget v3, v3, Lu8/f;->a:I

    const/4 v7, 0x1

    if-ne v3, v7, :cond_400

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->K()I

    move-result v3

    goto :goto_404

    :cond_400
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->I()I

    move-result v3

    :goto_404
    int-to-float v3, v3

    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$o;->b:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v4, :cond_40f

    iget-boolean v4, v4, Landroidx/recyclerview/widget/RecyclerView;->h:Z

    if-eqz v4, :cond_40f

    const/4 v12, 0x1

    goto :goto_410

    :cond_40f
    const/4 v12, 0x0

    :goto_410
    if-eqz v12, :cond_414

    const/4 v4, 0x0

    goto :goto_424

    :cond_414
    iget-object v4, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    iget v4, v4, Lu8/f;->a:I

    const/4 v7, 0x1

    if-ne v4, v7, :cond_420

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->H()I

    move-result v4

    goto :goto_424

    :cond_420
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->J()I

    move-result v4

    :goto_424
    int-to-float v10, v4

    iget-object v4, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->t:Lu8/i;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v11, Lcom/google/android/material/carousel/c;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    :goto_435
    iget v13, v2, Lcom/google/android/material/carousel/b;->e:I

    iget v14, v2, Lcom/google/android/material/carousel/b;->d:I

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_44d

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/carousel/b$b;

    iget-boolean v5, v5, Lcom/google/android/material/carousel/b$b;->e:Z

    if-nez v5, :cond_44a

    goto :goto_44e

    :cond_44a
    add-int/lit8 v4, v4, 0x1

    goto :goto_435

    :cond_44d
    const/4 v4, -0x1

    :goto_44e
    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v5

    if-eqz v5, :cond_458

    iget v5, v0, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    :goto_456
    move v8, v5

    goto :goto_45b

    :cond_458
    iget v5, v0, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    goto :goto_456

    :goto_45b
    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->a()Lcom/google/android/material/carousel/b$b;

    move-result-object v5

    iget v5, v5, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->a()Lcom/google/android/material/carousel/b$b;

    move-result-object v6

    iget v6, v6, Lcom/google/android/material/carousel/b$b;->d:F

    div-float v6, v6, p1

    sub-float/2addr v5, v6

    const/16 v25, 0x0

    const/16 v16, 0x0

    cmpl-float v5, v5, v16

    if-ltz v5, :cond_492

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->a()Lcom/google/android/material/carousel/b$b;

    move-result-object v5

    const/4 v6, 0x0

    :goto_477
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_48b

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/android/material/carousel/b$b;

    iget-boolean v15, v7, Lcom/google/android/material/carousel/b$b;->e:Z

    if-nez v15, :cond_488

    goto :goto_48d

    :cond_488
    add-int/lit8 v6, v6, 0x1

    goto :goto_477

    :cond_48b
    move-object/from16 v7, v25

    :goto_48d
    if-ne v5, v7, :cond_492

    :goto_48f
    const/16 v16, 0x0

    goto :goto_496

    :cond_492
    const/4 v5, -0x1

    if-ne v4, v5, :cond_4a4

    goto :goto_48f

    :goto_496
    cmpl-float v4, v3, v16

    if-lez v4, :cond_571

    const/4 v7, 0x1

    invoke-static {v2, v3, v8, v7, v9}, Lcom/google/android/material/carousel/c;->f(Lcom/google/android/material/carousel/b;FIZF)Lcom/google/android/material/carousel/b;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_571

    :cond_4a4
    sub-int v5, v14, v4

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->b()Lcom/google/android/material/carousel/b$b;

    move-result-object v6

    iget v6, v6, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->b()Lcom/google/android/material/carousel/b$b;

    move-result-object v7

    iget v7, v7, Lcom/google/android/material/carousel/b$b;->d:F

    div-float v7, v7, p1

    sub-float/2addr v6, v7

    if-gtz v5, :cond_4db

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->a()Lcom/google/android/material/carousel/b$b;

    move-result-object v7

    iget v7, v7, Lcom/google/android/material/carousel/b$b;->f:F

    const/16 v16, 0x0

    cmpl-float v7, v7, v16

    if-lez v7, :cond_4db

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->a()Lcom/google/android/material/carousel/b$b;

    move-result-object v4

    iget v4, v4, Lcom/google/android/material/carousel/b$b;->f:F

    add-float/2addr v6, v4

    add-float v5, v6, v3

    iget v6, v2, Lcom/google/android/material/carousel/b;->d:I

    iget v7, v2, Lcom/google/android/material/carousel/b;->e:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v8}, Lcom/google/android/material/carousel/c;->e(Lcom/google/android/material/carousel/b;IIFIII)Lcom/google/android/material/carousel/b;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_571

    :cond_4db
    const/4 v7, 0x0

    const/4 v15, 0x0

    :goto_4dd
    if-ge v15, v5, :cond_571

    move/from16 v19, v4

    const/4 v4, 0x1

    invoke-static {v4, v12}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v17

    const/16 v18, 0x1

    move-object/from16 v4, v17

    check-cast v4, Lcom/google/android/material/carousel/b;

    move/from16 v27, v5

    add-int v5, v19, v15

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v17

    add-int/lit8 v20, v17, -0x1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    move/from16 v21, v5

    move-object/from16 v5, v17

    check-cast v5, Lcom/google/android/material/carousel/b$b;

    iget v5, v5, Lcom/google/android/material/carousel/b$b;->f:F

    add-float/2addr v7, v5

    add-int/lit8 v5, v21, -0x1

    if-ltz v5, :cond_53d

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/carousel/b$b;

    iget v5, v5, Lcom/google/android/material/carousel/b$b;->c:F

    move/from16 v18, v5

    iget v5, v4, Lcom/google/android/material/carousel/b;->e:I

    move/from16 v20, v5

    iget-object v5, v4, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    move-object/from16 v21, v4

    move/from16 v28, v6

    move/from16 v4, v20

    :goto_51d
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_534

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/carousel/b$b;

    iget v6, v6, Lcom/google/android/material/carousel/b$b;->c:F

    cmpl-float v6, v18, v6

    if-nez v6, :cond_531

    const/4 v5, 0x1

    goto :goto_53a

    :cond_531
    add-int/lit8 v4, v4, 0x1

    goto :goto_51d

    :cond_534
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    :goto_53a
    add-int/lit8 v20, v4, -0x1

    goto :goto_542

    :cond_53d
    move-object/from16 v21, v4

    move/from16 v28, v6

    const/4 v5, 0x1

    :goto_542
    sub-int v4, v14, v15

    add-int/lit8 v22, v4, -0x1

    sub-int v4, v13, v15

    add-int/lit8 v23, v4, -0x1

    add-float v6, v28, v7

    move/from16 v24, v8

    move-object/from16 v18, v21

    move/from16 v21, v6

    invoke-static/range {v18 .. v24}, Lcom/google/android/material/carousel/c;->e(Lcom/google/android/material/carousel/b;IIFIII)Lcom/google/android/material/carousel/b;

    move-result-object v4

    add-int/lit8 v6, v27, -0x1

    if-ne v15, v6, :cond_564

    const/16 v16, 0x0

    cmpl-float v6, v3, v16

    if-lez v6, :cond_564

    invoke-static {v4, v3, v8, v5, v9}, Lcom/google/android/material/carousel/c;->f(Lcom/google/android/material/carousel/b;FIZF)Lcom/google/android/material/carousel/b;

    move-result-object v4

    :cond_564
    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    move/from16 v4, v19

    move/from16 v5, v27

    move/from16 v6, v28

    goto/16 :goto_4dd

    :cond_571
    :goto_571
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/16 v17, 0x1

    add-int/lit8 v3, v3, -0x1

    move v5, v3

    :goto_582
    if-ltz v5, :cond_592

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/carousel/b$b;

    iget-boolean v3, v3, Lcom/google/android/material/carousel/b$b;->e:Z

    if-nez v3, :cond_58f

    goto :goto_593

    :cond_58f
    add-int/lit8 v5, v5, -0x1

    goto :goto_582

    :cond_592
    const/4 v5, -0x1

    :goto_593
    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v3

    if-eqz v3, :cond_59d

    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    :goto_59b
    move v8, v3

    goto :goto_5a0

    :cond_59d
    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    goto :goto_59b

    :goto_5a0
    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v4

    if-eqz v4, :cond_5aa

    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    :cond_5aa
    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->c()Lcom/google/android/material/carousel/b$b;

    move-result-object v4

    iget v4, v4, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->c()Lcom/google/android/material/carousel/b$b;

    move-result-object v6

    iget v6, v6, Lcom/google/android/material/carousel/b$b;->d:F

    div-float v6, v6, p1

    add-float/2addr v6, v4

    int-to-float v3, v3

    cmpg-float v3, v6, v3

    if-gtz v3, :cond_5e1

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->c()Lcom/google/android/material/carousel/b$b;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/16 v17, 0x1

    add-int/lit8 v4, v4, -0x1

    :goto_5ca
    if-ltz v4, :cond_5da

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/carousel/b$b;

    iget-boolean v7, v6, Lcom/google/android/material/carousel/b$b;->e:Z

    if-nez v7, :cond_5d7

    goto :goto_5dc

    :cond_5d7
    add-int/lit8 v4, v4, -0x1

    goto :goto_5ca

    :cond_5da
    move-object/from16 v6, v25

    :goto_5dc
    if-ne v3, v6, :cond_5e1

    :goto_5de
    const/16 v16, 0x0

    goto :goto_5e5

    :cond_5e1
    const/4 v3, -0x1

    if-ne v5, v3, :cond_5f3

    goto :goto_5de

    :goto_5e5
    cmpl-float v1, v10, v16

    if-lez v1, :cond_6bd

    const/4 v3, 0x0

    invoke-static {v2, v10, v8, v3, v9}, Lcom/google/android/material/carousel/c;->f(Lcom/google/android/material/carousel/b;FIZF)Lcom/google/android/material/carousel/b;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6bd

    :cond_5f3
    sub-int v3, v5, v13

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->b()Lcom/google/android/material/carousel/b$b;

    move-result-object v4

    iget v4, v4, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->b()Lcom/google/android/material/carousel/b$b;

    move-result-object v6

    iget v6, v6, Lcom/google/android/material/carousel/b$b;->d:F

    div-float v6, v6, p1

    sub-float/2addr v4, v6

    if-gtz v3, :cond_62a

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->c()Lcom/google/android/material/carousel/b$b;

    move-result-object v6

    iget v6, v6, Lcom/google/android/material/carousel/b$b;->f:F

    const/16 v16, 0x0

    cmpl-float v6, v6, v16

    if-lez v6, :cond_62a

    invoke-virtual {v2}, Lcom/google/android/material/carousel/b;->c()Lcom/google/android/material/carousel/b$b;

    move-result-object v1

    iget v1, v1, Lcom/google/android/material/carousel/b$b;->f:F

    sub-float/2addr v4, v1

    sub-float v5, v4, v10

    iget v6, v2, Lcom/google/android/material/carousel/b;->d:I

    iget v7, v2, Lcom/google/android/material/carousel/b;->e:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v8}, Lcom/google/android/material/carousel/c;->e(Lcom/google/android/material/carousel/b;IIFIII)Lcom/google/android/material/carousel/b;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_6bd

    :cond_62a
    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_62c
    if-ge v6, v3, :cond_6bd

    move/from16 p1, v3

    const/4 v3, 0x1

    invoke-static {v3, v15}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v17

    const/16 v18, 0x1

    move-object/from16 v3, v17

    check-cast v3, Lcom/google/android/material/carousel/b;

    move/from16 v25, v4

    sub-int v4, v5, v6

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    move/from16 v19, v4

    move-object/from16 v4, v17

    check-cast v4, Lcom/google/android/material/carousel/b$b;

    iget v4, v4, Lcom/google/android/material/carousel/b$b;->f:F

    add-float/2addr v7, v4

    add-int/lit8 v4, v19, 0x1

    move/from16 v19, v5

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_685

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/carousel/b$b;

    iget v4, v4, Lcom/google/android/material/carousel/b$b;->c:F

    iget v5, v3, Lcom/google/android/material/carousel/b;->d:I

    add-int/lit8 v5, v5, -0x1

    :goto_662
    if-ltz v5, :cond_67c

    move-object/from16 v26, v1

    iget-object v1, v3, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/carousel/b$b;

    iget v1, v1, Lcom/google/android/material/carousel/b$b;->c:F

    cmpl-float v1, v4, v1

    if-nez v1, :cond_677

    :goto_674
    const/16 v17, 0x1

    goto :goto_680

    :cond_677
    add-int/lit8 v5, v5, -0x1

    move-object/from16 v1, v26

    goto :goto_662

    :cond_67c
    move-object/from16 v26, v1

    const/4 v5, 0x0

    goto :goto_674

    :goto_680
    add-int/lit8 v1, v5, 0x1

    move/from16 v20, v1

    goto :goto_68b

    :cond_685
    move-object/from16 v26, v1

    const/16 v17, 0x1

    const/16 v20, 0x0

    :goto_68b
    add-int v1, v14, v6

    add-int/lit8 v22, v1, 0x1

    add-int v1, v13, v6

    add-int/lit8 v23, v1, 0x1

    sub-float v21, v25, v7

    move-object/from16 v18, v3

    move/from16 v24, v8

    invoke-static/range {v18 .. v24}, Lcom/google/android/material/carousel/c;->e(Lcom/google/android/material/carousel/b;IIFIII)Lcom/google/android/material/carousel/b;

    move-result-object v1

    add-int/lit8 v3, p1, -0x1

    const/16 v16, 0x0

    if-ne v6, v3, :cond_6ad

    cmpl-float v3, v10, v16

    if-lez v3, :cond_6ad

    const/4 v3, 0x0

    invoke-static {v1, v10, v8, v3, v9}, Lcom/google/android/material/carousel/c;->f(Lcom/google/android/material/carousel/b;FIZF)Lcom/google/android/material/carousel/b;

    move-result-object v1

    goto :goto_6ae

    :cond_6ad
    const/4 v3, 0x0

    :goto_6ae
    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    move/from16 v3, p1

    move/from16 v5, v19

    move/from16 v4, v25

    move-object/from16 v1, v26

    goto/16 :goto_62c

    :cond_6bd
    :goto_6bd
    invoke-direct {v11, v2, v12, v15}, Lcom/google/android/material/carousel/c;-><init>(Lcom/google/android/material/carousel/b;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    iput-object v11, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    return-void
.end method

.method public final h1()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    return-void
.end method

.method public final i0(II)V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->m1()V

    return-void
.end method

.method public final i1(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 15

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_be

    if-nez p1, :cond_b

    goto/16 :goto_be

    :cond_b
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    if-nez v0, :cond_12

    invoke-virtual {p0, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->g1(Landroidx/recyclerview/widget/RecyclerView$v;)V

    :cond_12
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    iget-object v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-virtual {v2}, Lcom/google/android/material/carousel/c;->a()Lcom/google/android/material/carousel/b;

    move-result-object v2

    goto :goto_27

    :cond_23
    invoke-virtual {v2}, Lcom/google/android/material/carousel/c;->c()Lcom/google/android/material/carousel/b;

    move-result-object v2

    :goto_27
    iget v2, v2, Lcom/google/android/material/carousel/b;->b:I

    if-gt v0, v2, :cond_2d

    goto/16 :goto_be

    :cond_2d
    iget v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    iget v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->q:I

    iget v3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->r:I

    add-int v4, v0, p1

    if-ge v4, v2, :cond_3a

    sub-int p1, v2, v0

    goto :goto_3e

    :cond_3a
    if-le v4, v3, :cond_3e

    sub-int p1, v3, v0

    :cond_3e
    :goto_3e
    add-int/2addr v0, p1

    iput v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    invoke-virtual {p0, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->l1(Lcom/google/android/material/carousel/c;)V

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v0, v0, Lcom/google/android/material/carousel/b;->a:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->U0(I)F

    move-result v2

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v4

    if-eqz v4, :cond_6d

    iget-object v4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    invoke-virtual {v4}, Lcom/google/android/material/carousel/b;->c()Lcom/google/android/material/carousel/b$b;

    move-result-object v4

    iget v4, v4, Lcom/google/android/material/carousel/b$b;->b:F

    goto :goto_75

    :cond_6d
    iget-object v4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    invoke-virtual {v4}, Lcom/google/android/material/carousel/b;->a()Lcom/google/android/material/carousel/b$b;

    move-result-object v4

    iget v4, v4, Lcom/google/android/material/carousel/b$b;->b:F

    :goto_75
    const v5, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v6, 0x0

    :goto_79
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v7

    if-ge v6, v7, :cond_ba

    invoke-virtual {p0, v6}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {p0, v2, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->P0(FF)F

    move-result v8

    iget-object v9, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget-object v9, v9, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    invoke-static {v9, v8, v1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->b1(Ljava/util/List;FZ)Lcom/google/android/material/carousel/CarouselLayoutManager$b;

    move-result-object v9

    invoke-virtual {p0, v8, v9}, Lcom/google/android/material/carousel/CarouselLayoutManager;->T0(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)F

    move-result v10

    invoke-super {p0, v3, v7}, Landroidx/recyclerview/widget/RecyclerView$o;->A(Landroid/graphics/Rect;Landroid/view/View;)V

    invoke-virtual {p0, v7, v8, v9}, Lcom/google/android/material/carousel/CarouselLayoutManager;->k1(Landroid/view/View;FLcom/google/android/material/carousel/CarouselLayoutManager$b;)V

    iget-object v8, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v8, v7, v3, v0, v10}, Lu8/f;->j(Landroid/view/View;Landroid/graphics/Rect;FF)V

    sub-float v8, v4, v10

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v9, v8, v5

    if-gez v9, :cond_af

    invoke-static {v7}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v5

    iput v5, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->B:I

    move v5, v8

    :cond_af
    iget-object v7, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget v7, v7, Lcom/google/android/material/carousel/b;->a:F

    invoke-virtual {p0, v2, v7}, Lcom/google/android/material/carousel/CarouselLayoutManager;->P0(FF)F

    move-result v2

    add-int/lit8 v6, v6, 0x1

    goto :goto_79

    :cond_ba
    invoke-virtual {p0, p2, p3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->V0(Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V

    return p1

    :cond_be
    :goto_be
    return v1
.end method

.method public final j0()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->m1()V

    return-void
.end method

.method public final j1(I)V
    .registers 4

    const/4 v0, 0x1

    if-eqz p1, :cond_12

    if-ne p1, v0, :cond_6

    goto :goto_12

    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "invalid orientation:"

    invoke-static {p1, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    :goto_12
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    if-eqz v1, :cond_20

    iget v1, v1, Lu8/f;->a:I

    if-eq p1, v1, :cond_1f

    goto :goto_20

    :cond_1f
    return-void

    :cond_20
    :goto_20
    if-eqz p1, :cond_32

    if-ne p1, v0, :cond_2a

    new-instance p1, Lu8/d;

    invoke-direct {p1, p0}, Lu8/d;-><init>(Lcom/google/android/material/carousel/CarouselLayoutManager;)V

    goto :goto_37

    :cond_2a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "invalid orientation"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    new-instance p1, Lu8/e;

    invoke-direct {p1, p0}, Lu8/e;-><init>(Lcom/google/android/material/carousel/CarouselLayoutManager;)V

    :goto_37
    iput-object p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->h1()V

    return-void
.end method

.method public final k(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_12

    goto :goto_25

    :cond_12
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    iget-object v0, v0, Lcom/google/android/material/carousel/c;->a:Lcom/google/android/material/carousel/b;

    iget v0, v0, Lcom/google/android/material/carousel/b;->a:F

    invoke-virtual {p0, p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->m(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v0, p1

    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    int-to-float p1, p1

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1

    :cond_25
    :goto_25
    const/4 p1, 0x0

    return p1
.end method

.method public final k1(Landroid/view/View;FLcom/google/android/material/carousel/CarouselLayoutManager$b;)V
    .registers 12

    instance-of v0, p1, Lu8/h;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p3, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->a:Lcom/google/android/material/carousel/b$b;

    iget v1, v0, Lcom/google/android/material/carousel/b$b;->c:F

    iget-object v2, p3, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->b:Lcom/google/android/material/carousel/b$b;

    iget v3, v2, Lcom/google/android/material/carousel/b$b;->c:F

    iget v0, v0, Lcom/google/android/material/carousel/b$b;->a:F

    iget v2, v2, Lcom/google/android/material/carousel/b$b;->a:F

    invoke-static {v1, v3, v0, v2, p2}, Lo8/a;->b(FFFFF)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v2, v3

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v4, v5, v6, v0}, Lo8/a;->b(FFFFF)F

    move-result v4

    div-float v7, v1, v3

    invoke-static {v5, v7, v5, v6, v0}, Lo8/a;->b(FFFFF)F

    move-result v0

    iget-object v5, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v5, v1, v2, v0, v4}, Lu8/f;->b(FFFF)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p0, p2, p3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->T0(FLcom/google/android/material/carousel/CarouselLayoutManager$b;)F

    move-result p2

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result p3

    div-float/2addr p3, v3

    sub-float p3, p2, p3

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v1, v3

    add-float/2addr v1, p2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v3

    sub-float v2, p2, v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v4, v3

    add-float/2addr v4, p2

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2, v2, p3, v4, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance p3, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v1}, Lu8/f;->d()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v2}, Lu8/f;->g()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v3}, Lu8/f;->e()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v4}, Lu8/f;->c()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {p3, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->t:Lu8/i;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v1, v0, p2, p3}, Lu8/f;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v1, v0, p2, p3}, Lu8/f;->i(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    check-cast p1, Lu8/h;

    invoke-interface {p1, v0}, Lu8/h;->setMaskRectF(Landroid/graphics/RectF;)V

    return-void
.end method

.method public final l(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 2

    iget p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    return p1
.end method

.method public final l0(II)V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->m1()V

    return-void
.end method

.method public final l1(Lcom/google/android/material/carousel/c;)V
    .registers 5

    iget v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->r:I

    iget v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->q:I

    if-gt v0, v1, :cond_18

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p1}, Lcom/google/android/material/carousel/c;->a()Lcom/google/android/material/carousel/b;

    move-result-object p1

    goto :goto_15

    :cond_11
    invoke-virtual {p1}, Lcom/google/android/material/carousel/c;->c()Lcom/google/android/material/carousel/b;

    move-result-object p1

    :goto_15
    iput-object p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    goto :goto_23

    :cond_18
    iget v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    int-to-float v2, v2

    int-to-float v1, v1

    int-to-float v0, v0

    invoke-virtual {p1, v2, v1, v0}, Lcom/google/android/material/carousel/c;->b(FFF)Lcom/google/android/material/carousel/b;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    :goto_23
    iget-object p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->v:Lcom/google/android/material/carousel/b;

    iget-object p1, p1, Lcom/google/android/material/carousel/b;->c:Ljava/util/List;

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->s:Lcom/google/android/material/carousel/CarouselLayoutManager$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager$a;->b:Ljava/util/List;

    return-void
.end method

.method public final m(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 3

    iget p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->r:I

    iget v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->q:I

    sub-int/2addr p1, v0

    return p1
.end method

.method public final m1()V
    .registers 6

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    iget v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->A:I

    if-eq v0, v1, :cond_2c

    iget-object v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    if-nez v2, :cond_d

    goto :goto_2c

    :cond_d
    iget-object v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->t:Lu8/i;

    iget v3, v2, Lu8/i;->c:I

    if-ge v1, v3, :cond_1b

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v3

    iget v4, v2, Lu8/i;->c:I

    if-ge v3, v4, :cond_27

    :cond_1b
    iget v3, v2, Lu8/i;->c:I

    if-lt v1, v3, :cond_2a

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v1

    iget v2, v2, Lu8/i;->c:I

    if-ge v1, v2, :cond_2a

    :cond_27
    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->h1()V

    :cond_2a
    iput v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->A:I

    :cond_2c
    :goto_2c
    return-void
.end method

.method public final n(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_12

    goto :goto_25

    :cond_12
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    iget-object v0, v0, Lcom/google/android/material/carousel/c;->a:Lcom/google/android/material/carousel/b;

    iget v0, v0, Lcom/google/android/material/carousel/b;->a:F

    invoke-virtual {p0, p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->p(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v0, p1

    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    int-to-float p1, p1

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1

    :cond_25
    :goto_25
    const/4 p1, 0x0

    return p1
.end method

.method public final n0(Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 20

    move-object/from16 v0, p0

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_13

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->W0()I

    move-result v1

    int-to-float v1, v1

    const/4 v3, 0x0

    cmpg-float v1, v1, v3

    if-gtz v1, :cond_16

    :cond_13
    const/4 v6, 0x0

    goto/16 :goto_1b4

    :cond_16
    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v1

    iget-object v3, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    const/4 v4, 0x1

    if-nez v3, :cond_21

    const/4 v5, 0x1

    goto :goto_22

    :cond_21
    const/4 v5, 0x0

    :goto_22
    if-nez v5, :cond_2e

    iget-object v3, v3, Lcom/google/android/material/carousel/c;->a:Lcom/google/android/material/carousel/b;

    iget v3, v3, Lcom/google/android/material/carousel/b;->f:I

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->W0()I

    move-result v6

    if-eq v3, v6, :cond_31

    :cond_2e
    invoke-virtual/range {p0 .. p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->g1(Landroidx/recyclerview/widget/RecyclerView$v;)V

    :cond_31
    iget-object v3, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v6

    if-eqz v6, :cond_3e

    invoke-virtual {v3}, Lcom/google/android/material/carousel/c;->a()Lcom/google/android/material/carousel/b;

    move-result-object v3

    goto :goto_42

    :cond_3e
    invoke-virtual {v3}, Lcom/google/android/material/carousel/c;->c()Lcom/google/android/material/carousel/b;

    move-result-object v3

    :goto_42
    if-eqz v6, :cond_49

    invoke-virtual {v3}, Lcom/google/android/material/carousel/b;->c()Lcom/google/android/material/carousel/b$b;

    move-result-object v6

    goto :goto_4d

    :cond_49
    invoke-virtual {v3}, Lcom/google/android/material/carousel/b;->a()Lcom/google/android/material/carousel/b$b;

    move-result-object v6

    :goto_4d
    iget v6, v6, Lcom/google/android/material/carousel/b$b;->a:F

    iget v3, v3, Lcom/google/android/material/carousel/b;->a:F

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v3, v7

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v8

    if-eqz v8, :cond_5c

    add-float/2addr v6, v3

    goto :goto_5d

    :cond_5c
    sub-float/2addr v6, v3

    :goto_5d
    iget-object v3, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v3}, Lu8/f;->f()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v6

    float-to-int v3, v3

    iget-object v6, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v8

    if-eqz v8, :cond_73

    invoke-virtual {v6}, Lcom/google/android/material/carousel/c;->c()Lcom/google/android/material/carousel/b;

    move-result-object v6

    goto :goto_77

    :cond_73
    invoke-virtual {v6}, Lcom/google/android/material/carousel/c;->a()Lcom/google/android/material/carousel/b;

    move-result-object v6

    :goto_77
    if-eqz v8, :cond_7e

    invoke-virtual {v6}, Lcom/google/android/material/carousel/b;->a()Lcom/google/android/material/carousel/b$b;

    move-result-object v9

    goto :goto_82

    :cond_7e
    invoke-virtual {v6}, Lcom/google/android/material/carousel/b;->c()Lcom/google/android/material/carousel/b$b;

    move-result-object v9

    :goto_82
    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v10

    sub-int/2addr v10, v4

    int-to-float v10, v10

    iget v6, v6, Lcom/google/android/material/carousel/b;->a:F

    mul-float v10, v10, v6

    if-eqz v8, :cond_91

    const/high16 v6, -0x40800000    # -1.0f

    goto :goto_93

    :cond_91
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_93
    mul-float v10, v10, v6

    iget v6, v9, Lcom/google/android/material/carousel/b$b;->a:F

    iget-object v11, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v11}, Lu8/f;->f()I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v6, v11

    sub-float/2addr v10, v6

    if-eqz v8, :cond_a4

    const/4 v11, -0x1

    goto :goto_a5

    :cond_a4
    const/4 v11, 0x1

    :goto_a5
    int-to-float v11, v11

    iget v9, v9, Lcom/google/android/material/carousel/b$b;->d:F

    mul-float v11, v11, v9

    div-float/2addr v11, v7

    add-float/2addr v11, v10

    float-to-int v7, v11

    if-eqz v8, :cond_b4

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    goto :goto_b8

    :cond_b4
    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    :goto_b8
    if-eqz v1, :cond_bc

    move v8, v7

    goto :goto_bd

    :cond_bc
    move v8, v3

    :goto_bd
    iput v8, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->q:I

    if-eqz v1, :cond_c2

    move v7, v3

    :cond_c2
    iput v7, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->r:I

    if-eqz v5, :cond_181

    iput v3, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    iget-object v1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v3

    iget v5, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->q:I

    iget v7, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->r:I

    invoke-virtual {v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->d1()Z

    move-result v8

    iget-object v9, v1, Lcom/google/android/material/carousel/c;->b:Ljava/util/List;

    iget-object v10, v1, Lcom/google/android/material/carousel/c;->c:Ljava/util/List;

    iget-object v11, v1, Lcom/google/android/material/carousel/c;->a:Lcom/google/android/material/carousel/b;

    iget v11, v11, Lcom/google/android/material/carousel/b;->a:F

    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_e5
    if-ge v13, v3, :cond_12b

    if-eqz v8, :cond_ef

    sub-int v15, v3, v13

    sub-int/2addr v15, v4

    :goto_ec
    const/16 v16, 0x1

    goto :goto_f1

    :cond_ef
    move v15, v13

    goto :goto_ec

    :goto_f1
    int-to-float v4, v15

    mul-float v4, v4, v11

    if-eqz v8, :cond_f8

    const/4 v6, -0x1

    goto :goto_f9

    :cond_f8
    const/4 v6, 0x1

    :goto_f9
    int-to-float v6, v6

    mul-float v4, v4, v6

    int-to-float v6, v7

    iget v2, v1, Lcom/google/android/material/carousel/c;->g:F

    sub-float/2addr v6, v2

    cmpl-float v2, v4, v6

    if-gtz v2, :cond_10c

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    sub-int v2, v3, v2

    if-lt v13, v2, :cond_126

    :cond_10c
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    const/4 v6, 0x0

    invoke-static {v14, v6, v4}, Landroidx/appcompat/widget/i;->h(III)I

    move-result v4

    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/carousel/b;

    invoke-virtual {v12, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v14, v14, 0x1

    :cond_126
    add-int/lit8 v13, v13, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x1

    goto :goto_e5

    :cond_12b
    const/16 v16, 0x1

    add-int/lit8 v2, v3, -0x1

    const/4 v6, 0x0

    :goto_130
    if-ltz v2, :cond_170

    if-eqz v8, :cond_139

    sub-int v4, v3, v2

    add-int/lit8 v4, v4, -0x1

    goto :goto_13a

    :cond_139
    move v4, v2

    :goto_13a
    int-to-float v7, v4

    mul-float v7, v7, v11

    if-eqz v8, :cond_141

    const/4 v10, -0x1

    goto :goto_142

    :cond_141
    const/4 v10, 0x1

    :goto_142
    int-to-float v10, v10

    mul-float v7, v7, v10

    int-to-float v10, v5

    iget v13, v1, Lcom/google/android/material/carousel/c;->f:F

    add-float/2addr v10, v13

    cmpg-float v7, v7, v10

    if-ltz v7, :cond_153

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_16d

    :cond_153
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    const/4 v10, 0x0

    invoke-static {v6, v10, v7}, Landroidx/appcompat/widget/i;->h(III)I

    move-result v7

    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/android/material/carousel/b;

    invoke-virtual {v12, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    :cond_16d
    add-int/lit8 v2, v2, -0x1

    goto :goto_130

    :cond_170
    iput-object v12, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->x:Ljava/util/HashMap;

    iget v1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->B:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_181

    invoke-virtual {v0, v1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Y0(I)Lcom/google/android/material/carousel/b;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Z0(ILcom/google/android/material/carousel/b;)I

    move-result v1

    iput v1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    :cond_181
    iget v1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    iget v2, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->q:I

    iget v3, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->r:I

    if-ge v1, v2, :cond_18c

    sub-int v6, v2, v1

    goto :goto_192

    :cond_18c
    if-le v1, v3, :cond_191

    sub-int v6, v3, v1

    goto :goto_192

    :cond_191
    const/4 v6, 0x0

    :goto_192
    add-int/2addr v6, v1

    iput v6, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    iget v1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v2

    const/4 v6, 0x0

    invoke-static {v1, v6, v2}, Landroidx/appcompat/widget/i;->h(III)I

    move-result v1

    iput v1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    iget-object v1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    invoke-virtual {v0, v1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->l1(Lcom/google/android/material/carousel/c;)V

    invoke-virtual/range {p0 .. p1}, Landroidx/recyclerview/widget/RecyclerView$o;->q(Landroidx/recyclerview/widget/RecyclerView$v;)V

    invoke-virtual/range {p0 .. p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->V0(Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v1

    iput v1, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->A:I

    return-void

    :goto_1b4
    invoke-virtual/range {p0 .. p1}, Landroidx/recyclerview/widget/RecyclerView$o;->v0(Landroidx/recyclerview/widget/RecyclerView$v;)V

    iput v6, v0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    return-void
.end method

.method public final o(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 2

    iget p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    return p1
.end method

.method public final o0(Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    iput v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    return-void

    :cond_a
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p1

    iput p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->w:I

    return-void
.end method

.method public final p(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 3

    iget p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->r:I

    iget v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->q:I

    sub-int/2addr p1, v0

    return p1
.end method

.method public final s()Landroidx/recyclerview/widget/RecyclerView$p;
    .registers 3

    new-instance v0, Landroidx/recyclerview/widget/RecyclerView$p;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroidx/recyclerview/widget/RecyclerView$p;-><init>(II)V

    return-object v0
.end method

.method public final z0(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/graphics/Rect;ZZ)Z
    .registers 9

    iget-object p3, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    const/4 p4, 0x0

    if-nez p3, :cond_6

    goto :goto_18

    :cond_6
    invoke-static {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p3

    invoke-static {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p5

    invoke-virtual {p0, p5}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Y0(I)Lcom/google/android/material/carousel/b;

    move-result-object p5

    invoke-virtual {p0, p3, p5}, Lcom/google/android/material/carousel/CarouselLayoutManager;->a1(ILcom/google/android/material/carousel/b;)I

    move-result p3

    if-nez p3, :cond_19

    :goto_18
    return p4

    :cond_19
    iget p5, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    iget v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->q:I

    iget v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->r:I

    add-int v2, p5, p3

    if-ge v2, v0, :cond_26

    sub-int p3, v0, p5

    goto :goto_2a

    :cond_26
    if-le v2, v1, :cond_2a

    sub-int p3, v1, p5

    :cond_2a
    :goto_2a
    iget-object v2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    add-int/2addr p5, p3

    int-to-float p3, p5

    int-to-float p5, v0

    int-to-float v0, v1

    invoke-virtual {v2, p3, p5, v0}, Lcom/google/android/material/carousel/c;->b(FFF)Lcom/google/android/material/carousel/b;

    move-result-object p3

    invoke-static {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p2

    invoke-virtual {p0, p2, p3}, Lcom/google/android/material/carousel/CarouselLayoutManager;->a1(ILcom/google/android/material/carousel/b;)I

    move-result p2

    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result p3

    if-eqz p3, :cond_46

    invoke-virtual {p1, p2, p4}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    goto :goto_49

    :cond_46
    invoke-virtual {p1, p4, p2}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    :goto_49
    const/4 p1, 0x1

    return p1
.end method

###### Class com.google.android.material.carousel.CarouselLayoutManager.a (com.google.android.material.carousel.CarouselLayoutManager$a)
.class public final Lcom/google/android/material/carousel/CarouselLayoutManager$a;
.super Landroidx/recyclerview/widget/RecyclerView$n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/graphics/Paint;

.field public b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/material/carousel/b$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$n;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$a;->a:Landroid/graphics/Paint;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$a;->b:Ljava/util/List;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, -0xff01

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public final e(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
    .registers 10

    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07021d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iget-object v6, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$a;->a:Landroid/graphics/Paint;

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$a;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_84

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/carousel/b$b;

    const v2, -0xffff01

    iget v3, v1, Lcom/google/android/material/carousel/b$b;->c:F

    const v4, -0xff01

    invoke-static {v4, v3, v2}, Ll0/a;->c(IFI)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/carousel/CarouselLayoutManager;

    invoke-virtual {v2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v2

    if-eqz v2, :cond_60

    iget v2, v1, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/carousel/CarouselLayoutManager;

    iget-object v3, v3, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v3}, Lu8/f;->g()I

    move-result v3

    int-to-float v3, v3

    iget v4, v1, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/carousel/CarouselLayoutManager;

    iget-object v1, v1, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v1}, Lu8/f;->c()I

    move-result v1

    int-to-float v5, v1

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_82

    :cond_60
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/carousel/CarouselLayoutManager;

    iget-object v2, v2, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v2}, Lu8/f;->d()I

    move-result v2

    int-to-float v2, v2

    iget v3, v1, Lcom/google/android/material/carousel/b$b;->b:F

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/carousel/CarouselLayoutManager;

    iget-object v4, v4, Lcom/google/android/material/carousel/CarouselLayoutManager;->y:Lu8/f;

    invoke-virtual {v4}, Lu8/f;->e()I

    move-result v4

    int-to-float v4, v4

    iget v5, v1, Lcom/google/android/material/carousel/b$b;->b:F

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_82
    move-object p1, v1

    goto :goto_16

    :cond_84
    return-void
.end method

###### Class com.google.android.material.carousel.CarouselLayoutManager.b (com.google.android.material.carousel.CarouselLayoutManager$b)
.class public final Lcom/google/android/material/carousel/CarouselLayoutManager$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Lcom/google/android/material/carousel/b$b;

.field public final b:Lcom/google/android/material/carousel/b$b;


# direct methods
.method public constructor <init>(Lcom/google/android/material/carousel/b$b;Lcom/google/android/material/carousel/b$b;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/google/android/material/carousel/b$b;->a:F

    iget v1, p2, Lcom/google/android/material/carousel/b$b;->a:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_10

    iput-object p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->a:Lcom/google/android/material/carousel/b$b;

    iput-object p2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager$b;->b:Lcom/google/android/material/carousel/b$b;

    return-void

    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

###### Class u8.b (u8.b)
.class public final synthetic Lu8/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic a:Lcom/google/android/material/carousel/CarouselLayoutManager;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/carousel/CarouselLayoutManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu8/b;->a:Lcom/google/android/material/carousel/CarouselLayoutManager;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_a

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_9

    goto :goto_a

    :cond_9
    return-void

    :cond_a
    :goto_a
    new-instance p2, Lah/o;

    const/16 p3, 0x8

    iget-object p4, p0, Lu8/b;->a:Lcom/google/android/material/carousel/CarouselLayoutManager;

    invoke-direct {p2, p4, p3}, Lah/o;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
