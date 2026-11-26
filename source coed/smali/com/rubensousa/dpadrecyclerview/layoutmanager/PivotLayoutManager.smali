###### Class com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager (com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager)
.class public final Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;
.super Landroidx/recyclerview/widget/RecyclerView$o;

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$y$b;


# instance fields
.field public A:Z

.field public B:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

.field public C:Z

.field public D:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;

.field public p:I

.field public final q:Lab/c;

.field public final r:Ldb/b;

.field public final s:Lab/e;

.field public final t:Lbb/b;

.field public final u:Lcb/i;

.field public final v:Lhb/b;

.field public final w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

.field public final x:Ldb/c;

.field public final y:Lcb/f;

.field public final z:Lab/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    new-instance p1, Landroidx/recyclerview/widget/RecyclerView$o$c;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;-><init>(Landroidx/recyclerview/widget/RecyclerView$o$c;)V

    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView$o$c;)V
    .registers 10

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$o;-><init>()V

    new-instance v2, Lab/c;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, v2, Lab/c;->a:I

    iput v0, v2, Lab/c;->b:I

    const v1, 0x800033

    iput v1, v2, Lab/c;->c:I

    sget-object v1, Lza/a;->a:Lza/a;

    iput-object v1, v2, Lab/c;->d:Lza/a;

    iput-boolean v0, v2, Lab/c;->e:Z

    iput-boolean v0, v2, Lab/c;->f:Z

    iput-boolean v0, v2, Lab/c;->g:Z

    iput-boolean v0, v2, Lab/c;->h:Z

    sget-object v1, Lza/l;->a:Lza/l;

    iput-object v1, v2, Lab/c;->i:Lza/l;

    iput-boolean v0, v2, Lab/c;->k:Z

    const/4 v1, 0x4

    iput v1, v2, Lab/c;->n:I

    iput-boolean v0, v2, Lab/c;->o:Z

    const/16 v1, 0xa

    iput v1, v2, Lab/c;->p:I

    const v1, 0x7fffffff

    iput v1, v2, Lab/c;->q:I

    iput-boolean v0, v2, Lab/c;->r:Z

    iput-boolean v0, v2, Lab/c;->s:Z

    sget-object v1, Lza/h;->e:Lza/h$a;

    iput-object v1, v2, Lab/c;->t:Lza/h;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v2, Lab/c;->u:F

    iget v1, p1, Landroidx/recyclerview/widget/RecyclerView$o$c;->b:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v2, Lab/c;->b:I

    iget-object v1, v2, Lab/c;->t:Lza/h;

    iget-object v3, v1, Lza/h;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->clear()V

    iget-object v1, v1, Lza/h;->b:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    iget v1, p1, Landroidx/recyclerview/widget/RecyclerView$o$c;->a:I

    if-eqz v1, :cond_61

    if-ne v1, v0, :cond_59

    goto :goto_61

    :cond_59
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid orientation value. Must be RecyclerView.HORIZONTAL or RecyclerView.VERTICAL"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_61
    :goto_61
    iput v1, v2, Lab/c;->a:I

    iget-boolean p1, p1, Landroidx/recyclerview/widget/RecyclerView$o$c;->c:Z

    iput-boolean p1, v2, Lab/c;->j:Z

    iput-object v2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    new-instance v3, Ldb/b;

    invoke-direct {v3, p0, v2}, Ldb/b;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Lab/c;)V

    iput-object v3, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    new-instance v4, Lab/e;

    invoke-direct {v4, p0, v3}, Lab/e;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;)V

    iput-object v4, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    move-object v6, v3

    new-instance v3, Lbb/b;

    invoke-direct {v3, p0, v6}, Lbb/b;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;)V

    iput-object v3, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->t:Lbb/b;

    move-object v5, v4

    move-object v4, v2

    move-object v2, v6

    new-instance v6, Lcb/i;

    invoke-direct {v6, v4}, Lcb/i;-><init>(Lab/c;)V

    iput-object v6, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->u:Lcb/i;

    new-instance v0, Lhb/b;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lhb/b;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;Lab/c;Lab/e;Lcb/i;)V

    move-object p1, v6

    move-object v6, v2

    move-object v2, v4

    iput-object v0, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    move-object v4, v5

    move-object v5, v0

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    move-object v7, v3

    move-object v3, v2

    move-object v2, v7

    invoke-direct/range {v0 .. v6}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Lbb/b;Lab/c;Lab/e;Lhb/b;Ldb/b;)V

    move-object v2, v3

    move-object v3, v0

    move-object v0, v5

    move-object v5, v4

    iput-object v3, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    new-instance v3, Ldb/c;

    invoke-direct {v3, v6}, Ldb/c;-><init>(Ldb/b;)V

    iput-object v3, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->x:Ldb/c;

    move-object v3, v0

    new-instance v0, Lcb/f;

    move-object v4, v6

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcb/f;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Lab/c;Lhb/b;Ldb/b;Lab/e;Lcb/i;)V

    move-object p1, v0

    move-object v0, v3

    move-object v6, v4

    iput-object p1, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    new-instance v0, Lab/b;

    move-object v4, v5

    move-object v5, v3

    move-object v3, v6

    invoke-direct/range {v0 .. v5}, Lab/b;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Lab/c;Ldb/b;Lab/e;Lhb/b;)V

    iput-object v0, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->z:Lab/b;

    return-void
.end method


