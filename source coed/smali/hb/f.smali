###### Class hb.f (hb.f)
.class public final Lhb/f;
.super Lhb/a;


# instance fields
.field public final s:Lcb/i;

.field public final t:Lab/e;

.field public final u:Lbb/b;

.field public final v:Lhb/f$a;

.field public final w:Lhb/c;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;ILdb/b;Lcb/i;Lab/e;Lbb/b;Lhb/f$a;)V
    .registers 8

    invoke-direct {p0, p1, p3}, Lhb/a;-><init>(Landroidx/recyclerview/widget/RecyclerView;Ldb/b;)V

    iput-object p4, p0, Lhb/f;->s:Lcb/i;

    iput-object p5, p0, Lhb/f;->t:Lab/e;

    iput-object p6, p0, Lhb/f;->u:Lbb/b;

    iput-object p7, p0, Lhb/f;->v:Lhb/f$a;

    new-instance p1, Lhb/c;

    invoke-direct {p1, p2, p3}, Lhb/c;-><init>(ILdb/b;)V

    iput-object p1, p0, Lhb/f;->w:Lhb/c;

    const/4 p1, -0x2

    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    return-void
.end method


# virtual methods
.method public final a(I)Landroid/graphics/PointF;
    .registers 4

    iget-object p1, p0, Lhb/f;->w:Lhb/c;

    iget p1, p1, Lhb/c;->c:I

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    if-gez p1, :cond_d

    const/high16 p1, -0x40800000    # -1.0f

    goto :goto_f

    :cond_d
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_f
    iget-object v0, p0, Lhb/a;->q:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    invoke-virtual {v0}, Lab/c;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, p1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0

    :cond_20
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public final d()V
    .registers 4

    invoke-super {p0}, Landroidx/recyclerview/widget/o;->d()V

    iget-boolean v0, p0, Lhb/a;->r:Z

    iget-object v1, p0, Lhb/f;->v:Lhb/f$a;

    if-eqz v0, :cond_d

    invoke-interface {v1}, Lhb/f$a;->b()V

    return-void

    :cond_d
    iget-object v0, p0, Lhb/f;->w:Lhb/c;

    const/4 v2, 0x0

    iput v2, v0, Lhb/c;->c:I

    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$y;->b:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_22

    invoke-interface {v1, v0}, Lhb/f$a;->e(Landroid/view/View;)V

    goto :goto_27

    :cond_22
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    invoke-interface {v1, v0}, Lhb/f$a;->a(I)V

    :goto_27
    invoke-interface {v1}, Lhb/f$a;->b()V

    return-void
.end method

.method public final e(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$y$a;)V
    .registers 7

    iget-object v0, p0, Lhb/f;->u:Lbb/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lbb/b;->e(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lbb/b;->a(Landroid/view/View;Landroid/view/View;)I

    move-result p1

    if-nez p1, :cond_e

    return-void

    :cond_e
    iget-object v0, p0, Lhb/a;->q:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    invoke-virtual {v0}, Lab/c;->a()Z

    move-result v0

    if-eqz v0, :cond_1a

    move v1, p1

    const/4 p1, 0x0

    :cond_1a
    mul-int v0, v1, v1

    mul-int v2, p1, p1

    add-int/2addr v2, v0

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-int v0, v2

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/o;->k(I)I

    move-result v0

    iget-object v2, p0, Landroidx/recyclerview/widget/o;->j:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p2, v1, p1, v0, v2}, Landroidx/recyclerview/widget/RecyclerView$y$a;->b(IIILandroid/view/animation/Interpolator;)V

    return-void
.end method

.method public final n(Z)V
    .registers 5

    iget-object v0, p0, Lhb/f;->w:Lhb/c;

    iget v1, v0, Lhb/c;->a:I

    iget-object v2, v0, Lhb/c;->b:Ldb/b;

    invoke-virtual {v2}, Ldb/b;->m()Z

    move-result v2

    if-eq p1, v2, :cond_15

    iget p1, v0, Lhb/c;->c:I

    if-ge p1, v1, :cond_1e

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lhb/c;->c:I

    return-void

    :cond_15
    iget p1, v0, Lhb/c;->c:I

    neg-int v1, v1

    if-le p1, v1, :cond_1e

    add-int/lit8 p1, p1, -0x1

    iput p1, v0, Lhb/c;->c:I

    :cond_1e
    return-void
.end method

.method public final o(ILcb/i;Z)Landroid/view/View;
    .registers 14

    iget-object v0, p0, Lhb/f;->w:Lhb/c;

    invoke-virtual {v0}, Lhb/c;->b()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    goto :goto_2e

    :cond_a
    iget-object v1, p0, Lhb/a;->q:Ldb/b;

    invoke-virtual {v1}, Ldb/b;->m()Z

    move-result v8

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v8, :cond_1c

    iget v5, v0, Lhb/c;->c:I

    if-lez v5, :cond_1a

    :goto_18
    const/4 v6, 0x1

    goto :goto_21

    :cond_1a
    const/4 v6, 0x0

    goto :goto_21

    :cond_1c
    iget v5, v0, Lhb/c;->c:I

    if-gez v5, :cond_1a

    goto :goto_18

    :goto_21
    if-eq v6, v8, :cond_28

    invoke-virtual {v1}, Ldb/b;->c()Landroid/view/View;

    move-result-object v3

    goto :goto_2c

    :cond_28
    invoke-virtual {v1}, Ldb/b;->d()Landroid/view/View;

    move-result-object v3

    :goto_2c
    if-nez v3, :cond_2f

    :goto_2e
    return-object v2

    :cond_2f
    iget-object v4, v1, Ldb/b;->b:Lab/c;

    iget-object v5, v4, Lab/c;->t:Lza/h;

    invoke-static {v3}, Ldb/b;->f(Landroid/view/View;)I

    move-result v7

    move v4, p1

    :goto_38
    if-eq v4, v7, :cond_64

    invoke-virtual {v0}, Lhb/c;->b()Z

    move-result v3

    if-eqz v3, :cond_64

    move-object v3, p2

    invoke-virtual/range {v3 .. v8}, Lcb/i;->a(ILza/h;ZIZ)I

    move-result v4

    const/4 p2, -0x1

    if-ne v4, p2, :cond_49

    goto :goto_65

    :cond_49
    iget-object p2, v1, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p2, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_62

    invoke-static {p2}, Ldb/b;->l(Landroid/view/View;)Z

    move-result v9

    if-nez v9, :cond_58

    goto :goto_62

    :cond_58
    invoke-virtual {v3, v4, v5}, Lcb/i;->c(ILza/h;)V

    invoke-virtual {v0}, Lhb/c;->a()Z

    move-object v2, p2

    if-nez p3, :cond_62

    goto :goto_65

    :cond_62
    :goto_62
    move-object p2, v3

    goto :goto_38

    :cond_64
    move-object v3, p2

    :goto_65
    if-nez v2, :cond_6a

    invoke-virtual {v3, p1, v5}, Lcb/i;->c(ILza/h;)V

    :cond_6a
    return-object v2
.end method

###### Class hb.f.a (hb.f$a)
.class public interface abstract Lhb/f$a;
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

.method public abstract c(I)V
.end method

.method public abstract d(Landroid/view/View;)V
.end method

.method public abstract e(Landroid/view/View;)V
.end method
