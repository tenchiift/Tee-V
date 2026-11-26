###### Class fb.a (fb.a)
.class public final Lfb/a;
.super Ldb/h;


# instance fields
.field public final l:Ldb/f;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;Ldb/f;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Ldb/h;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;)V

    iput-object p4, p0, Lfb/a;->l:Ldb/f;

    return-void
.end method


# virtual methods
.method public final c(ILdb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)Landroid/view/View;
    .registers 14

    invoke-virtual {p4, p1}, Landroidx/recyclerview/widget/RecyclerView$v;->d(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    const/4 v2, -0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->b(Landroid/view/View;IZ)V

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->V(Landroid/view/View;)V

    iget-boolean v1, p2, Ldb/d;->l:Z

    if-eqz v1, :cond_17

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    goto :goto_1b

    :cond_17
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    :goto_1b
    iget-object v2, p0, Ldb/h;->c:Lbb/b;

    invoke-virtual {v2, v0}, Lbb/b;->f(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lab/a;

    iget v4, v4, Lab/a;->e:I

    iget-object v5, v2, Lbb/b;->e:Lbb/c;

    iget-object v2, v2, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    invoke-virtual {v5, v2}, Lbb/c;->a(Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)I

    move-result v2

    sub-int/2addr v2, v4

    add-int/2addr v1, v2

    iget-boolean v4, p2, Ldb/d;->l:Z

    if-eqz v4, :cond_41

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView$p;->b:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    goto :goto_4b

    :cond_41
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView$p;->b:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    :goto_4b
    sub-int/2addr v2, v4

    iget-boolean v4, p2, Ldb/d;->l:Z

    if-eqz v4, :cond_5b

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView$p;->b:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    goto :goto_65

    :cond_5b
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView$p;->b:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    :goto_65
    add-int/2addr v1, v4

    iget-boolean v4, p2, Ldb/d;->l:Z

    iget-object v5, p0, Ldb/h;->d:Ldb/i;

    if-eqz v4, :cond_74

    iput v2, v5, Ldb/i;->b:I

    iput v1, v5, Ldb/i;->d:I

    invoke-virtual {p0, v0, v5, p2}, Lfb/a;->l(Landroid/view/View;Ldb/i;Ldb/d;)V

    goto :goto_7b

    :cond_74
    iput v2, v5, Ldb/i;->a:I

    iput v1, v5, Ldb/i;->c:I

    invoke-virtual {p0, v0, v5, p2}, Lfb/a;->m(Landroid/view/View;Ldb/i;Ldb/d;)V

    :goto_7b
    iget-object v1, p0, Lfb/a;->l:Ldb/f;

    invoke-interface {v1, v0}, Ldb/f;->b(Landroid/view/View;)V

    iget v2, v5, Ldb/i;->a:I

    iget v4, v5, Ldb/i;->b:I

    iget v6, v5, Ldb/i;->c:I

    iget v7, v5, Ldb/i;->d:I

    invoke-static {v0, v2, v4, v6, v7}, Landroidx/recyclerview/widget/RecyclerView$o;->U(Landroid/view/View;IIII)V

    sget v2, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    iput v3, v5, Ldb/i;->a:I

    iput v3, v5, Ldb/i;->b:I

    iput v3, v5, Ldb/i;->c:I

    iput v3, v5, Ldb/i;->d:I

    invoke-interface {v1, v0}, Ldb/f;->c(Landroid/view/View;)V

    invoke-virtual {p2}, Ldb/d;->a()V

    const/4 v1, 0x1

    iput v1, p2, Ldb/d;->a:I

    iget v2, p2, Ldb/d;->b:I

    const/4 v4, 0x2

    if-ne v2, v1, :cond_a4

    const/4 v1, 0x2

    :cond_a4
    iput v1, p2, Ldb/d;->c:I

    iput p1, p2, Ldb/d;->e:I

    invoke-virtual {p2}, Ldb/d;->c()V

    iget-object v1, p0, Ldb/h;->b:Ldb/b;

    iget-object v2, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v2

    iput v2, p2, Ldb/d;->j:I

    iget-object v5, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v5}, Landroidx/recyclerview/widget/t;->k()I

    move-result v5

    sub-int/2addr v2, v5

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p2, v2}, Ldb/d;->d(I)V

    invoke-virtual {p0, p2, p3, p4, p5}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    invoke-virtual {p2}, Ldb/d;->a()V

    iput v4, p2, Ldb/d;->a:I

    iget v2, p2, Ldb/d;->b:I

    iput v2, p2, Ldb/d;->c:I

    iput p1, p2, Ldb/d;->e:I

    invoke-virtual {p2}, Ldb/d;->c()V

    iget-object p1, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result p1

    iput p1, p2, Ldb/d;->j:I

    iget-object p1, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t;->g()I

    move-result p1

    iget v1, p2, Ldb/d;->j:I

    sub-int/2addr p1, v1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p2, p1}, Ldb/d;->d(I)V

    invoke-virtual {p0, p2, p3, p4, p5}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    return-object v0