# virtual methods
.method public final B0(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 6

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c:Lab/c;

    invoke-virtual {v1}, Lab/c;->b()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 p1, 0x0

    return p1

    :cond_c
    invoke-virtual {v0, p1, p2, p3}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->d(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final C0(I)V
    .registers 5

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    iget-object v1, v0, Lhb/b;->e:Lab/e;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Lab/e;->f(II)Z

    move-result p1

    if-eqz p1, :cond_17

    const/high16 p1, -0x80000000

    iput p1, v1, Lab/e;->f:I

    const/4 p1, 0x1

    iput-boolean p1, v1, Lab/e;->h:Z

    iget-object p1, v0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_17
    return-void
.end method

.method public final D0(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 6

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c:Lab/c;

    invoke-virtual {v1}, Lab/c;->a()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 p1, 0x0

    return p1

    :cond_c
    invoke-virtual {v0, p1, p2, p3}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->d(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final M0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .registers 5

    const/4 p1, 0x0

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    invoke-virtual {v1, p2, p1, v0}, Lhb/b;->c(IIZ)V

    return-void
.end method

.method public final N(Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 3

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->z:Lab/b;

    invoke-virtual {p1, p2}, Lab/b;->b(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final N0(Landroidx/recyclerview/widget/RecyclerView$y;)V
    .registers 6

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    iget-object v1, v0, Lhb/b;->b:Ldb/b;

    const/4 v2, 0x0

    iput-boolean v2, v1, Ldb/b;->f:Z

    iget-object v1, v0, Lhb/b;->k:Lhb/f;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lhb/a;->m()V

    :cond_e
    const/4 v1, 0x0

    iput-object v1, v0, Lhb/b;->k:Lhb/f;

    iget-object v2, v0, Lhb/b;->j:Lhb/d;

    if-eqz v2, :cond_18

    invoke-virtual {v2}, Lhb/a;->m()V

    :cond_18
    iput-object v1, v0, Lhb/b;->j:Lhb/d;

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->N0(Landroidx/recyclerview/widget/RecyclerView$y;)V

    iget-boolean v2, p1, Landroidx/recyclerview/widget/RecyclerView$y;->e:Z

    if-eqz v2, :cond_29

    instance-of v3, p1, Lhb/d;

    if-eqz v3, :cond_29

    move-object v3, p1

    check-cast v3, Lhb/d;

    goto :goto_2a

    :cond_29
    move-object v3, v1

    :goto_2a
    iput-object v3, v0, Lhb/b;->j:Lhb/d;

    if-eqz v2, :cond_35

    instance-of v2, p1, Lhb/f;

    if-eqz v2, :cond_35

    move-object v1, p1

    check-cast v1, Lhb/f;

    :cond_35
    iput-object v1, v0, Lhb/b;->k:Lhb/f;

    return-void
.end method

.method public final O0()Z
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-boolean v0, v0, Ldb/b;->i:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final P0(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 10

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    goto :goto_54

    :cond_8
    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-object v2, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    iget-object v3, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Ldb/b;->a(II)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, -0x1

    if-ne v4, v6, :cond_1c

    move-object v4, v5

    goto :goto_20

    :cond_1c
    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v4

    :goto_20
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-virtual {v0, v7, v6}, Ldb/b;->a(II)I

    move-result v0

    if-ne v0, v6, :cond_2d

    goto :goto_31

    :cond_2d
    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v5

    :goto_31
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    if-eqz v0, :cond_54

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p1

    if-eqz p1, :cond_54

    if-eqz v4, :cond_54

    if-nez v5, :cond_42

    goto :goto_54

    :cond_42
    invoke-virtual {v2, v5}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result p1

    invoke-virtual {v2, v4}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {v2}, Landroidx/recyclerview/widget/t;->l()I

    move-result v0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1

    :cond_54
    :goto_54
    return v1
.end method

.method public final Q()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final Q0(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 10

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_9

    goto/16 :goto_a3

    :cond_9
    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-object v2, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    iget-object v3, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Ldb/b;->a(II)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, -0x1

    if-ne v4, v6, :cond_1d

    move-object v4, v5

    goto :goto_21

    :cond_1d
    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v4

    :goto_21
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-virtual {v0, v7, v6}, Ldb/b;->a(II)I

    move-result v0

    if-ne v0, v6, :cond_2e

    goto :goto_32

    :cond_2e
    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v5

    :goto_32
    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v0, v0, Lab/c;->j:Z

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v3

    if-eqz v3, :cond_a3

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v3

    if-eqz v3, :cond_a3

    if-eqz v4, :cond_a3

    if-nez v5, :cond_47

    goto :goto_a3

    :cond_47
    invoke-static {v4}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v3

    invoke-static {v5}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v4}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v6

    invoke-static {v5}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    if-eqz v0, :cond_6d

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p1

    sub-int/2addr p1, v6

    add-int/lit8 p1, p1, -0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_71

    :cond_6d
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_71
    invoke-virtual {v2, v5}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v0

    invoke-virtual {v2, v4}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {v4}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v1

    invoke-static {v5}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v3

    sub-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    int-to-float v0, v0

    int-to-float v1, v1

    div-float/2addr v0, v1

    int-to-float p1, p1

    mul-float p1, p1, v0

    invoke-virtual {v2}, Landroidx/recyclerview/widget/t;->k()I

    move-result v0

    invoke-virtual {v2, v4}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    add-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1

    :cond_a3
    :goto_a3
    return v1
.end method

.method public final R()Z
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v0, v0, Lab/c;->j:Z

    return v0
.end method

.method public final R0(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 10

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    goto :goto_66

    :cond_8
    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-object v2, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    iget-object v3, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Ldb/b;->a(II)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, -0x1

    if-ne v4, v6, :cond_1c

    move-object v4, v5

    goto :goto_20

    :cond_1c
    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v4

    :goto_20
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-virtual {v0, v7, v6}, Ldb/b;->a(II)I

    move-result v0

    if-ne v0, v6, :cond_2d

    goto :goto_31

    :cond_2d
    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v5

    :goto_31
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    if-eqz v0, :cond_66

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v0

    if-eqz v0, :cond_66

    if-eqz v4, :cond_66

    if-nez v5, :cond_42

    goto :goto_66

    :cond_42
    invoke-virtual {v2, v5}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v0

    invoke-virtual {v2, v4}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v4}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v1

    invoke-static {v5}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    int-to-float v0, v0

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p1

    int-to-float p1, p1

    mul-float v0, v0, p1

    float-to-int p1, v0

    return p1

    :cond_66
    :goto_66
    return v1
.end method

.method public final S0(Lza/l;)V
    .registers 5

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iput-object p1, v0, Lab/c;->i:Lza/l;

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    iget-object v1, v0, Lcb/f;->d:Ldb/b;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_26

    const/4 v2, 0x1

    if-eq p1, v2, :cond_20

    const/4 v2, 0x2

    if-ne p1, v2, :cond_1a

    new-instance p1, Lcb/b;

    invoke-direct {p1, v1}, Lcb/b;-><init>(Ldb/b;)V

    goto :goto_28

    :cond_1a
    new-instance p1, Lcc/h;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_20
    new-instance p1, Lcb/a;

    invoke-direct {p1, v1}, Lcb/a;-><init>(Ldb/b;)V

    goto :goto_28

    :cond_26
    iget-object p1, v0, Lcb/f;->h:Lcb/c;

    :goto_28
    iput-object p1, v0, Lcb/f;->i:Lcb/g;

    return-void
.end method

.method public final T0(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 5

    if-nez p1, :cond_7

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    const/4 v1, 0x0

    iput-object v1, v0, Lcb/f;->j:Landroidx/recyclerview/widget/RecyclerView;

    :cond_7
    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->B:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iput-object p1, v0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    iget-object v1, v0, Lhb/b;->m:Lhb/b$a;

    iget-object v2, v0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v2, :cond_1c

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->k0:Ljava/util/ArrayList;

    if-eqz v2, :cond_1c

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_1c
    if-eqz p1, :cond_21

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->j(Landroidx/recyclerview/widget/RecyclerView$t;)V

    :cond_21
    iput-object p1, v0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iput-object p1, v0, Lab/e;->g:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void
.end method

.method public final Y(Landroidx/recyclerview/widget/RecyclerView$f;)V
    .registers 5

    if-eqz p1, :cond_20

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c()V

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget v0, p1, Lab/e;->d:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    iput v2, p1, Lab/e;->d:I

    iput v1, p1, Lab/e;->e:I

    iput v1, p1, Lab/e;->f:I

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Lab/e;->a()V

    invoke-virtual {p1}, Lab/e;->b()V

    :cond_20
    return-void
.end method

.method public final Z(Landroidx/recyclerview/widget/RecyclerView;Ljava/util/ArrayList;II)Z
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/RecyclerView;",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;II)Z"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p0

    move/from16 v4, p4

    iget-object v5, v3, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    iget-object v6, v5, Lcb/f;->d:Ldb/b;

    iget-object v7, v6, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v8, v5, Lcb/f;->b:Lab/c;

    iget-boolean v9, v8, Lab/c;->l:Z

    const/4 v10, 0x1

    if-nez v9, :cond_25

    iget-boolean v9, v8, Lab/c;->m:Z

    if-nez v9, :cond_29

    iget-object v9, v0, Landroidx/recyclerview/widget/RecyclerView;->N:Landroidx/recyclerview/widget/RecyclerView$l;

    if-eqz v9, :cond_29

    invoke-virtual {v9}, Landroidx/recyclerview/widget/RecyclerView$l;->f()Z

    move-result v9

    if-eqz v9, :cond_29

    :cond_25
    const/16 v18, 0x1

    goto/16 :goto_21f

    :cond_29
    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    move-result v9

    if-eqz v9, :cond_1fa

    iget-object v9, v5, Lcb/f;->c:Lhb/b;

    iget-object v9, v9, Lhb/b;->k:Lhb/f;

    if-eqz v9, :cond_36

    return v10

    :cond_36
    iget-object v9, v5, Lcb/f;->g:Lcb/f$a;

    iget-object v11, v5, Lcb/f;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v12

    if-nez v12, :cond_44

    :cond_40
    :goto_40
    const/16 v18, 0x1

    goto/16 :goto_228

    :cond_44
    invoke-virtual {v0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_55

    invoke-virtual {v6, v0}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    if-eqz v0, :cond_55

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result v0

    goto :goto_56

    :cond_55
    const/4 v0, -0x1

    :goto_56
    invoke-virtual {v11, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v13

    if-eqz v13, :cond_5f

    invoke-virtual {v13, v1, v2, v4}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    :cond_5f
    invoke-virtual {v8}, Lab/c;->b()Z

    move-result v14

    invoke-virtual {v6}, Ldb/b;->m()Z

    move-result v15

    invoke-static {v2, v14, v15}, Lcb/d$a;->a(IZZ)Lcb/d;

    move-result-object v14

    if-nez v14, :cond_6e

    goto :goto_40

    :cond_6e
    sget-object v15, Lcb/d;->c:Lcb/d;

    sget-object v12, Lcb/d;->d:Lcb/d;

    if-eq v14, v12, :cond_76

    if-ne v14, v15, :cond_7b

    :cond_76
    iget v3, v8, Lab/c;->b:I

    if-ne v3, v10, :cond_7b

    goto :goto_40

    :cond_7b
    iget v3, v8, Lab/c;->b:I

    move-object/from16 v16, v9

    sget-object v9, Lcb/d;->b:Lcb/d;

    const/16 v17, 0x0

    if-eq v3, v10, :cond_88

    const/4 v3, -0x1

    if-ne v0, v3, :cond_8c

    :cond_88
    const/16 v18, 0x1

    goto/16 :goto_122

    :cond_8c
    if-eq v14, v12, :cond_90

    if-ne v14, v15, :cond_93

    :cond_90
    const/16 v18, 0x1

    goto :goto_e2

    :cond_93
    invoke-virtual {v6}, Ldb/b;->m()Z

    move-result v3

    if-ne v14, v9, :cond_9c

    :goto_99
    const/16 v18, 0x1

    goto :goto_9e

    :cond_9c
    const/4 v10, 0x0

    goto :goto_99

    :goto_9e
    if-eq v10, v3, :cond_a5

    invoke-virtual {v6}, Ldb/b;->c()Landroid/view/View;

    move-result-object v3

    goto :goto_a9

    :cond_a5
    invoke-virtual {v6}, Ldb/b;->d()Landroid/view/View;

    move-result-object v3

    :goto_a9
    if-nez v3, :cond_ad

    goto/16 :goto_122

    :cond_ad
    invoke-static {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v23

    move/from16 v20, v0

    :goto_b3
    iget-object v3, v5, Lcb/f;->f:Lcb/i;

    iget-object v10, v8, Lab/c;->t:Lza/h;

    if-ne v14, v9, :cond_bc

    const/16 v22, 0x1

    goto :goto_be

    :cond_bc
    const/16 v22, 0x0

    :goto_be
    invoke-virtual {v6}, Ldb/b;->m()Z

    move-result v24

    move-object/from16 v19, v3

    move-object/from16 v21, v10

    invoke-virtual/range {v19 .. v24}, Lcb/i;->a(ILza/h;ZIZ)I

    move-result v3

    invoke-virtual {v11, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v10

    if-nez v10, :cond_d1

    goto :goto_122

    :cond_d1
    invoke-virtual {v10}, Landroid/view/View;->hasFocusable()Z

    move-result v19

    if-eqz v19, :cond_db

    invoke-virtual {v10, v1, v2, v4}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    return v18

    :cond_db
    const/4 v10, -0x1

    if-ne v3, v10, :cond_df

    goto :goto_122

    :cond_df
    move/from16 v20, v3

    goto :goto_b3

    :goto_e2
    invoke-virtual {v6}, Ldb/b;->m()Z

    move-result v3

    if-nez v3, :cond_ee

    if-ne v14, v12, :cond_ec

    :goto_ea
    const/4 v3, 0x1

    goto :goto_f1

    :cond_ec
    const/4 v3, 0x0

    goto :goto_f1

    :cond_ee
    if-ne v14, v15, :cond_ec

    goto :goto_ea

    :goto_f1
    invoke-virtual {v6}, Ldb/b;->m()Z

    move-result v5

    xor-int/2addr v3, v5

    if-eqz v3, :cond_fa

    const/4 v3, 0x1

    goto :goto_fb

    :cond_fa
    const/4 v3, -0x1

    :goto_fb
    add-int/2addr v3, v0

    if-ltz v3, :cond_122

    invoke-virtual {v11}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v5

    if-lt v3, v5, :cond_105

    goto :goto_122

    :cond_105
    invoke-virtual {v6, v0}, Ldb/b;->g(I)I

    move-result v5

    invoke-virtual {v6, v3}, Ldb/b;->g(I)I

    move-result v8

    if-eq v5, v8, :cond_111

    goto/16 :goto_228

    :cond_111
    invoke-virtual {v11, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_118

    goto :goto_122

    :cond_118
    invoke-virtual {v3}, Landroid/view/View;->hasFocusable()Z

    move-result v0

    if-eqz v0, :cond_228

    invoke-virtual {v3, v1, v2, v4}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    return v18

    :cond_122
    :goto_122
    if-nez v13, :cond_126

    goto/16 :goto_228

    :cond_126
    iget-object v3, v6, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eq v13, v3, :cond_13e

    invoke-virtual {v7}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v3

    const/4 v5, 0x0

    :goto_12f
    if-ge v5, v3, :cond_13e

    invoke-virtual {v7, v5}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v8

    if-ne v8, v13, :cond_13b

    move v3, v5

    :goto_138
    move-object/from16 v5, v16

    goto :goto_140

    :cond_13b
    add-int/lit8 v5, v5, 0x1

    goto :goto_12f

    :cond_13e
    const/4 v3, -0x1

    goto :goto_138

    :goto_140
    iget-object v7, v5, Lcb/f$a;->a:Ldb/b;

    iput-object v13, v5, Lcb/f$a;->d:Landroid/view/View;

    iput-object v14, v5, Lcb/f$a;->e:Lcb/d;

    const/4 v8, 0x1

    invoke-virtual {v7, v0, v8}, Ldb/b;->h(IZ)I

    move-result v0

    iput v0, v5, Lcb/f$a;->f:I

    if-eq v14, v9, :cond_154

    if-ne v14, v12, :cond_152

    goto :goto_154

    :cond_152
    const/4 v0, -0x1

    goto :goto_155

    :cond_154
    :goto_154
    const/4 v0, 0x1

    :goto_155
    iput v0, v5, Lcb/f$a;->c:I

    invoke-virtual {v7}, Ldb/b;->m()Z

    move-result v0

    iget-object v8, v7, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    sget-object v10, Lcb/d;->a:Lcb/d;

    if-eqz v0, :cond_166

    if-eq v14, v9, :cond_168

    if-ne v14, v10, :cond_166

    goto :goto_168

    :cond_166
    const/4 v13, -0x1

    goto :goto_16f

    :cond_168
    :goto_168
    iget v0, v5, Lcb/f$a;->c:I

    const/4 v13, -0x1

    mul-int/lit8 v0, v0, -0x1

    iput v0, v5, Lcb/f$a;->c:I

    :goto_16f
    iget v0, v5, Lcb/f$a;->c:I

    if-lez v0, :cond_17c

    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/16 v18, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_17f

    :cond_17c
    const/16 v18, 0x1

    const/4 v0, 0x0

    :goto_17f
    iput v0, v5, Lcb/f$a;->b:I

    if-ne v3, v13, :cond_18f

    iget v0, v5, Lcb/f$a;->c:I

    if-lez v0, :cond_188

    goto :goto_19e

    :cond_188
    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    add-int/lit8 v17, v0, -0x1

    goto :goto_19e

    :cond_18f
    invoke-virtual {v7}, Ldb/b;->m()Z

    move-result v0

    if-eqz v0, :cond_19a

    iget v0, v5, Lcb/f$a;->c:I

    sub-int v17, v3, v0

    goto :goto_19e

    :cond_19a
    iget v0, v5, Lcb/f$a;->c:I

    add-int v17, v3, v0

    :goto_19e
    iget v0, v5, Lcb/f$a;->c:I

    move/from16 v3, v17

    :goto_1a2
    iget v7, v5, Lcb/f$a;->b:I

    if-gt v3, v7, :cond_1a8

    if-gtz v0, :cond_1ac

    :cond_1a8
    if-lt v3, v7, :cond_40

    if-gez v0, :cond_40

    :cond_1ac
    invoke-virtual {v11, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_1e1

    invoke-static {v7}, Ldb/b;->l(Landroid/view/View;)Z

    move-result v8

    if-nez v8, :cond_1b9

    goto :goto_1e1

    :cond_1b9
    iget-object v8, v5, Lcb/f$a;->d:Landroid/view/View;

    if-nez v8, :cond_1c2

    invoke-virtual {v7, v1, v2, v4}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    const/4 v8, 0x1

    return v8

    :cond_1c2
    const/4 v8, 0x1

    invoke-static {v7}, Ldb/b;->b(Landroid/view/View;)I

    move-result v13

    if-ltz v13, :cond_1e1

    invoke-virtual {v6, v13, v8}, Ldb/b;->h(IZ)I

    move-result v13

    iget-object v8, v5, Lcb/f$a;->e:Lcb/d;

    if-ne v8, v9, :cond_1d5

    invoke-virtual {v7, v1, v2, v4}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    goto :goto_1e1

    :cond_1d5
    if-ne v8, v10, :cond_1db

    invoke-virtual {v7, v1, v2, v4}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    goto :goto_1e1

    :cond_1db
    if-ne v8, v12, :cond_1eb

    iget v8, v5, Lcb/f$a;->f:I

    if-ne v13, v8, :cond_1e3

    :cond_1e1
    :goto_1e1
    add-int/2addr v3, v0

    goto :goto_1a2

    :cond_1e3
    if-ge v13, v8, :cond_1e7

    goto/16 :goto_40

    :cond_1e7
    invoke-virtual {v7, v1, v2, v4}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    goto :goto_1e1

    :cond_1eb
    if-ne v8, v15, :cond_1e1

    iget v8, v5, Lcb/f$a;->f:I

    if-ne v13, v8, :cond_1f2

    goto :goto_1e1

    :cond_1f2
    if-le v13, v8, :cond_1f6

    goto/16 :goto_40

    :cond_1f6
    invoke-virtual {v7, v1, v2, v4}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    goto :goto_1e1

    :cond_1fa
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    iget-object v5, v5, Lcb/f;->e:Lab/e;

    iget v5, v5, Lab/e;->d:I

    invoke-virtual {v7, v5}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_20b

    invoke-virtual {v5, v1, v2, v4}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    :cond_20b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-eq v2, v3, :cond_213

    goto/16 :goto_40

    :cond_213
    invoke-virtual {v0}, Landroid/view/View;->isFocusable()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v18, 0x1

    return v18

    :goto_21f
    invoke-virtual {v0}, Landroid/view/View;->isFocusable()Z

    move-result v2

    if-eqz v2, :cond_228

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_228
    :goto_228
    return v18
.end method

.method public final a(I)Landroid/graphics/PointF;
    .registers 5

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    if-nez v0, :cond_7

    goto :goto_12

    :cond_7
    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-object v0, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_14

    :goto_12
    const/4 p1, 0x0

    return-object p1

    :cond_14
    invoke-static {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->L(Landroid/view/View;)I

    move-result v0

    const/4 v2, 0x1

    if-ge p1, v0, :cond_1c

    const/4 v1, 0x1

    :cond_1c
    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v0, p1, Lab/c;->j:Z

    if-eq v1, v0, :cond_23

    const/4 v2, -0x1

    :cond_23
    invoke-virtual {p1}, Lab/c;->a()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_31

    new-instance p1, Landroid/graphics/PointF;

    int-to-float v1, v2

    invoke-direct {p1, v1, v0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p1

    :cond_31
    new-instance p1, Landroid/graphics/PointF;

    int-to-float v1, v2

    invoke-direct {p1, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p1
.end method

.method public final a0(Landroidx/recyclerview/widget/RecyclerView;)V
    .registers 4

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_9
    if-eqz p1, :cond_1f

    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1f

    instance-of v1, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_18

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, v0, Lcb/f;->j:Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_1f

    :cond_18
    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_9

    :cond_1f
    :goto_1f
    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean p1, p1, Lab/c;->v:Z

    if-eqz p1, :cond_28

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_28
    return-void
.end method

.method public final b0(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$v;)V
    .registers 4

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    const/4 v0, 0x0

    iput-object v0, p1, Lcb/f;->j:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean p1, p1, Lab/c;->v:Z

    if-eqz p1, :cond_16

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$o;->v0(Landroidx/recyclerview/widget/RecyclerView$v;)V

    iget-object p1, p2, Landroidx/recyclerview/widget/RecyclerView$v;->a:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$v;->g()V

    :cond_16
    return-void
.end method

.method public final e()Z
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    invoke-virtual {v0}, Lab/c;->a()Z

    move-result v0

    return v0
.end method

.method public final e0(Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Lu0/b;)V
    .registers 12

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->z:Lab/b;

    iget-object v0, p1, Lab/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v0

    iget-object v1, p1, Lab/b;->c:Ldb/b;

    invoke-virtual {v1}, Ldb/b;->m()Z

    move-result v2

    iget-object v3, p1, Lab/b;->b:Lab/c;

    iget-boolean v4, v3, Lab/c;->e:Z

    const/16 v5, 0x17

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_20

    if-le v0, v7, :cond_43

    invoke-virtual {v1, v6}, Ldb/b;->k(I)Z

    move-result v4

    if-nez v4, :cond_43

    :cond_20
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v5, :cond_3b

    invoke-virtual {v3}, Lab/c;->a()Z

    move-result v4

    if-eqz v4, :cond_35

    if-eqz v2, :cond_2f

    sget-object v4, Lu0/b$a;->o:Lu0/b$a;

    goto :goto_31

    :cond_2f
    sget-object v4, Lu0/b$a;->m:Lu0/b$a;

    :goto_31
    invoke-virtual {p3, v4}, Lu0/b;->b(Lu0/b$a;)V

    goto :goto_40

    :cond_35
    sget-object v4, Lu0/b$a;->l:Lu0/b$a;

    invoke-virtual {p3, v4}, Lu0/b;->b(Lu0/b$a;)V

    goto :goto_40

    :cond_3b
    const/16 v4, 0x2000

    invoke-virtual {p3, v4}, Lu0/b;->a(I)V

    :goto_40
    invoke-virtual {p3, v7}, Lu0/b;->q(Z)V

    :cond_43
    iget-boolean v4, v3, Lab/c;->f:Z

    if-eqz v4, :cond_50

    if-le v0, v7, :cond_73

    sub-int/2addr v0, v7

    invoke-virtual {v1, v0}, Ldb/b;->k(I)Z

    move-result v0

    if-nez v0, :cond_73

    :cond_50
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v5, :cond_6b

    invoke-virtual {v3}, Lab/c;->a()Z

    move-result v0

    if-eqz v0, :cond_65

    if-eqz v2, :cond_5f

    sget-object v0, Lu0/b$a;->m:Lu0/b$a;

    goto :goto_61

    :cond_5f
    sget-object v0, Lu0/b$a;->o:Lu0/b$a;

    :goto_61
    invoke-virtual {p3, v0}, Lu0/b;->b(Lu0/b$a;)V

    goto :goto_70

    :cond_65
    sget-object v0, Lu0/b$a;->n:Lu0/b$a;

    invoke-virtual {p3, v0}, Lu0/b;->b(Lu0/b$a;)V

    goto :goto_70

    :cond_6b
    const/16 v0, 0x1000

    invoke-virtual {p3, v0}, Lu0/b;->a(I)V

    :goto_70
    invoke-virtual {p3, v7}, Lu0/b;->q(Z)V

    :cond_73
    invoke-virtual {p1, p2}, Lab/b;->b(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result v0

    invoke-virtual {p1, p2}, Lab/b;->a(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    invoke-static {v0, p1, v6}, Lu0/b$f;->a(III)Lu0/b$f;

    move-result-object p1

    invoke-virtual {p3, p1}, Lu0/b;->k(Lu0/b$f;)V

    return-void
.end method

.method public final f()Z
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    invoke-virtual {v0}, Lab/c;->b()Z

    move-result v0

    return v0
.end method

.method public final g(Landroidx/recyclerview/widget/RecyclerView$p;)Z
    .registers 2

    instance-of p1, p1, Lab/a;

    return p1
.end method

.method public final g0(Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Landroid/view/View;Lu0/b;)V
    .registers 7

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->z:Lab/b;

    iget-object p1, p1, Lab/b;->c:Ldb/b;

    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    instance-of p3, p2, Lab/a;

    if-nez p3, :cond_d

    return-void

    :cond_d
    check-cast p2, Lab/a;

    iget-object p3, p2, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result p3

    invoke-virtual {p1, p3}, Ldb/b;->g(I)I

    move-result p3

    iget-object p1, p1, Ldb/b;->b:Lab/c;

    invoke-virtual {p1}, Lab/c;->a()Z

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_2f

    iget p1, p2, Lab/a;->g:I

    iget p2, p2, Lab/a;->f:I

    invoke-static {p1, p2, p3, v1, v0}, Lu0/b$g;->a(IIIIZ)Lu0/b$g;

    move-result-object p1

    invoke-virtual {p4, p1}, Lu0/b;->l(Lu0/b$g;)V

    return-void

    :cond_2f
    iget p1, p2, Lab/a;->g:I

    iget p2, p2, Lab/a;->f:I

    invoke-static {p3, v1, p1, p2, v0}, Lu0/b$g;->a(IIIIZ)Lu0/b$g;

    move-result-object p1

    invoke-virtual {p4, p1}, Lu0/b;->l(Lu0/b$g;)V

    return-void
.end method

.method public final h0(ILandroid/view/View;)Landroid/view/View;
    .registers 16

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->B:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    iget-object v2, v1, Lcb/f;->e:Lab/e;

    iget-object v3, v1, Lcb/f;->d:Ldb/b;

    iget-object v4, v1, Lcb/f;->c:Lhb/b;

    iget-object v5, v1, Lcb/f;->b:Lab/c;

    if-nez v0, :cond_10

    goto/16 :goto_115

    :cond_10
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getDescendantFocusability()I

    move-result v6

    const/high16 v7, 0x60000

    const/4 v8, 0x0

    if-ne v6, v7, :cond_25

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-interface {v0, p2, p1}, Landroid/view/ViewParent;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_24
    return-object v8

    :cond_25
    iget-boolean v6, v5, Lab/c;->m:Z

    if-nez v6, :cond_34

    iget-object v6, v0, Landroidx/recyclerview/widget/RecyclerView;->N:Landroidx/recyclerview/widget/RecyclerView$l;

    if-eqz v6, :cond_34

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$l;->f()Z

    move-result v6

    if-eqz v6, :cond_34

    return-object p2

    :cond_34
    iget-object v6, v3, Ldb/b;->b:Lab/c;

    invoke-virtual {v6}, Lab/c;->b()Z

    move-result v6

    invoke-virtual {v3}, Ldb/b;->m()Z

    move-result v3

    invoke-static {p1, v6, v3}, Lcb/d$a;->a(IZZ)Lcb/d;

    move-result-object v3

    if-nez v3, :cond_46

    goto/16 :goto_115

    :cond_46
    iget v6, v5, Lab/c;->q:I

    const v7, 0x7fffffff

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eq v6, v7, :cond_86

    iget-object v6, v4, Lhb/b;->l:Lhb/e;

    invoke-virtual {v6}, Lhb/e;->b()Z

    move-result v11

    if-nez v11, :cond_58

    goto :goto_86

    :cond_58
    iget-object v11, v6, Lhb/e;->c:Ldb/b;

    invoke-virtual {v11}, Ldb/b;->m()Z

    move-result v11

    sget-object v12, Lcb/d;->d:Lcb/d;

    if-eq v3, v12, :cond_74

    sget-object v12, Lcb/d;->c:Lcb/d;

    if-ne v3, v12, :cond_67

    goto :goto_74

    :cond_67
    sget-object v12, Lcb/d;->b:Lcb/d;

    if-ne v3, v12, :cond_6d

    const/4 v12, 0x1

    goto :goto_6e

    :cond_6d
    const/4 v12, 0x0

    :goto_6e
    if-eq v12, v11, :cond_72

    const/4 v11, 0x1

    goto :goto_75

    :cond_72
    const/4 v11, -0x1

    goto :goto_75

    :cond_74
    :goto_74
    const/4 v11, 0x0

    :goto_75
    invoke-virtual {v6, v11}, Lhb/e;->a(I)V

    iget-object v11, v6, Lhb/e;->d:Ljava/util/LinkedList;

    invoke-virtual {v11}, Ljava/util/LinkedList;->size()I

    move-result v11

    iget-object v6, v6, Lhb/e;->a:Lab/c;

    iget v6, v6, Lab/c;->q:I

    if-ne v11, v6, :cond_86

    goto/16 :goto_115

    :cond_86
    :goto_86
    iget-object v6, v1, Lcb/f;->i:Lcb/g;

    iget v11, v2, Lab/e;->d:I

    invoke-interface {v6, v0, p2, v11, p1}, Lcb/g;->a(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;Landroid/view/View;II)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_9d

    iget p1, v5, Lab/c;->q:I

    if-eq p1, v7, :cond_9c

    invoke-virtual {v4, v6}, Lhb/b;->a(Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_9c

    goto/16 :goto_115

    :cond_9c
    return-object v6

    :cond_9d
    iget-object v7, v1, Lcb/f;->i:Lcb/g;

    iget-object v1, v1, Lcb/f;->h:Lcb/c;

    if-eq v7, v1, :cond_af

    iget v2, v2, Lab/e;->d:I

    invoke-virtual {v1, v0, p2, v2, p1}, Lcb/c;->a(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;Landroid/view/View;II)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_af

    invoke-virtual {v4, v1}, Lhb/b;->a(Landroid/view/View;)Z

    return-object v1

    :cond_af
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result v1

    if-eqz v1, :cond_b7

    const/4 v1, 0x1

    goto :goto_b8

    :cond_b7
    const/4 v1, 0x0

    :goto_b8
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-eqz v2, :cond_f0

    if-eq v2, v9, :cond_da

    const/4 v3, 0x2

    if-eq v2, v3, :cond_d3

    const/4 v3, 0x3

    if-ne v2, v3, :cond_cd

    if-nez v1, :cond_105

    iget-boolean v1, v5, Lab/c;->h:Z

    if-nez v1, :cond_106

    goto :goto_105

    :cond_cd
    new-instance p1, Lcc/h;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_d3
    if-nez v1, :cond_105

    iget-boolean v1, v5, Lab/c;->g:Z

    if-nez v1, :cond_106

    goto :goto_105

    :cond_da
    if-nez v1, :cond_e0

    iget-boolean v1, v5, Lab/c;->f:Z

    if-nez v1, :cond_e1

    :cond_e0
    move-object v6, p2

    :cond_e1
    iget-boolean v1, v5, Lab/c;->k:Z

    if-eqz v1, :cond_106

    iget v1, v5, Lab/c;->p:I

    if-lez v1, :cond_106

    invoke-virtual {v4, v9, v10}, Lhb/b;->b(ZZ)Z

    move-result v1

    if-eqz v1, :cond_106

    goto :goto_105

    :cond_f0
    if-nez v1, :cond_f6

    iget-boolean v1, v5, Lab/c;->e:Z

    if-nez v1, :cond_f7

    :cond_f6
    move-object v6, p2

    :cond_f7
    iget-boolean v1, v5, Lab/c;->k:Z

    if-eqz v1, :cond_106

    iget v1, v5, Lab/c;->p:I

    if-lez v1, :cond_106

    invoke-virtual {v4, v10, v10}, Lhb/b;->b(ZZ)Z

    move-result v1

    if-eqz v1, :cond_106

    :cond_105
    :goto_105
    move-object v6, p2

    :cond_106
    if-eqz v6, :cond_109

    return-object v6

    :cond_109
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_113

    invoke-interface {v0, p2, p1}, Landroid/view/ViewParent;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object v8

    :cond_113
    if-nez v8, :cond_116

    :goto_115
    return-object p2

    :cond_116
    return-object v8
.end method

.method public final i(IILandroidx/recyclerview/widget/RecyclerView$z;Landroidx/recyclerview/widget/m$b;)V
    .registers 12

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->x:Ldb/c;

    iget-object v0, v0, Ldb/c;->a:Ldb/b;

    iget-object v1, v0, Ldb/b;->b:Lab/c;

    invoke-virtual {v1}, Lab/c;->b()Z

    move-result v2

    if-eqz v2, :cond_d

    move p1, p2

    :cond_d
    iget-object p2, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result p2

    if-eqz p2, :cond_87

    if-nez p1, :cond_19

    goto/16 :goto_87

    :cond_19
    const/4 p2, 0x1

    const/4 v2, 0x2

    if-lez p1, :cond_1f

    const/4 p1, 0x2

    goto :goto_20

    :cond_1f
    const/4 p1, 0x1

    :goto_20
    if-ne p1, v2, :cond_24

    const/4 v3, 0x2

    goto :goto_25

    :cond_24
    const/4 v3, 0x1

    :goto_25
    invoke-virtual {v0}, Ldb/b;->m()Z

    move-result v4

    if-eqz v4, :cond_2f

    if-ne v3, p2, :cond_2e

    const/4 p2, 0x2

    :cond_2e
    move v3, p2

    :cond_2f
    invoke-static {v3}, Landroidx/appcompat/widget/x;->b(I)I

    move-result p2

    if-ne p1, v2, :cond_3a

    invoke-virtual {v0}, Ldb/b;->c()Landroid/view/View;

    move-result-object v3

    goto :goto_3e

    :cond_3a
    invoke-virtual {v0}, Ldb/b;->d()Landroid/view/View;

    move-result-object v3

    :goto_3e
    if-nez v3, :cond_41

    goto :goto_87

    :cond_41
    invoke-static {v3}, Ldb/b;->f(Landroid/view/View;)I

    move-result v4

    add-int/2addr v4, p2

    iget v5, v1, Lab/c;->b:I

    if-ne p1, v2, :cond_58

    iget-object p1, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result p1

    iget-object v0, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/t;->g()I

    move-result v0

    sub-int/2addr p1, v0

    goto :goto_66

    :cond_58
    iget-object p1, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result p1

    neg-int p1, p1

    iget-object v0, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/t;->k()I

    move-result v0

    add-int/2addr p1, v0

    :goto_66
    const/4 v0, 0x0

    move v3, v5

    const/4 v2, 0x0

    :goto_69
    if-ge v2, v5, :cond_87

    if-ltz v4, :cond_87

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v6

    if-ge v4, v6, :cond_87

    if-lez v3, :cond_87

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {p4, v4, v6}, Landroidx/recyclerview/widget/m$b;->a(II)V

    iget-object v6, v1, Lab/c;->t:Lza/h;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v3, v3, -0x1

    add-int/2addr v4, p2

    add-int/lit8 v2, v2, 0x1

    goto :goto_69

    :cond_87
    :goto_87
    return-void
.end method

.method public final i0(II)V
    .registers 7

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    iget-object v0, v0, Lab/c;->t:Lza/h;

    iget-object v1, v0, Lza/h;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, v0, Lza/h;->b:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    iget v1, v0, Lab/e;->d:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_28

    iget v2, v0, Lab/e;->f:I

    const/high16 v3, -0x80000000

    if-eq v2, v3, :cond_28

    add-int/2addr v1, v2

    if-gt p1, v1, :cond_28

    add-int/2addr v2, p2

    iput v2, v0, Lab/e;->f:I

    :cond_28
    return-void
.end method

.method public final j(ILandroidx/recyclerview/widget/m$b;)V
    .registers 8

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v0, v0, Lab/c;->n:I

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget v1, v1, Lab/e;->d:I

    iget-object v2, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->x:Ldb/c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v0, :cond_2f

    if-nez p1, :cond_12

    goto :goto_2f

    :cond_12
    add-int/lit8 v2, v0, -0x1

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    sub-int v2, p1, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v3, v1

    :goto_23
    if-ge v3, p1, :cond_2f

    add-int v4, v1, v0

    if-ge v3, v4, :cond_2f

    invoke-virtual {p2, v3, v2}, Landroidx/recyclerview/widget/m$b;->a(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    :cond_2f
    :goto_2f
    return-void
.end method

.method public final j0()V
    .registers 3

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    iget-object v0, v0, Lab/c;->t:Lza/h;

    iget-object v1, v0, Lza/h;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, v0, Lza/h;->b:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    const/4 v1, 0x0

    iput v1, v0, Lab/e;->f:I

    return-void
.end method

.method public final k(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 2

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->P0(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final k0(II)V
    .registers 7

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    iget-object v0, v0, Lab/c;->t:Lza/h;

    iget-object v1, v0, Lza/h;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, v0, Lza/h;->b:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    iget v1, v0, Lab/e;->d:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_41

    iget v2, v0, Lab/e;->f:I

    const/high16 v3, -0x80000000

    if-eq v2, v3, :cond_41

    add-int/2addr v1, v2

    if-gt p1, v1, :cond_2e

    add-int/lit8 v3, p1, 0x1

    if-ge v1, v3, :cond_2e

    sub-int/2addr p2, p1

    add-int/2addr p2, v2

    iput p2, v0, Lab/e;->f:I

    return-void

    :cond_2e
    if-ge p1, v1, :cond_39

    add-int/lit8 v3, v1, -0x1

    if-le p2, v3, :cond_39

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lab/e;->f:I

    return-void

    :cond_39
    if-le p1, v1, :cond_41

    if-ge p2, v1, :cond_41

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lab/e;->f:I

    :cond_41
    return-void
.end method

.method public final l(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 2

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->Q0(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final l0(II)V
    .registers 9

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    iget-object v0, v0, Lab/c;->t:Lza/h;

    iget-object v1, v0, Lza/h;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, v0, Lza/h;->b:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    iget v1, v0, Lab/e;->d:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_55

    iget v3, v0, Lab/e;->f:I

    const/high16 v4, -0x80000000

    if-eq v3, v4, :cond_55

    add-int/2addr v1, v3

    if-le p1, v1, :cond_26

    goto :goto_55

    :cond_26
    add-int v5, p1, p2

    if-le v5, v1, :cond_52

    sub-int/2addr p1, v1

    add-int/2addr p1, v3

    iput p1, v0, Lab/e;->f:I

    iget-object p1, v0, Lab/e;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result p1

    iget p2, v0, Lab/e;->d:I

    iget v1, v0, Lab/e;->f:I

    add-int/2addr v1, p2

    const/4 v3, 0x1

    if-nez p1, :cond_3d

    goto :goto_47

    :cond_3d
    sub-int/2addr p1, v3

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_47
    iput v2, v0, Lab/e;->d:I

    if-eq v2, p2, :cond_4d

    iput-boolean v3, v0, Lab/e;->h:Z

    :cond_4d
    iput v4, v0, Lab/e;->f:I

    iput-boolean v3, v0, Lab/e;->h:Z

    return-void

    :cond_52
    sub-int/2addr v3, p2

    iput v3, v0, Lab/e;->f:I

    :cond_55
    :goto_55
    return-void
.end method

.method public final m(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 2

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->R0(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final n(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 2

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->P0(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final n0(Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->P()Z

    move-result v1

    iput-boolean v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->A:Z

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-boolean v1, v1, Ldb/b;->f:Z

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v1, :cond_23

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    iget-object v2, v1, Lhb/b;->b:Ldb/b;

    iput-boolean v9, v2, Ldb/b;->f:Z

    iget-object v2, v1, Lhb/b;->j:Lhb/d;

    if-eqz v2, :cond_21

    invoke-virtual {v2}, Lhb/a;->m()V

    :cond_21
    iput-object v8, v1, Lhb/b;->j:Lhb/d;

    :cond_23
    iget-object v10, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v1, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v11, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c:Lab/c;

    iget-object v12, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->f:Ldb/b;

    iget-object v13, v12, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v14, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->d:Lab/e;

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v2

    const/4 v15, -0x1

    const/4 v7, 0x1

    if-nez v2, :cond_48

    invoke-virtual {v13}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v2

    if-nez v2, :cond_69

    iget v2, v14, Lab/e;->d:I

    if-eq v2, v15, :cond_43

    iput-boolean v7, v14, Lab/e;->h:Z

    :cond_43
    iput v15, v14, Lab/e;->d:I

    iput v9, v14, Lab/e;->f:I

    goto :goto_69

    :cond_48
    iget v2, v14, Lab/e;->d:I

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v3

    if-lt v2, v3, :cond_5b

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v2

    sub-int/2addr v2, v7

    invoke-virtual {v14, v2, v9}, Lab/e;->f(II)Z

    iput-boolean v7, v14, Lab/e;->h:Z

    goto :goto_69

    :cond_5b
    iget v2, v14, Lab/e;->d:I

    if-ne v2, v15, :cond_69

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v2

    if-lez v2, :cond_69

    iput-boolean v7, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->l:Z

    iput-boolean v7, v14, Lab/e;->h:Z

    :cond_69
    :goto_69
    sget v2, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    iput-boolean v7, v12, Ldb/b;->g:Z

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v2

    if-eqz v2, :cond_77

    iget-boolean v2, v11, Lab/c;->s:Z

    if-nez v2, :cond_7a

    :cond_77
    move-object v2, v8

    goto/16 :goto_5db

    :cond_7a
    iget v2, v14, Lab/e;->d:I

    const/high16 v3, -0x80000000

    if-eq v2, v15, :cond_a5

    iget v4, v14, Lab/e;->f:I

    if-eq v4, v3, :cond_a5

    if-eqz v4, :cond_a5

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v2

    iget v4, v14, Lab/e;->d:I

    iget v15, v14, Lab/e;->f:I

    add-int/2addr v15, v4

    if-nez v2, :cond_93

    const/4 v2, -0x1

    goto :goto_9c

    :cond_93
    sub-int/2addr v2, v7

    invoke-static {v2, v15}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_9c
    iput v2, v14, Lab/e;->d:I

    if-eq v2, v4, :cond_a2

    iput-boolean v7, v14, Lab/e;->h:Z

    :cond_a2
    iput v9, v14, Lab/e;->e:I

    goto :goto_b8

    :cond_a5
    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result v4

    if-nez v4, :cond_ad

    const/4 v2, -0x1

    goto :goto_b6

    :cond_ad
    sub-int/2addr v4, v7

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_b6
    iput v2, v14, Lab/e;->d:I

    :goto_b8
    iput v9, v14, Lab/e;->f:I

    iget-object v2, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->i:Ldb/h;

    invoke-virtual {v2, v6}, Ldb/h;->i(Landroidx/recyclerview/widget/RecyclerView$z;)V

    iget-boolean v2, v6, Landroidx/recyclerview/widget/RecyclerView$z;->g:Z

    const v15, 0x7fffffff

    if-eqz v2, :cond_227

    iget v2, v14, Lab/e;->d:I

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v1

    if-nez v1, :cond_d1

    move-object v2, v8

    goto/16 :goto_5e3

    :cond_d1
    iget-object v1, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->i:Ldb/h;

    iget-object v10, v1, Ldb/h;->h:Ldb/d;

    iget-object v11, v1, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v12, v1, Ldb/h;->g:Ldb/g;

    iget-object v13, v1, Ldb/h;->j:Lgb/a;

    iput-object v5, v13, Lgb/a;->a:Landroidx/recyclerview/widget/RecyclerView$v;

    iget-object v14, v1, Ldb/h;->b:Ldb/b;

    iget-object v8, v14, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v4

    invoke-virtual {v8, v9}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_ed

    goto/16 :goto_220

    :cond_ed
    add-int/lit8 v3, v4, -0x1

    invoke-virtual {v8, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_f7

    goto/16 :goto_220

    :cond_f7
    invoke-virtual {v14, v7}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v8

    if-eqz v8, :cond_102

    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView$d0;->getOldPosition()I

    move-result v8

    goto :goto_103

    :cond_102
    const/4 v8, -0x1

    :goto_103
    invoke-virtual {v14, v3}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v20

    if-eqz v20, :cond_110

    invoke-virtual/range {v20 .. v20}, Landroidx/recyclerview/widget/RecyclerView$d0;->getOldPosition()I

    move-result v16

    move/from16 v0, v16

    goto :goto_111

    :cond_110
    const/4 v0, -0x1

    :goto_111
    iput v9, v12, Ldb/g;->e:I

    iput v15, v12, Ldb/g;->c:I

    const/high16 v9, -0x80000000

    iput v9, v12, Ldb/g;->d:I

    iput v8, v12, Ldb/g;->a:I

    iput v0, v12, Ldb/g;->b:I

    iput-object v7, v12, Ldb/g;->f:Landroid/view/View;

    iput-object v3, v12, Ldb/g;->g:Landroid/view/View;

    const/4 v3, 0x0

    :goto_122
    if-ge v3, v4, :cond_1c7

    invoke-virtual {v11, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_132

    :goto_12a
    move/from16 v21, v3

    move/from16 v22, v4

    :cond_12e
    const/high16 v9, -0x80000000

    goto/16 :goto_1be

    :cond_132
    invoke-virtual {v14, v7}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v9

    if-nez v9, :cond_139

    goto :goto_12a

    :cond_139
    iget-boolean v15, v10, Ldb/d;->f:Z

    iget-object v9, v9, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v16

    move/from16 v21, v3

    move-object/from16 v3, v16

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$p;

    move/from16 v22, v4

    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView$d0;->isUpdated()Z

    move-result v4

    if-nez v4, :cond_18d

    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView$d0;->isRemoved()Z

    move-result v4

    if-nez v4, :cond_18d

    invoke-virtual {v9}, Landroid/view/View;->isLayoutRequested()Z

    move-result v4

    if-eqz v4, :cond_160

    goto :goto_18d

    :cond_160
    invoke-virtual {v9}, Landroid/view/View;->hasFocus()Z

    move-result v4

    if-eqz v4, :cond_16f

    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result v4

    if-eq v2, v4, :cond_16f

    goto :goto_18d

    :cond_16f
    invoke-virtual {v9}, Landroid/view/View;->hasFocus()Z

    move-result v4

    if-nez v4, :cond_17e

    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result v3

    if-ne v2, v3, :cond_17e

    goto :goto_18d

    :cond_17e
    invoke-static {v9}, Ldb/b;->b(Landroid/view/View;)I

    move-result v3

    if-nez v15, :cond_189

    if-lt v3, v8, :cond_18d

    if-le v3, v0, :cond_12e

    goto :goto_18d

    :cond_189
    if-gt v3, v8, :cond_18d

    if-ge v3, v0, :cond_12e

    :cond_18d
    :goto_18d
    iget-object v3, v14, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v3, v7}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v3

    iget-object v4, v14, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4, v7}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v4

    iget v7, v12, Ldb/g;->c:I

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v12, Ldb/g;->c:I

    iget v3, v12, Ldb/g;->d:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v12, Ldb/g;->d:I

    iget v4, v12, Ldb/g;->c:I

    const v7, 0x7fffffff

    if-eq v4, v7, :cond_12e

    const/high16 v9, -0x80000000

    if-eq v3, v9, :cond_1be

    if-le v3, v4, :cond_1be

    sub-int/2addr v3, v4

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v12, Ldb/g;->e:I

    :cond_1be
    :goto_1be
    add-int/lit8 v3, v21, 0x1

    move/from16 v4, v22

    const v15, 0x7fffffff

    goto/16 :goto_122

    :cond_1c7
    iget v0, v12, Ldb/g;->e:I

    if-lez v0, :cond_21d

    invoke-virtual {v11, v5}, Landroidx/recyclerview/widget/RecyclerView$o;->q(Landroidx/recyclerview/widget/RecyclerView$v;)V

    iget-object v0, v12, Ldb/g;->f:Landroid/view/View;

    if-eqz v0, :cond_1f8

    iget v2, v12, Ldb/g;->a:I

    invoke-virtual {v10}, Ldb/d;->a()V

    const/4 v3, 0x1

    iput v3, v10, Ldb/d;->a:I

    iget v4, v10, Ldb/d;->b:I

    if-ne v4, v3, :cond_1e0

    const/4 v7, 0x2

    goto :goto_1e1

    :cond_1e0
    const/4 v7, 0x1

    :goto_1e1
    iput v7, v10, Ldb/d;->c:I

    iput v2, v10, Ldb/d;->e:I

    invoke-virtual {v10}, Ldb/d;->c()V

    iget-object v2, v14, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v0

    iput v0, v10, Ldb/d;->j:I

    iget v0, v12, Ldb/g;->e:I

    invoke-virtual {v10, v0}, Ldb/d;->d(I)V

    invoke-virtual {v1, v10, v13, v5, v6}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    :cond_1f8
    iget-object v0, v12, Ldb/g;->g:Landroid/view/View;

    if-eqz v0, :cond_21d

    iget v2, v12, Ldb/g;->b:I

    invoke-virtual {v10}, Ldb/d;->a()V

    const/4 v3, 0x2

    iput v3, v10, Ldb/d;->a:I

    iget v3, v10, Ldb/d;->b:I

    iput v3, v10, Ldb/d;->c:I

    iput v2, v10, Ldb/d;->e:I

    invoke-virtual {v10}, Ldb/d;->c()V

    iget-object v2, v14, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v0

    iput v0, v10, Ldb/d;->j:I

    iget v0, v12, Ldb/g;->e:I

    invoke-virtual {v10, v0}, Ldb/d;->d(I)V

    invoke-virtual {v1, v10, v13, v5, v6}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    :cond_21d
    const/4 v0, 0x0

    iput-object v0, v13, Lgb/a;->a:Landroidx/recyclerview/widget/RecyclerView$v;

    :goto_220
    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    const/4 v2, 0x0

    :goto_223
    move-object/from16 v0, p0

    goto/16 :goto_5e3

    :cond_227
    const/4 v3, 0x2

    const/high16 v9, -0x80000000

    iget-boolean v0, v11, Lab/c;->w:Z

    if-eqz v0, :cond_272

    invoke-virtual {v12}, Ldb/b;->m()Z

    move-result v0

    if-nez v0, :cond_23f

    invoke-virtual {v13}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/4 v4, 0x0

    invoke-virtual {v12, v4, v0}, Ldb/b;->a(II)I

    move-result v0

    const/4 v1, -0x1

    goto :goto_24d

    :cond_23f
    const/4 v4, 0x0

    invoke-virtual {v13}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/16 v18, 0x1

    add-int/lit8 v0, v0, -0x1

    const/4 v1, -0x1

    invoke-virtual {v12, v0, v1}, Ldb/b;->a(II)I

    move-result v0

    :goto_24d
    if-ne v0, v1, :cond_250

    goto :goto_272

    :cond_250
    invoke-virtual {v14, v0, v4}, Lab/e;->f(II)Z

    invoke-virtual {v13, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_272

    invoke-virtual {v12}, Ldb/b;->m()Z

    move-result v1

    if-nez v1, :cond_266

    iget-object v1, v12, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v0

    goto :goto_26c

    :cond_266
    iget-object v1, v12, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v0

    :goto_26c
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->k:Ljava/lang/Integer;

    :cond_272
    :goto_272
    iget-object v1, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->i:Ldb/h;

    iget v2, v14, Lab/e;->d:I

    iget-object v0, v1, Ldb/h;->c:Lbb/b;

    iget-object v7, v1, Ldb/h;->h:Ldb/d;

    iget-object v8, v1, Ldb/h;->b:Ldb/b;

    iget-object v15, v1, Ldb/h;->j:Lgb/a;

    iput-object v5, v15, Lgb/a;->a:Landroidx/recyclerview/widget/RecyclerView$v;

    iget-object v4, v1, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v4, v5}, Landroidx/recyclerview/widget/RecyclerView$o;->q(Landroidx/recyclerview/widget/RecyclerView$v;)V

    const/16 v17, 0x2

    iget-object v3, v1, Ldb/h;->h:Ldb/d;

    move-object/from16 v19, v4

    iget-object v4, v1, Ldb/h;->j:Lgb/a;

    move-object/from16 v23, v19

    const/4 v9, 0x2

    invoke-virtual/range {v1 .. v6}, Ldb/h;->c(ILdb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)Landroid/view/View;

    move-result-object v2

    iget-object v3, v7, Ldb/d;->o:Lza/a;

    sget-object v4, Lza/a;->a:Lza/a;

    if-eq v3, v4, :cond_2b3

    move-object v3, v4

    iget-object v4, v1, Ldb/h;->j:Lgb/a;

    move-object v5, v7

    move-object v7, v3

    move-object v3, v5

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    invoke-virtual/range {v1 .. v6}, Ldb/h;->f(Landroid/view/View;Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)Z

    move-result v4

    move-object/from16 v28, v3

    move-object v3, v2

    move-object/from16 v2, v28

    iput-boolean v4, v2, Ldb/d;->q:Z

    invoke-virtual {v1}, Ldb/h;->k()V

    goto :goto_2ba

    :cond_2b3
    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object v3, v2

    move-object v2, v7

    move-object v7, v4

    :goto_2ba
    iget-boolean v4, v2, Ldb/d;->l:Z

    if-eqz v4, :cond_2c1

    iget v4, v6, Landroidx/recyclerview/widget/RecyclerView$z;->p:I

    goto :goto_2c3

    :cond_2c1
    iget v4, v6, Landroidx/recyclerview/widget/RecyclerView$z;->o:I

    :goto_2c3
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v9

    move/from16 v19, v4

    iget-object v4, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t;->l()I

    move-result v4

    if-le v9, v4, :cond_2d3

    const/16 v19, 0x0

    :cond_2d3
    iget-object v4, v0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    iget-object v9, v4, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    move-object/from16 v21, v7

    sget-object v7, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v9, v7, :cond_4aa

    invoke-virtual {v8}, Ldb/b;->d()Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_2e5

    goto/16 :goto_4aa

    :cond_2e5
    invoke-virtual {v8}, Ldb/b;->c()Landroid/view/View;

    move-result-object v9

    if-nez v9, :cond_2ed

    goto/16 :goto_4aa

    :cond_2ed
    move-object/from16 v22, v12

    iget-object v12, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v12, v7}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v12

    move-object/from16 v24, v7

    iget-object v7, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v7, v9}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v7

    move-object/from16 v25, v9

    iget-object v9, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/t;->k()I

    move-result v9

    if-gt v12, v9, :cond_311

    iget-object v9, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/t;->g()I

    move-result v9

    if-lt v7, v9, :cond_311

    goto/16 :goto_4ac

    :cond_311
    iget-object v9, v4, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    iget-boolean v4, v4, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    move/from16 v26, v4

    sget-object v4, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->b:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    move-object/from16 v27, v13

    if-eq v9, v4, :cond_321

    sget-object v13, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v9, v13, :cond_355

    :cond_321
    iget-boolean v13, v2, Ldb/d;->f:Z

    if-nez v13, :cond_337

    iget-object v13, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/t;->k()I

    move-result v13

    if-lt v12, v13, :cond_337

    if-eqz v26, :cond_331

    goto/16 :goto_4ae

    :cond_331
    const/4 v4, 0x0

    invoke-virtual {v1, v12, v5, v6, v4}, Ldb/h;->j(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Z)V

    goto/16 :goto_4ae

    :cond_337
    iget-boolean v13, v2, Ldb/d;->f:Z

    if-eqz v13, :cond_355

    iget-object v13, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/t;->g()I

    move-result v13

    if-gt v7, v13, :cond_355

    if-eqz v26, :cond_347

    goto/16 :goto_4ae

    :cond_347
    iget-object v4, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t;->g()I

    move-result v4

    sub-int/2addr v4, v7

    neg-int v4, v4

    const/4 v7, 0x0

    invoke-virtual {v1, v4, v5, v6, v7}, Ldb/h;->j(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Z)V

    goto/16 :goto_4ae

    :cond_355
    if-eq v9, v4, :cond_35b

    sget-object v13, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v9, v13, :cond_3f5

    :cond_35b
    iget-boolean v13, v2, Ldb/d;->f:Z

    if-nez v13, :cond_3a7

    iget-object v13, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/t;->k()I

    move-result v13

    if-ge v12, v13, :cond_3a7

    iget-object v13, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/t;->g()I

    move-result v13

    sub-int/2addr v13, v7

    if-lez v13, :cond_39f

    if-ne v9, v4, :cond_374

    goto/16 :goto_4ae

    :cond_374
    invoke-static/range {v24 .. v24}, Ldb/b;->f(Landroid/view/View;)I

    move-result v3

    invoke-virtual {v2}, Ldb/d;->a()V

    const/4 v4, 0x1

    iput v4, v2, Ldb/d;->a:I

    iget v7, v2, Ldb/d;->b:I

    if-ne v7, v4, :cond_384

    const/4 v4, 0x2

    goto :goto_385

    :cond_384
    const/4 v4, 0x1

    :goto_385
    iput v4, v2, Ldb/d;->c:I

    iput v3, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iput v12, v2, Ldb/d;->j:I

    invoke-virtual {v2, v13}, Ldb/d;->d(I)V

    invoke-virtual {v1, v2, v15, v5, v6}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result v3

    invoke-static {v3, v13}, Ljava/lang/Math;->min(II)I

    move-result v3

    sub-int/2addr v12, v3

    neg-int v3, v13

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v12

    :cond_39f
    sub-int v12, v12, v19

    const/4 v4, 0x0

    invoke-virtual {v1, v12, v5, v6, v4}, Ldb/h;->j(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Z)V

    goto/16 :goto_4a5

    :cond_3a7
    iget-boolean v13, v2, Ldb/d;->f:Z

    if-eqz v13, :cond_3f5

    iget-object v13, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/t;->g()I

    move-result v13

    if-le v7, v13, :cond_3f5

    iget-object v13, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/t;->k()I

    move-result v13

    sub-int/2addr v12, v13

    iget-object v13, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/t;->g()I

    move-result v13

    sub-int v13, v7, v13

    if-lez v12, :cond_3ed

    if-ne v9, v4, :cond_3c8

    goto/16 :goto_4ae

    :cond_3c8
    invoke-static/range {v25 .. v25}, Ldb/b;->f(Landroid/view/View;)I

    move-result v3

    invoke-virtual {v2}, Ldb/d;->a()V

    const/4 v9, 0x2

    iput v9, v2, Ldb/d;->a:I

    iget v4, v2, Ldb/d;->b:I

    iput v4, v2, Ldb/d;->c:I

    iput v3, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iput v7, v2, Ldb/d;->j:I

    invoke-virtual {v2, v12}, Ldb/d;->d(I)V

    invoke-virtual {v1, v2, v15, v5, v6}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result v3

    invoke-static {v3, v12}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v3, v13

    invoke-static {v3, v12}, Ljava/lang/Math;->min(II)I

    move-result v13

    :cond_3ed
    sub-int v13, v13, v19

    const/4 v4, 0x0

    invoke-virtual {v1, v13, v5, v6, v4}, Ldb/h;->j(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Z)V

    goto/16 :goto_4a5

    :cond_3f5
    sget-object v4, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->c:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v9, v4, :cond_4ae

    iget-boolean v4, v2, Ldb/d;->f:Z

    if-nez v4, :cond_450

    iget-object v4, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t;->g()I

    move-result v4

    if-gt v7, v4, :cond_450

    iget-object v4, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t;->k()I

    move-result v4

    if-lt v12, v4, :cond_411

    if-eqz v26, :cond_411

    goto/16 :goto_4ae

    :cond_411
    iget-object v3, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/t;->g()I

    move-result v3

    sub-int/2addr v3, v7

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static/range {v24 .. v24}, Ldb/b;->f(Landroid/view/View;)I

    move-result v4

    invoke-virtual {v2}, Ldb/d;->a()V

    const/4 v7, 0x1

    iput v7, v2, Ldb/d;->a:I

    iget v9, v2, Ldb/d;->b:I

    if-ne v9, v7, :cond_42d

    const/4 v7, 0x2

    goto :goto_42e

    :cond_42d
    const/4 v7, 0x1

    :goto_42e
    iput v7, v2, Ldb/d;->c:I

    iput v4, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iput v12, v2, Ldb/d;->j:I

    invoke-virtual {v2, v3}, Ldb/d;->d(I)V

    invoke-virtual {v1, v2, v15, v5, v6}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result v4

    neg-int v4, v4

    const/4 v7, 0x0

    invoke-static {v7, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    add-int/2addr v9, v4

    neg-int v3, v3

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    sub-int v3, v3, v19

    invoke-virtual {v1, v3, v5, v6, v7}, Ldb/h;->j(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Z)V

    goto :goto_4a5

    :cond_450
    iget-boolean v4, v2, Ldb/d;->f:Z

    if-eqz v4, :cond_4ae

    iget-object v4, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t;->k()I

    move-result v4

    if-lt v12, v4, :cond_4ae

    iget-object v4, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t;->g()I

    move-result v4

    if-gt v7, v4, :cond_467

    if-eqz v26, :cond_467

    goto :goto_4ae

    :cond_467
    iget-object v3, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/t;->k()I

    move-result v3

    sub-int/2addr v12, v3

    const/4 v4, 0x0

    invoke-static {v4, v12}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static/range {v25 .. v25}, Ldb/b;->f(Landroid/view/View;)I

    move-result v4

    invoke-virtual {v2}, Ldb/d;->a()V

    const/4 v9, 0x2

    iput v9, v2, Ldb/d;->a:I

    iget v9, v2, Ldb/d;->b:I

    iput v9, v2, Ldb/d;->c:I

    iput v4, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iput v7, v2, Ldb/d;->j:I

    invoke-virtual {v2, v3}, Ldb/d;->d(I)V

    invoke-virtual {v1, v2, v15, v5, v6}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result v4

    iget-object v9, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/t;->g()I

    move-result v9

    sub-int/2addr v7, v9

    const/4 v9, 0x0

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    add-int/2addr v7, v4

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    sub-int v3, v3, v19

    invoke-virtual {v1, v3, v5, v6, v9}, Ldb/h;->j(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Z)V

    :goto_4a5
    invoke-virtual {v0}, Lbb/b;->g()V

    const/4 v4, 0x0

    goto :goto_4be

    :cond_4aa
    :goto_4aa
    move-object/from16 v22, v12

    :goto_4ac
    move-object/from16 v27, v13

    :cond_4ae
    :goto_4ae
    invoke-virtual {v0, v3}, Lbb/b;->f(Landroid/view/View;)V

    invoke-virtual {v0}, Lbb/b;->g()V

    invoke-virtual {v0, v3}, Lbb/b;->b(Landroid/view/View;)I

    move-result v3

    sub-int v3, v3, v19

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v5, v6, v4}, Ldb/h;->j(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Z)V

    :goto_4be
    iget-object v9, v1, Ldb/h;->k:Lgb/b;

    move-object/from16 v3, v23

    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v4

    const/4 v12, 0x1

    sub-int/2addr v4, v12

    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v3

    if-eqz v7, :cond_501

    if-eqz v3, :cond_501

    iget-boolean v4, v6, Landroidx/recyclerview/widget/RecyclerView$z;->k:Z

    if-eqz v4, :cond_501

    iget-object v4, v5, Landroidx/recyclerview/widget/RecyclerView$v;->d:Ljava/util/List;

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_501

    iput-boolean v12, v2, Ldb/d;->n:Z

    iget-object v4, v5, Landroidx/recyclerview/widget/RecyclerView$v;->d:Ljava/util/List;

    invoke-virtual {v9, v4}, Lgb/b;->e(Ljava/util/List;)V

    iget-object v4, v1, Ldb/h;->h:Ldb/d;

    iget-object v5, v1, Ldb/h;->k:Lgb/b;

    move-object v13, v2

    move-object v2, v7

    move-object/from16 v12, v21

    move-object v7, v6

    move-object/from16 v6, p1

    invoke-virtual/range {v1 .. v7}, Ldb/h;->e(Landroid/view/View;Landroid/view/View;Ldb/d;Lgb/b;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V

    move-object v5, v6

    move-object v6, v7

    const/4 v2, 0x0

    invoke-virtual {v9, v2}, Lgb/b;->e(Ljava/util/List;)V

    const/4 v4, 0x0

    iput-boolean v4, v13, Ldb/d;->n:Z

    goto :goto_504

    :cond_501
    move-object v13, v2

    move-object/from16 v12, v21

    :goto_504
    iget-object v2, v13, Ldb/d;->o:Lza/a;

    if-ne v2, v12, :cond_56c

    invoke-virtual {v1}, Ldb/h;->k()V

    iget-object v2, v1, Ldb/h;->f:Ldb/a;

    invoke-virtual {v8}, Ldb/b;->d()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_514

    goto :goto_56c

    :cond_514
    invoke-static {v3}, Ldb/b;->f(Landroid/view/View;)I

    move-result v4

    invoke-virtual {v13}, Ldb/d;->a()V

    const/4 v7, 0x1

    iput v7, v13, Ldb/d;->a:I

    iget v9, v13, Ldb/d;->b:I

    if-ne v9, v7, :cond_524

    const/4 v7, 0x2

    goto :goto_525

    :cond_524
    const/4 v7, 0x1

    :goto_525
    iput v7, v13, Ldb/d;->c:I

    iput v4, v13, Ldb/d;->e:I

    invoke-virtual {v13}, Ldb/d;->c()V

    invoke-virtual {v2, v13}, Ldb/a;->a(Ldb/d;)V

    iget-object v4, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4, v3}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v3

    iput v3, v13, Ldb/d;->j:I

    iget v3, v13, Ldb/d;->h:I

    invoke-virtual {v13, v3}, Ldb/d;->d(I)V

    invoke-virtual {v1, v13, v15, v5, v6}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    invoke-virtual {v8}, Ldb/b;->c()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_546

    goto :goto_56c

    :cond_546
    invoke-static {v3}, Ldb/b;->f(Landroid/view/View;)I

    move-result v4

    invoke-virtual {v13}, Ldb/d;->a()V

    const/4 v9, 0x2

    iput v9, v13, Ldb/d;->a:I

    iget v7, v13, Ldb/d;->b:I

    iput v7, v13, Ldb/d;->c:I

    iput v4, v13, Ldb/d;->e:I

    invoke-virtual {v13}, Ldb/d;->c()V

    invoke-virtual {v2, v13}, Ldb/a;->a(Ldb/d;)V

    iget-object v2, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v2

    iput v2, v13, Ldb/d;->j:I

    iget v2, v13, Ldb/d;->i:I

    invoke-virtual {v13, v2}, Ldb/d;->d(I)V

    invoke-virtual {v1, v13, v15, v5, v6}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    :cond_56c
    :goto_56c
    iget-boolean v2, v6, Landroidx/recyclerview/widget/RecyclerView$z;->j:Z

    if-nez v2, :cond_57f

    iget-boolean v2, v6, Landroidx/recyclerview/widget/RecyclerView$z;->k:Z

    if-nez v2, :cond_57f

    const/4 v7, 0x1

    iput-boolean v7, v13, Ldb/d;->g:Z

    iget-object v2, v1, Ldb/h;->e:Ldb/j;

    invoke-virtual {v2, v5, v13}, Ldb/j;->d(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V

    invoke-virtual {v2, v5, v13}, Ldb/j;->c(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V

    :cond_57f
    iget-boolean v2, v13, Ldb/d;->r:Z

    iget-boolean v3, v13, Ldb/d;->q:Z

    iput-boolean v2, v8, Ldb/b;->j:Z

    iput-boolean v3, v8, Ldb/b;->i:Z

    const/4 v2, 0x0

    iput-object v2, v15, Lgb/a;->a:Landroidx/recyclerview/widget/RecyclerView$v;

    invoke-virtual {v0}, Lbb/b;->g()V

    iget-object v0, v1, Ldb/h;->g:Ldb/g;

    const/4 v4, 0x0

    iput v4, v0, Ldb/g;->e:I

    const v7, 0x7fffffff

    iput v7, v0, Ldb/g;->c:I

    const/high16 v9, -0x80000000

    iput v9, v0, Ldb/g;->d:I

    iget-boolean v0, v11, Lab/c;->w:Z

    if-eqz v0, :cond_5d3

    iget-object v0, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->k:Ljava/lang/Integer;

    if-eqz v0, :cond_5d3

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget v1, v14, Lab/e;->d:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_5cf

    move-object/from16 v2, v27

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_5cf

    invoke-virtual/range {v22 .. v22}, Ldb/b;->m()Z

    move-result v2

    if-nez v2, :cond_5c3

    move-object/from16 v2, v22

    iget-object v2, v2, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v1

    goto :goto_5cb

    :cond_5c3
    move-object/from16 v2, v22

    iget-object v2, v2, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v1

    :goto_5cb
    sub-int/2addr v1, v0

    invoke-virtual {v10, v1, v5, v6}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->d(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    :cond_5cf
    const/4 v2, 0x0

    iput-object v2, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->k:Ljava/lang/Integer;

    goto :goto_5d4

    :cond_5d3
    const/4 v2, 0x0

    :goto_5d4
    iget-object v0, v10, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->i:Ldb/h;

    invoke-virtual {v0}, Ldb/h;->h()V

    goto/16 :goto_223

    :goto_5db
    invoke-virtual {v1, v5}, Landroidx/recyclerview/widget/RecyclerView$o;->v0(Landroidx/recyclerview/widget/RecyclerView$v;)V

    invoke-virtual {v10}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c()V

    goto/16 :goto_223

    :goto_5e3
    iget-boolean v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->A:Z

    if-eqz v1, :cond_616

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    iget-object v3, v1, Lcb/f;->e:Lab/e;

    iget-object v4, v1, Lcb/f;->d:Ldb/b;

    iget-object v1, v1, Lcb/f;->b:Lab/c;

    iget-boolean v1, v1, Lab/c;->l:Z

    if-eqz v1, :cond_5f4

    goto :goto_616

    :cond_5f4
    iget v1, v3, Lab/e;->d:I

    iget-object v4, v4, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v4, :cond_603

    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/RecyclerView;->I(I)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v1

    if-eqz v1, :cond_603

    iget-object v8, v1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    goto :goto_604

    :cond_603
    move-object v8, v2

    :goto_604
    if-nez v8, :cond_607

    goto :goto_616

    :cond_607
    invoke-static {v8}, Ldb/b;->l(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_616

    invoke-virtual {v8}, Landroid/view/View;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_616

    invoke-virtual {v3, v8}, Lab/e;->d(Landroid/view/View;)V

    :cond_616
    :goto_616
    const/4 v4, 0x0

    iput-boolean v4, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->A:Z

    return-void
.end method

.method public final o(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 2

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->Q0(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final o0(Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 10

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->D:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;->a()V

    :cond_7
    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v0, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->f:Ldb/b;

    iget-boolean v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->l:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eqz v1, :cond_50

    iput-boolean v3, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->l:Z

    iget-object v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v1

    const/4 v5, 0x0

    :goto_1b
    if-ge v5, v1, :cond_37

    iget-object v6, v0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v6, :cond_2a

    invoke-virtual {v6, v5}, Landroidx/recyclerview/widget/RecyclerView;->I(I)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v6

    if-eqz v6, :cond_2a

    iget-object v6, v6, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    goto :goto_2b

    :cond_2a
    move-object v6, v2

    :goto_2b
    if-eqz v6, :cond_34

    invoke-static {v6}, Ldb/b;->l(Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_34

    goto :goto_38

    :cond_34
    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    :cond_37
    move-object v6, v2

    :goto_38
    if-nez v6, :cond_3b

    goto :goto_50

    :cond_3b
    invoke-static {v6}, Ldb/b;->b(Landroid/view/View;)I

    move-result v1

    if-ne v1, v4, :cond_42

    goto :goto_50

    :cond_42
    iget-object v5, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->d:Lab/e;

    iget v6, v5, Lab/e;->d:I

    if-eq v6, v1, :cond_50

    invoke-virtual {v5, v1, v3}, Lab/e;->f(II)Z

    iget-object v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->e:Lhb/b;

    invoke-static {v1, v3}, Lhb/b;->d(Lhb/b;Z)V

    :cond_50
    :goto_50
    iput-boolean v3, v0, Ldb/b;->g:Z

    iget-object v1, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/t;->l()I

    move-result v5

    iput v5, v1, Landroidx/recyclerview/widget/t;->b:I

    iget-object v1, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v1

    const/4 v5, 0x1

    if-lez v1, :cond_65

    const/4 v1, 0x1

    goto :goto_66

    :cond_65
    const/4 v1, 0x0

    :goto_66
    iput-boolean v1, v0, Ldb/b;->h:Z

    iget-object p1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->j:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v5

    :goto_6f
    if-ge v4, v0, :cond_7d

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$c;

    invoke-interface {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$c;->a()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_6f

    :cond_7d
    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget-object v0, p1, Lab/e;->b:Ldb/b;

    iget-boolean v1, p1, Lab/e;->h:Z

    if-eqz v1, :cond_8d

    iput-boolean v3, p1, Lab/e;->h:Z

    invoke-virtual {p1}, Lab/e;->a()V

    invoke-virtual {p1}, Lab/e;->b()V

    :cond_8d
    iget v1, p1, Lab/e;->d:I

    if-ltz v1, :cond_b1

    iget-object v3, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v3

    if-ge v1, v3, :cond_b1

    iget v1, p1, Lab/e;->d:I

    iget-object v3, v0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v3, :cond_a7

    invoke-virtual {v3, v1}, Landroidx/recyclerview/widget/RecyclerView;->I(I)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v1

    if-eqz v1, :cond_a7

    iget-object v2, v1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    :cond_a7
    if-eqz v2, :cond_b1

    invoke-virtual {v0, v2}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    if-eqz v0, :cond_b1

    iput-object v0, p1, Lab/e;->l:Landroidx/recyclerview/widget/RecyclerView$d0;

    :cond_b1
    return-void
.end method

.method public final p(Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 2

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->R0(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final p0(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/view/View;)Z
    .registers 11

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    iget-object v1, v0, Lcb/f;->d:Ldb/b;

    iget-object v2, v0, Lcb/f;->b:Lab/c;

    iget-boolean v3, v2, Lab/c;->l:Z

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_2d

    iget-boolean v3, v2, Lab/c;->m:Z

    if-nez v3, :cond_1b

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->N:Landroidx/recyclerview/widget/RecyclerView$l;

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$l;->f()Z

    move-result p1

    if-eqz p1, :cond_1b

    goto :goto_2d

    :cond_1b
    iget-object p1, v0, Lcb/f;->j:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_2b

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object p1

    if-eqz p1, :cond_2b

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->T()Z

    move-result p1

    xor-int/2addr p1, v5

    goto :goto_2e

    :cond_2b
    const/4 p1, 0x1

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 p1, 0x0

    :goto_2e
    if-nez p1, :cond_31

    goto :goto_38

    :cond_31
    invoke-static {p2}, Ldb/b;->b(Landroid/view/View;)I

    move-result p1

    const/4 v3, -0x1

    if-ne p1, v3, :cond_39

    :goto_38
    return v5

    :cond_39
    iget-object v3, v0, Lcb/f;->f:Lcb/i;

    iget-object v6, v2, Lab/c;->t:Lza/h;

    invoke-virtual {v3, p1, v6}, Lcb/i;->c(ILza/h;)V

    iget-object p1, v0, Lcb/f;->c:Lhb/b;

    iget-boolean v3, p1, Lhb/b;->g:Z

    if-nez v3, :cond_4b

    iget-boolean v1, v1, Ldb/b;->g:Z

    if-nez v1, :cond_4b

    const/4 v4, 0x1

    :cond_4b
    if-eqz v4, :cond_52

    iget-boolean v1, v2, Lab/c;->o:Z

    invoke-virtual {p1, p2, p3, v1, v5}, Lhb/b;->e(Landroid/view/View;Landroid/view/View;ZZ)V

    :cond_52
    iget-object p1, v0, Lcb/f;->e:Lab/e;

    iget-object p2, p1, Lab/e;->m:Landroid/view/View;

    if-eqz p2, :cond_5d

    if-ne p2, p3, :cond_5d

    invoke-virtual {p1, p2}, Lab/e;->e(Landroid/view/View;)V

    :cond_5d
    const/4 p2, 0x0

    iput-object p2, p1, Lab/e;->m:Landroid/view/View;

    return v5
.end method

.method public final q0(Landroid/os/Parcelable;)V
    .registers 3

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    invoke-virtual {v0, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->a(Landroid/os/Parcelable;)V

    return-void
.end method

.method public final r0()Landroid/os/Parcelable;
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    invoke-virtual {v0}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->b()Landroid/os/Parcelable;

    move-result-object v0

    return-object v0
.end method

.method public final s()Landroidx/recyclerview/widget/RecyclerView$p;
    .registers 5

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v1, v0, Lab/c;->b:I

    const/4 v2, 0x1

    const/4 v3, -0x2

    if-ne v1, v2, :cond_e

    new-instance v0, Lab/a;

    invoke-direct {v0, v3, v3}, Lab/a;-><init>(II)V

    return-object v0

    :cond_e
    invoke-virtual {v0}, Lab/c;->b()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_1b

    new-instance v0, Lab/a;

    invoke-direct {v0, v1, v3}, Lab/a;-><init>(II)V

    return-object v0

    :cond_1b
    new-instance v0, Lab/a;

    invoke-direct {v0, v3, v1}, Lab/a;-><init>(II)V

    return-object v0
.end method

.method public final t(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/recyclerview/widget/RecyclerView$p;
    .registers 4

    new-instance v0, Lab/a;

    invoke-direct {v0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$p;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    iput p1, v0, Lab/a;->f:I

    const/4 p1, -0x1

    iput p1, v0, Lab/a;->g:I

    iput p1, v0, Lab/a;->h:I

    return-object v0
.end method

.method public final u(Landroid/view/ViewGroup$LayoutParams;)Landroidx/recyclerview/widget/RecyclerView$p;
    .registers 5

    instance-of v0, p1, Lab/a;

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eqz v0, :cond_14

    new-instance v0, Lab/a;

    check-cast p1, Lab/a;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$p;-><init>(Landroidx/recyclerview/widget/RecyclerView$p;)V

    iput v2, v0, Lab/a;->f:I

    iput v1, v0, Lab/a;->g:I

    iput v1, v0, Lab/a;->h:I

    return-object v0

    :cond_14
    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView$p;

    if-eqz v0, :cond_26

    new-instance v0, Lab/a;

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$p;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$p;-><init>(Landroidx/recyclerview/widget/RecyclerView$p;)V

    iput v2, v0, Lab/a;->f:I

    iput v1, v0, Lab/a;->g:I

    iput v1, v0, Lab/a;->h:I

    return-object v0

    :cond_26
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_38

    new-instance v0, Lab/a;

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$p;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    iput v2, v0, Lab/a;->f:I

    iput v1, v0, Lab/a;->g:I

    iput v1, v0, Lab/a;->h:I

    return-object v0

    :cond_38
    new-instance v0, Lab/a;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$p;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    iput v2, v0, Lab/a;->f:I

    iput v1, v0, Lab/a;->g:I

    iput v1, v0, Lab/a;->h:I

    return-object v0
.end method

.method public final u0(Landroidx/recyclerview/widget/RecyclerView$z;ILandroid/os/Bundle;)Z
    .registers 13

    iget-object p3, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->B:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->z:Lab/b;

    iget-object v1, v0, Lab/b;->e:Lhb/b;

    iget-object v2, v0, Lab/b;->b:Lab/c;

    iget-boolean v3, v2, Lab/c;->k:Z

    const/4 v4, 0x1

    if-nez v3, :cond_f

    goto/16 :goto_89

    :cond_f
    iget-object v3, v0, Lab/b;->c:Ldb/b;

    invoke-virtual {v3}, Ldb/b;->m()Z

    move-result v3

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    const/16 v7, 0x2000

    const/16 v8, 0x1000

    if-ge v5, v6, :cond_20

    goto :goto_53

    :cond_20
    invoke-virtual {v2}, Lab/c;->a()Z

    move-result v2

    if-eqz v2, :cond_41

    sget-object v2, Lu0/b$a;->m:Lu0/b$a;

    invoke-virtual {v2}, Lu0/b$a;->a()I

    move-result v2

    if-ne p2, v2, :cond_36

    if-eqz v3, :cond_33

    :cond_30
    :goto_30
    const/16 p2, 0x1000

    goto :goto_53

    :cond_33
    :goto_33
    const/16 p2, 0x2000

    goto :goto_53

    :cond_36
    sget-object v2, Lu0/b$a;->o:Lu0/b$a;

    invoke-virtual {v2}, Lu0/b$a;->a()I

    move-result v2

    if-ne p2, v2, :cond_53

    if-eqz v3, :cond_30

    goto :goto_33

    :cond_41
    sget-object v2, Lu0/b$a;->l:Lu0/b$a;

    invoke-virtual {v2}, Lu0/b$a;->a()I

    move-result v2

    if-ne p2, v2, :cond_4a

    goto :goto_33

    :cond_4a
    sget-object v2, Lu0/b$a;->n:Lu0/b$a;

    invoke-virtual {v2}, Lu0/b$a;->a()I

    move-result v2

    if-ne p2, v2, :cond_53

    goto :goto_30

    :cond_53
    :goto_53
    iget-object v0, v0, Lab/b;->d:Lab/e;

    iget v0, v0, Lab/e;->d:I

    const/4 v2, 0x0

    if-nez v0, :cond_5e

    if-ne p2, v7, :cond_5e

    const/4 v3, 0x1

    goto :goto_5f

    :cond_5e
    const/4 v3, 0x0

    :goto_5f
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p1

    sub-int/2addr p1, v4

    if-ne v0, p1, :cond_6a

    if-ne p2, v8, :cond_6a

    const/4 p1, 0x1

    goto :goto_6b

    :cond_6a
    const/4 p1, 0x0

    :goto_6b
    if-nez v3, :cond_7d

    if-eqz p1, :cond_70

    goto :goto_7d

    :cond_70
    if-eq p2, v8, :cond_79

    if-eq p2, v7, :cond_75

    goto :goto_89

    :cond_75
    invoke-virtual {v1, v2, v4}, Lhb/b;->b(ZZ)Z

    return v4

    :cond_79
    invoke-virtual {v1, v4, v4}, Lhb/b;->b(ZZ)Z

    return v4

    :cond_7d
    :goto_7d
    invoke-static {v8}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p1

    if-eqz p3, :cond_89

    invoke-virtual {p3, p1}, Landroid/view/View;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    invoke-virtual {p3, p3, p1}, Landroid/view/ViewGroup;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    :cond_89
    :goto_89
    return v4
.end method

.method public final y(Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 3

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->z:Lab/b;

    invoke-virtual {p1, p2}, Lab/b;->a(Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    return p1
.end method

.method public final y0(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/graphics/Rect;Z)Z
    .registers 5

    const/4 p1, 0x0

    return p1
.end method
