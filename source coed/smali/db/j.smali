###### Class db.j (db.j)
.class public final Ldb/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Ldb/b;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldb/j;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iput-object p2, p0, Ldb/j;->b:Ldb/b;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$v;II)V
    .registers 7

    if-ne p2, p3, :cond_3

    goto :goto_31

    :cond_3
    iget-object v0, p0, Ldb/j;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v1, p0, Ldb/j;->b:Ldb/b;

    if-le p3, p2, :cond_1d

    add-int/lit8 p3, p3, -0x1

    if-gt p2, p3, :cond_31

    :goto_d
    iget-object v2, v1, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v2, p3}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_18

    invoke-virtual {v0, v2, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->x0(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$v;)V

    :cond_18
    if-eq p3, p2, :cond_31

    add-int/lit8 p3, p3, -0x1

    goto :goto_d

    :cond_1d
    add-int/lit8 p3, p3, 0x1

    if-gt p3, p2, :cond_31

    :goto_21
    iget-object v2, v1, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v2, p2}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2c

    invoke-virtual {v0, v2, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->x0(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$v;)V

    :cond_2c
    if-eq p2, p3, :cond_31

    add-int/lit8 p2, p2, -0x1

    goto :goto_21

    :cond_31
    :goto_31
    return-void
.end method

.method public final b(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V
    .registers 5

    iget-boolean v0, p2, Ldb/d;->g:Z

    if-eqz v0, :cond_15

    iget-boolean v0, p2, Ldb/d;->m:Z

    if-eqz v0, :cond_9

    goto :goto_15

    :cond_9
    iget v0, p2, Ldb/d;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    invoke-virtual {p0, p1, p2}, Ldb/j;->c(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V

    return-void

    :cond_12
    invoke-virtual {p0, p1, p2}, Ldb/j;->d(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V

    :cond_15
    :goto_15
    return-void
.end method

.method public final c(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V
    .registers 9

    iget-object v0, p0, Ldb/j;->b:Ldb/b;

    iget-object v1, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/t;->f()I

    move-result v1

    iget p2, p2, Ldb/d;->i:I

    add-int/2addr v1, p2

    iget-object p2, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    move v3, v2

    :goto_14
    const/4 v4, -0x1

    if-ge v4, v3, :cond_35

    invoke-virtual {p2, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_1e

    goto :goto_2f

    :cond_1e
    iget-object v5, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v5, v4}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v5

    if-lt v5, v1, :cond_32

    iget-object v5, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v5, v4}, Landroidx/recyclerview/widget/t;->n(Landroid/view/View;)I

    move-result v4

    if-ge v4, v1, :cond_2f

    goto :goto_32

    :cond_2f
    :goto_2f
    add-int/lit8 v3, v3, -0x1

    goto :goto_14

    :cond_32
    :goto_32
    invoke-virtual {p0, p1, v2, v3}, Ldb/j;->a(Landroidx/recyclerview/widget/RecyclerView$v;II)V

    :cond_35
    return-void
.end method

.method public final d(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V
    .registers 10

    iget p2, p2, Ldb/d;->h:I

    neg-int p2, p2

    iget-object v0, p0, Ldb/j;->b:Ldb/b;

    iget-object v1, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v2, :cond_2d

    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_16

    goto :goto_27

    :cond_16
    iget-object v6, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v6, v5}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v6

    if-gt v6, p2, :cond_2a

    iget-object v6, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v6, v5}, Landroidx/recyclerview/widget/t;->m(Landroid/view/View;)I

    move-result v5

    if-le v5, p2, :cond_27

    goto :goto_2a

    :cond_27
    :goto_27
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_2a
    :goto_2a
    invoke-virtual {p0, p1, v3, v4}, Ldb/j;->a(Landroidx/recyclerview/widget/RecyclerView$v;II)V

    :cond_2d
    return-void
.end method