.end method

.method public final d(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Ldb/e;)V
    .registers 8

    invoke-interface {p2, p1}, Lgb/c;->a(Ldb/d;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Ldb/h;->a(Landroid/view/View;Ldb/d;)V

    iget-object p3, p0, Lfb/a;->l:Ldb/f;

    invoke-interface {p3, p2}, Ldb/f;->b(Landroid/view/View;)V

    iget-object p4, p0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p4, p2}, Landroidx/recyclerview/widget/RecyclerView$o;->V(Landroid/view/View;)V

    invoke-virtual {p1}, Ldb/d;->b()Z

    move-result p4

    iget-object v0, p0, Ldb/h;->b:Ldb/b;

    iget-object v1, p0, Ldb/h;->d:Ldb/i;

    if-eqz p4, :cond_3b

    iget-object p4, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p4, p2}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result p4

    iget-boolean v0, p1, Ldb/d;->l:Z

    if-eqz v0, :cond_30

    invoke-virtual {p0, p2, v1, p1}, Lfb/a;->l(Landroid/view/View;Ldb/i;Ldb/d;)V

    iget p1, p1, Ldb/d;->j:I

    iput p1, v1, Ldb/i;->b:I

    add-int/2addr p1, p4

    iput p1, v1, Ldb/i;->d:I

    goto :goto_5a

    :cond_30
    invoke-virtual {p0, p2, v1, p1}, Lfb/a;->m(Landroid/view/View;Ldb/i;Ldb/d;)V

    iget p1, p1, Ldb/d;->j:I

    iput p1, v1, Ldb/i;->a:I

    add-int/2addr p1, p4

    iput p1, v1, Ldb/i;->c:I

    goto :goto_5a

    :cond_3b
    iget-object p4, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p4, p2}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result p4

    iget-boolean v0, p1, Ldb/d;->l:Z

    if-eqz v0, :cond_50

    invoke-virtual {p0, p2, v1, p1}, Lfb/a;->l(Landroid/view/View;Ldb/i;Ldb/d;)V

    iget p1, p1, Ldb/d;->j:I

    iput p1, v1, Ldb/i;->d:I

    sub-int/2addr p1, p4

    iput p1, v1, Ldb/i;->b:I

    goto :goto_5a

    :cond_50
    invoke-virtual {p0, p2, v1, p1}, Lfb/a;->m(Landroid/view/View;Ldb/i;Ldb/d;)V

    iget p1, p1, Ldb/d;->j:I

    iput p1, v1, Ldb/i;->c:I

    sub-int/2addr p1, p4

    iput p1, v1, Ldb/i;->a:I

    :goto_5a
    iput p4, p5, Ldb/e;->a:I

    sget p1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object p4, p1, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView$d0;->isRemoved()Z

    move-result p4

    if-nez p4, :cond_74

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$d0;->isUpdated()Z

    move-result p1

    if-eqz p1, :cond_77

    :cond_74
    const/4 p1, 0x1

    iput-boolean p1, p5, Ldb/e;->b:Z

    :cond_77
    iget p1, v1, Ldb/i;->a:I

    iget p4, v1, Ldb/i;->b:I

    iget p5, v1, Ldb/i;->c:I

    iget v0, v1, Ldb/i;->d:I

    invoke-static {p2, p1, p4, p5, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->U(Landroid/view/View;IIII)V

    const/4 p1, 0x0

    iput p1, v1, Ldb/i;->a:I

    iput p1, v1, Ldb/i;->b:I

    iput p1, v1, Ldb/i;->c:I

    iput p1, v1, Ldb/i;->d:I

    invoke-interface {p3, p2}, Ldb/f;->c(Landroid/view/View;)V

    invoke-interface {p3}, Ldb/f;->a()V

    return-void
.end method

.method public final e(Landroid/view/View;Landroid/view/View;Ldb/d;Lgb/b;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    invoke-static/range {p1 .. p1}, Ldb/b;->f(Landroid/view/View;)I

    move-result v5

    iget-object v6, v2, Lgb/b;->a:Lv/h;

    invoke-virtual {v6}, Lv/h;->f()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_18
    const/4 v12, 0x1

    iget-object v13, v0, Ldb/h;->b:Ldb/b;

    if-ge v9, v7, :cond_45

    invoke-virtual {v6, v9}, Lv/h;->d(I)I

    move-result v14

    invoke-virtual {v6, v9}, Lv/h;->g(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroidx/recyclerview/widget/RecyclerView$d0;

    if-ge v14, v5, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v12, 0x0

    :goto_2b
    iget-boolean v14, v1, Ldb/d;->f:Z

    if-eq v12, v14, :cond_39

    iget-object v12, v15, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v13, v13, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13, v12}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result v12

    add-int/2addr v10, v12

    goto :goto_42

    :cond_39
    iget-object v12, v15, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v13, v13, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13, v12}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result v12

    add-int/2addr v11, v12

    :goto_42
    add-int/lit8 v9, v9, 0x1

    goto :goto_18

    :cond_45
    sget v5, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    const/4 v5, 0x2

    if-lez v10, :cond_74

    invoke-static/range {p1 .. p1}, Ldb/b;->f(Landroid/view/View;)I

    move-result v6

    invoke-virtual {v1}, Ldb/d;->a()V

    iput v12, v1, Ldb/d;->a:I

    iget v7, v1, Ldb/d;->b:I

    if-ne v7, v12, :cond_58

    const/4 v12, 0x2

    :cond_58
    iput v12, v1, Ldb/d;->c:I

    iput v6, v1, Ldb/d;->e:I

    invoke-virtual {v1}, Ldb/d;->c()V

    iput-boolean v8, v1, Ldb/d;->g:Z

    iget-object v6, v13, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    move-object/from16 v7, p1

    invoke-virtual {v6, v7}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v6

    iput v6, v1, Ldb/d;->j:I

    invoke-virtual {v1, v10}, Ldb/d;->d(I)V

    invoke-virtual {v2, v1}, Lgb/b;->d(Ldb/d;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    :cond_74
    if-lez v11, :cond_9d

    invoke-static/range {p2 .. p2}, Ldb/b;->f(Landroid/view/View;)I

    move-result v6

    invoke-virtual {v1}, Ldb/d;->a()V

    iput v5, v1, Ldb/d;->a:I

    iget v5, v1, Ldb/d;->b:I

    iput v5, v1, Ldb/d;->c:I

    iput v6, v1, Ldb/d;->e:I

    invoke-virtual {v1}, Ldb/d;->c()V

    iput-boolean v8, v1, Ldb/d;->g:Z

    iget-object v5, v13, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    move-object/from16 v6, p2

    invoke-virtual {v5, v6}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v5

    iput v5, v1, Ldb/d;->j:I

    invoke-virtual {v1, v11}, Ldb/d;->d(I)V

    invoke-virtual {v2, v1}, Lgb/b;->d(Ldb/d;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    :cond_9d
    return-void
.end method

.method public final f(Landroid/view/View;Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)Z
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    iget-object v6, v0, Ldb/h;->b:Ldb/b;

    invoke-virtual {v6}, Ldb/b;->c()Landroid/view/View;

    move-result-object v7

    const/4 v8, 0x0

    if-nez v7, :cond_16

    goto :goto_2b

    :cond_16
    invoke-static {v7}, Ldb/b;->f(Landroid/view/View;)I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_1e

    goto :goto_2b

    :cond_1e
    invoke-virtual {v6}, Ldb/b;->d()Landroid/view/View;

    move-result-object v11

    if-nez v11, :cond_25

    goto :goto_2b

    :cond_25
    invoke-static {v11}, Ldb/b;->f(Landroid/view/View;)I

    move-result v12

    if-ne v12, v10, :cond_2c

    :goto_2b
    return v8

    :cond_2c
    iget-object v10, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v10, v1}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v10

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    iget-object v13, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/t;->g()I

    move-result v13

    iget-object v14, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v14, v1}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v14

    sub-int/2addr v13, v14

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    iget-object v14, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v14, v1}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result v14

    add-int/2addr v14, v13

    iget-object v13, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13, v1}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result v13

    add-int/2addr v13, v10

    iget-object v10, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v10}, Landroidx/recyclerview/widget/t;->l()I

    move-result v10

    iget-object v15, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v15, v1}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result v1

    add-int/2addr v1, v10

    const/4 v10, 0x1

    iput-boolean v10, v2, Ldb/d;->g:Z

    invoke-virtual {v2}, Ldb/d;->a()V

    const/4 v15, 0x2

    iput v15, v2, Ldb/d;->a:I

    iget v15, v2, Ldb/d;->b:I

    iput v15, v2, Ldb/d;->c:I

    iput v9, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iget-object v15, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v15, v7}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v15

    iput v15, v2, Ldb/d;->j:I

    invoke-virtual {v2, v13}, Ldb/d;->d(I)V

    invoke-virtual {v0, v2, v3, v4, v5}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    iget v13, v2, Ldb/d;->j:I

    iget-object v15, v0, Ldb/h;->e:Ldb/j;

    invoke-virtual {v15, v4, v2}, Ldb/j;->c(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V

    invoke-virtual {v2}, Ldb/d;->a()V

    iput v10, v2, Ldb/d;->a:I

    iget v8, v2, Ldb/d;->b:I

    if-ne v8, v10, :cond_94

    const/4 v8, 0x2

    goto :goto_95

    :cond_94
    const/4 v8, 0x1

    :goto_95
    iput v8, v2, Ldb/d;->c:I

    iput v12, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iget-object v8, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v8, v11}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v8

    iput v8, v2, Ldb/d;->j:I

    invoke-virtual {v2, v14}, Ldb/d;->d(I)V

    invoke-virtual {v0, v2, v3, v4, v5}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    iget v8, v2, Ldb/d;->j:I

    invoke-virtual {v15, v4, v2}, Ldb/j;->d(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V

    const/4 v14, 0x0

    iput-boolean v14, v2, Ldb/d;->g:Z

    sub-int/2addr v13, v8

    if-ge v13, v1, :cond_bb

    iput v9, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    return v14

    :cond_bb
    iput-boolean v10, v2, Ldb/d;->q:Z

    invoke-virtual {v2}, Ldb/d;->a()V

    const/4 v1, 0x2

    iput v1, v2, Ldb/d;->a:I

    iget v8, v2, Ldb/d;->b:I

    iput v8, v2, Ldb/d;->c:I

    iput v9, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iget-object v8, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v8, v7}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v8

    iput v8, v2, Ldb/d;->j:I

    iget-object v8, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v8}, Landroidx/recyclerview/widget/t;->g()I

    move-result v8

    iget-object v9, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v9, v7}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v7

    sub-int/2addr v8, v7

    const/4 v14, 0x0

    invoke-static {v14, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-virtual {v2, v7}, Ldb/d;->d(I)V

    invoke-virtual {v0, v2, v3, v4, v5}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    invoke-virtual {v2}, Ldb/d;->a()V

    iput v10, v2, Ldb/d;->a:I

    iget v7, v2, Ldb/d;->b:I

    if-ne v7, v10, :cond_f7

    const/4 v15, 0x2

    goto :goto_f8

    :cond_f7
    const/4 v15, 0x1

    :goto_f8
    iput v15, v2, Ldb/d;->c:I

    iput v12, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iget-object v1, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1, v11}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v1

    iput v1, v2, Ldb/d;->j:I

    iget-object v1, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1, v11}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v1

    iget-object v6, v6, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v6}, Landroidx/recyclerview/widget/t;->k()I

    move-result v6

    sub-int/2addr v1, v6

    const/4 v14, 0x0

    invoke-static {v14, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v2, v1}, Ldb/d;->d(I)V

    invoke-virtual {v0, v2, v3, v4, v5}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    return v10
