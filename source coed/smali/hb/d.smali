###### Class hb.d (hb.d)
.class public final Lhb/d;
.super Lhb/a;


# instance fields
.field public final s:Landroidx/recyclerview/widget/RecyclerView;

.field public final t:I

.field public final u:Lbb/b;

.field public final v:Lhb/d$a;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;IILdb/b;Lbb/b;Lhb/d$a;)V
    .registers 7

    invoke-direct {p0, p1, p4}, Lhb/a;-><init>(Landroidx/recyclerview/widget/RecyclerView;Ldb/b;)V

    iput-object p1, p0, Lhb/d;->s:Landroidx/recyclerview/widget/RecyclerView;

    iput p3, p0, Lhb/d;->t:I

    iput-object p5, p0, Lhb/d;->u:Lbb/b;

    iput-object p6, p0, Lhb/d;->v:Lhb/d$a;

    iput p2, p0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    return-void
.end method


# virtual methods
.method public final a(I)Landroid/graphics/PointF;
    .registers 5

    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$y;->b:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    if-nez v0, :cond_c

    const/4 p1, 0x0

    return-object p1

    :cond_c
    iget-object v0, p0, Lhb/d;->s:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_43

    iget-object v1, p0, Lhb/a;->q:Ldb/b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Ldb/b;->f(Landroid/view/View;)I

    move-result v0

    invoke-virtual {v1}, Ldb/b;->m()Z

    move-result v2

    if-eqz v2, :cond_27

    if-le p1, v0, :cond_2c

    goto :goto_29

    :cond_27
    if-ge p1, v0, :cond_2c

    :goto_29
    const/high16 p1, -0x40800000    # -1.0f

    goto :goto_2e

    :cond_2c
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_2e
    iget-object v0, v1, Ldb/b;->b:Lab/c;

    invoke-virtual {v0}, Lab/c;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3d

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, p1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0

    :cond_3d
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0

    :cond_43
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Required value was null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d()V
    .registers 4

    invoke-super {p0}, Landroidx/recyclerview/widget/o;->d()V

    iget-boolean v0, p0, Lhb/a;->r:Z

    iget-object v1, p0, Lhb/d;->v:Lhb/d$a;

    if-nez v0, :cond_22

    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$y;->b:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1b

    iget v2, p0, Lhb/d;->t:I

    invoke-interface {v1, v2, v0}, Lhb/d$a;->c(ILandroid/view/View;)V

    goto :goto_22

    :cond_1b
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    if-ltz v0, :cond_22

    invoke-interface {v1, v0}, Lhb/d$a;->a(I)V

    :cond_22
    :goto_22
    invoke-interface {v1}, Lhb/d$a;->b()V

    return-void
.end method

.method public final e(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$y$a;)V
    .registers 7

    iget v0, p0, Lhb/d;->t:I

    iget-object v1, p0, Lhb/d;->u:Lbb/b;

    invoke-virtual {v1, v0, p1}, Lbb/b;->e(ILandroid/view/View;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lbb/b;->a(Landroid/view/View;Landroid/view/View;)I

    move-result p1

    if-nez p1, :cond_f

    return-void

    :cond_f
    iget-object v0, p0, Lhb/a;->q:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    invoke-virtual {v0}, Lab/c;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    goto :goto_1d

    :cond_1b
    move v1, p1

    const/4 p1, 0x0

    :goto_1d
    mul-int v0, p1, p1

    mul-int v2, v1, v1

    add-int/2addr v2, v0

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-int v0, v2

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/o;->k(I)I

    move-result v0

    iget-object v2, p0, Landroidx/recyclerview/widget/o;->j:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p2, p1, v1, v0, v2}, Landroidx/recyclerview/widget/RecyclerView$y$a;->b(IIILandroid/view/animation/Interpolator;)V

    return-void
.end method

.method public final j(Landroid/util/DisplayMetrics;)F
    .registers 3

    iget-object v0, p0, Lhb/a;->q:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    iget v0, v0, Lab/c;->u:F

    invoke-super {p0, p1}, Lhb/a;->j(Landroid/util/DisplayMetrics;)F

    move-result p1

    mul-float p1, p1, v0

    return p1
.end method

###### Class hb.d.a (hb.d$a)
.class public interface abstract Lhb/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(I)V
.end method

.method public abstract b()V
.end method

.method public abstract c(ILandroid/view/View;)V
.end method
