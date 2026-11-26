###### Class db.b (db.b)
.class public final Ldb/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Lab/c;

.field public c:Landroidx/recyclerview/widget/t;

.field public d:Landroidx/recyclerview/widget/t;

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Lab/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iput-object p2, p0, Ldb/b;->b:Lab/c;

    iget v0, p2, Lab/c;->a:I

    invoke-static {p1, v0}, Landroidx/recyclerview/widget/t;->a(Landroidx/recyclerview/widget/RecyclerView$o;I)Landroidx/recyclerview/widget/t;

    move-result-object v0

    iput-object v0, p0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p2}, Lab/c;->b()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-static {p1, p2}, Landroidx/recyclerview/widget/t;->a(Landroidx/recyclerview/widget/RecyclerView$o;I)Landroidx/recyclerview/widget/t;

    move-result-object p1

    iput-object p1, p0, Ldb/b;->d:Landroidx/recyclerview/widget/t;

    return-void
.end method

.method public static b(Landroid/view/View;)I
    .registers 1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Lab/a;

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result p0

    return p0
.end method

.method public static f(Landroid/view/View;)I
    .registers 1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Lab/a;

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result p0

    return p0
.end method

.method public static l(Landroid/view/View;)Z
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {p0}, Landroid/view/View;->isFocusable()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p0}, Landroid/view/View;->hasFocusable()Z

    move-result p0

    if-eqz p0, :cond_14

    :cond_12
    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a(II)I
    .registers 14

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ge p1, p2, :cond_6

    const/4 v2, 0x1

    goto :goto_7

    :cond_6
    const/4 v2, -0x1

    :goto_7
    iget-object v3, p0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/t;->k()I

    move-result v3

    iget-object v4, p0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t;->g()I

    move-result v4

    :goto_13
    if-eq p1, p2, :cond_4c

    iget-object v5, p0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v5, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_1e

    goto :goto_13

    :cond_1e
    iget-object v6, p0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v6, v5}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v6

    iget-object v7, p0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v7, v5}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v7

    const/4 v8, 0x0

    if-lt v6, v3, :cond_31

    if-gt v7, v4, :cond_31

    const/4 v9, 0x1

    goto :goto_32

    :cond_31
    const/4 v9, 0x0

    :goto_32
    if-lt v7, v3, :cond_38

    if-gt v6, v3, :cond_38

    const/4 v10, 0x1

    goto :goto_39

    :cond_38
    const/4 v10, 0x0

    :goto_39
    if-gt v6, v4, :cond_3e

    if-lt v7, v4, :cond_3e

    const/4 v8, 0x1

    :cond_3e
    if-nez v9, :cond_47

    if-nez v8, :cond_47

    if-eqz v10, :cond_45

    goto :goto_47

    :cond_45
    add-int/2addr p1, v2

    goto :goto_13

    :cond_47
    :goto_47
    invoke-static {v5}, Ldb/b;->f(Landroid/view/View;)I

    move-result p1

    return p1

    :cond_4c
    return v0
.end method

.method public final c()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final d()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 4

    iget-object v0, p0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->E(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_c

    return-object v1

    :cond_c
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->N(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object p1

    return-object p1

    :cond_11
    return-object v1
.end method

.method public final g(I)I
    .registers 7

    iget-object v0, p0, Ldb/b;->b:Lab/c;

    iget-object v1, v0, Lab/c;->t:Lza/h;

    iget v0, v0, Lab/c;->b:I

    iget-object v2, v1, Lza/h;->b:Landroid/util/SparseIntArray;

    iget-boolean v3, v1, Lza/h;->d:Z

    if-nez v3, :cond_11

    invoke-virtual {v1, p1, v0}, Lza/h;->b(II)I

    move-result p1

    return p1

    :cond_11
    const/4 v3, -0x1

    invoke-virtual {v2, p1, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v4

    if-eq v4, v3, :cond_19

    return v4

    :cond_19
    invoke-virtual {v1, p1, v0}, Lza/h;->b(II)I

    move-result v0

    invoke-virtual {v2, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return v0
.end method

.method public final h(IZ)I
    .registers 4

    iget-object v0, p0, Ldb/b;->b:Lab/c;

    if-eqz p2, :cond_d

    iget-object p2, v0, Lab/c;->t:Lza/h;

    iget v0, v0, Lab/c;->b:I

    invoke-virtual {p2, p1, v0}, Lza/h;->a(II)I

    move-result p1

    return p1

    :cond_d
    iget-object p2, v0, Lab/c;->t:Lza/h;

    iget v0, v0, Lab/c;->b:I

    invoke-virtual {p2, p1, v0}, Lza/h;->c(II)I

    move-result p1

    return p1
.end method

.method public final i()Z
    .registers 3

    iget-object v0, p0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->I(I)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    if-eqz v0, :cond_16

    goto :goto_17

    :cond_16
    return v1

    :cond_17
    :goto_17
    const/4 v0, 0x1

    return v0
.end method

.method public final j()Z
    .registers 4

    iget-object v0, p0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_19

    iget-object v2, p0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v2, :cond_13

    sub-int/2addr v0, v1

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->I(I)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    if-eqz v0, :cond_17

    goto :goto_19

    :cond_17
    const/4 v0, 0x0

    return v0

    :cond_19
    :goto_19
    return v1
.end method

.method public final k(I)Z
    .registers 6

    iget-object v0, p0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->I(I)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object p1

    if-eqz p1, :cond_33

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    if-nez p1, :cond_11

    goto :goto_33

    :cond_11
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v2

    if-ltz v2, :cond_33

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    if-gt v2, v3, :cond_33

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v2

    if-ltz v2, :cond_33

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gt p1, v0, :cond_33

    const/4 p1, 0x1

    return p1

    :cond_33
    :goto_33
    return v1
.end method

.method public final m()Z
    .registers 4

    iget-object v0, p0, Ldb/b;->b:Lab/c;

    invoke-virtual {v0}, Lab/c;->b()Z

    move-result v1

    if-nez v1, :cond_1a

    iget-object v1, p0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$o;->b:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1a

    iget-boolean v0, v0, Lab/c;->j:Z

    if-nez v0, :cond_18

    return v2

    :cond_18
    const/4 v0, 0x0

    return v0

    :cond_1a
    iget-boolean v0, v0, Lab/c;->j:Z

    return v0
.end method