.end method

.method public final l(Landroid/view/View;Ldb/i;Ldb/d;)V
    .registers 7

    iget-boolean v0, p3, Ldb/d;->f:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_10

    iget p3, p3, Ldb/d;->k:I

    const v0, 0x800007

    and-int/2addr p3, v0

    invoke-static {p3, v1}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result p3

    goto :goto_14

    :cond_10
    iget p3, p3, Ldb/d;->k:I

    and-int/lit8 p3, p3, 0x7

    :goto_14
    iget-object v0, p0, Ldb/h;->b:Ldb/b;

    iget-object v2, p0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eq p3, v1, :cond_44

    const/4 v1, 0x5

    if-eq p3, v1, :cond_31

    const/16 v1, 0x11

    if-eq p3, v1, :cond_44

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->I()I

    move-result p3

    iput p3, p2, Ldb/i;->a:I

    iget-object v0, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/t;->d(Landroid/view/View;)I

    move-result p1

    add-int/2addr p1, p3

    iput p1, p2, Ldb/i;->c:I

    return-void

    :cond_31
    iget-object p3, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p3, p1}, Landroidx/recyclerview/widget/t;->d(Landroid/view/View;)I

    move-result p1

    iget p3, v2, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->J()I

    move-result v0

    sub-int/2addr p3, v0

    iput p3, p2, Ldb/i;->c:I

    sub-int/2addr p3, p1

    iput p3, p2, Ldb/i;->a:I

    return-void

    :cond_44
    iget-object p3, v0, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p3, p1}, Landroidx/recyclerview/widget/t;->d(Landroid/view/View;)I

    move-result p1

    iget p3, v2, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    div-int/lit8 p3, p3, 0x2

    div-int/lit8 v0, p1, 0x2

    sub-int/2addr p3, v0

    iput p3, p2, Ldb/i;->a:I

    add-int/2addr p3, p1

    iput p3, p2, Ldb/i;->c:I

    return-void
