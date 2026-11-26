###### Class hb.a (hb.a)
.class public Lhb/a;
.super Landroidx/recyclerview/widget/o;


# instance fields
.field public final q:Ldb/b;

.field public r:Z


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Ldb/b;)V
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/o;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lhb/a;->q:Ldb/b;

    return-void
.end method


# virtual methods
.method public j(Landroid/util/DisplayMetrics;)F
    .registers 3

    iget-object v0, p0, Lhb/a;->q:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    iget v0, v0, Lab/c;->u:F

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/o;->j(Landroid/util/DisplayMetrics;)F

    move-result p1

    mul-float p1, p1, v0

    return p1
.end method

.method public final l(I)I
    .registers 4

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/o;->l(I)I

    move-result v0

    iget-object v1, p0, Lhb/a;->q:Ldb/b;

    iget-object v1, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/t;->l()I

    move-result v1

    if-lez v1, :cond_16

    mul-int/lit8 p1, p1, 0x1e

    div-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :cond_16
    return v0
.end method

.method public final m()V
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lhb/a;->r:Z

    iget-object v0, p0, Lhb/a;->q:Ldb/b;

    iget-object v0, v0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v0, :cond_12

    new-instance v1, Lcom/applovin/impl/mediation/ads/c;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p0, v0}, Lcom/applovin/impl/mediation/ads/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    :cond_12
    return-void
.end method
