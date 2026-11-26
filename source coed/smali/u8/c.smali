###### Class u8.c (u8.c)
.class public final Lu8/c;
.super Landroidx/recyclerview/widget/o;


# instance fields
.field public final synthetic q:Lcom/google/android/material/carousel/CarouselLayoutManager;


# direct methods
.method public constructor <init>(Lcom/google/android/material/carousel/CarouselLayoutManager;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lu8/c;->q:Lcom/google/android/material/carousel/CarouselLayoutManager;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/o;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final a(I)Landroid/graphics/PointF;
    .registers 3

    iget-object v0, p0, Lu8/c;->q:Lcom/google/android/material/carousel/CarouselLayoutManager;

    invoke-virtual {v0, p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->a(I)Landroid/graphics/PointF;

    move-result-object p1

    return-object p1
.end method

.method public final h(ILandroid/view/View;)I
    .registers 4

    iget-object p1, p0, Lu8/c;->q:Lcom/google/android/material/carousel/CarouselLayoutManager;

    iget-object v0, p1, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_20

    :cond_d
    invoke-static {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Y0(I)Lcom/google/android/material/carousel/b;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Z0(ILcom/google/android/material/carousel/b;)I

    move-result p2

    int-to-float p2, p2

    iget p1, p1, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    int-to-float p1, p1

    sub-float/2addr p1, p2

    float-to-int p1, p1

    return p1

    :cond_20
    :goto_20
    const/4 p1, 0x0

    return p1
.end method

.method public final i(ILandroid/view/View;)I
    .registers 4

    iget-object p1, p0, Lu8/c;->q:Lcom/google/android/material/carousel/CarouselLayoutManager;

    iget-object v0, p1, Lcom/google/android/material/carousel/CarouselLayoutManager;->u:Lcom/google/android/material/carousel/c;

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Lcom/google/android/material/carousel/CarouselLayoutManager;->c1()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_20

    :cond_d
    invoke-static {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Y0(I)Lcom/google/android/material/carousel/b;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->Z0(ILcom/google/android/material/carousel/b;)I

    move-result p2

    int-to-float p2, p2

    iget p1, p1, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    int-to-float p1, p1

    sub-float/2addr p1, p2

    float-to-int p1, p1

    return p1

    :cond_20
    :goto_20
    const/4 p1, 0x0

    return p1
.end method