.end method

.method public final m(Landroid/view/View;Ldb/i;Ldb/d;)V
    .registers 7

    iget p3, p3, Ldb/d;->k:I

    and-int/lit8 p3, p3, 0x70

    const/16 v0, 0x10

    iget-object v1, p0, Ldb/h;->b:Ldb/b;

    iget-object v2, p0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eq p3, v0, :cond_37

    const/16 v0, 0x11

    if-eq p3, v0, :cond_37

    const/16 v0, 0x50

    if-eq p3, v0, :cond_24

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->K()I

    move-result p3

    iput p3, p2, Ldb/i;->b:I

    iget-object v0, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/t;->d(Landroid/view/View;)I

    move-result p1

    add-int/2addr p1, p3

    iput p1, p2, Ldb/i;->d:I

    return-void

    :cond_24
    iget-object p3, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p3, p1}, Landroidx/recyclerview/widget/t;->d(Landroid/view/View;)I

    move-result p1

    iget p3, v2, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->H()I

    move-result v0

    sub-int/2addr p3, v0

    iput p3, p2, Ldb/i;->d:I

    sub-int/2addr p3, p1

    iput p3, p2, Ldb/i;->b:I

    return-void

    :cond_37
    iget-object p3, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {p3, p1}, Landroidx/recyclerview/widget/t;->d(Landroid/view/View;)I

    move-result p1

    iget p3, v2, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    div-int/lit8 p3, p3, 0x2

    div-int/lit8 v0, p1, 0x2

    sub-int/2addr p3, v0

    iput p3, p2, Ldb/i;->b:I

    add-int/2addr p3, p1

    iput p3, p2, Ldb/i;->d:I

    return-void
.end method
