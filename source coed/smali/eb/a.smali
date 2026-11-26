###### Class eb.a (eb.a)
.class public final Leb/a;
.super Ldb/h;


# instance fields
.field public final l:Ldb/f;

.field public final m:Landroid/graphics/Rect;

.field public final n:[Landroid/view/View;

.field public final o:Leb/b;

.field public final p:Leb/c;

.field public final q:Leb/b;

.field public r:I

.field public s:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;Ldb/f;)V
    .registers 8

    invoke-direct {p0, p1, p2, p3}, Ldb/h;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;)V

    iput-object p4, p0, Leb/a;->l:Ldb/f;

    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Leb/a;->m:Landroid/graphics/Rect;

    iget-object p3, p2, Ldb/b;->b:Lab/c;

    iget p4, p3, Lab/c;->b:I

    new-array v0, p4, [Landroid/view/View;

    const/4 v1, 0x0

    :goto_13
    if-ge v1, p4, :cond_1b

    const/4 v2, 0x0

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_1b
    iput-object v0, p0, Leb/a;->n:[Landroid/view/View;

    new-instance p4, Leb/b;

    iget p3, p3, Lab/c;->b:I

    iget-object p2, p2, Ldb/b;->d:Landroidx/recyclerview/widget/t;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/t;->l()I

    move-result p2

    invoke-direct {p4, p3, p2}, Leb/b;-><init>(II)V

    iput-object p4, p0, Leb/a;->o:Leb/b;

    new-instance p2, Leb/c;

    invoke-direct {p2, p1}, Leb/c;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;)V

    iput-object p2, p0, Leb/a;->p:Leb/c;

    new-instance p1, Leb/b;

    iget p2, p4, Leb/b;->b:I

    invoke-direct {p1, p3, p2}, Leb/b;-><init>(II)V

    invoke-virtual {p1, p4}, Leb/b;->a(Leb/b;)V

    iput-object p1, p0, Leb/a;->q:Leb/b;

    const/4 p1, -0x1

    iput p1, p0, Leb/a;->r:I

    return-void
.end method

.method public static n(III)Z
    .registers 4

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    if-lez p2, :cond_d

    if-eq p0, p2, :cond_d

    goto :goto_1f

    :cond_d
    const/high16 p2, -0x80000000

    if-eq v0, p2, :cond_1b

    if-eqz v0, :cond_1d

    const/high16 p2, 0x40000000    # 2.0f

    if-eq v0, p2, :cond_18

    goto :goto_1f

    :cond_18
    if-ne p1, p0, :cond_1f

    goto :goto_1d

    :cond_1b
    if-lt p1, p0, :cond_1f

    :cond_1d
    :goto_1d
    const/4 p0, 0x1

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final c(ILdb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)Landroid/view/View;
    .registers 14

    iput p1, p0, Leb/a;->r:I

    iget-object v0, p0, Ldb/h;->c:Lbb/b;

    iget-object v1, v0, Lbb/b;->e:Lbb/c;

    iget-object v2, v0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    invoke-virtual {v1, v2}, Lbb/c;->a(Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)I

    move-result v2

    iget-object v3, p0, Leb/a;->o:Leb/b;

    invoke-virtual {v3, v2}, Leb/b;->b(I)V

    iget-object v2, v0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    invoke-virtual {v1, v2}, Lbb/c;->a(Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)I

    move-result v2

    iget-object v4, p0, Leb/a;->q:Leb/b;

    invoke-virtual {v4, v2}, Leb/b;->b(I)V

    iget-object v2, v4, Leb/b;->h:[I

    invoke-virtual {p0, p1, p4, p5}, Leb/a;->l(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result v5

    const/4 v6, 0x0

    sub-int/2addr p1, v5

    invoke-static {v6, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-boolean v5, p2, Ldb/d;->f:Z

    const/4 v6, 0x1

    const/4 v7, 0x2

    if-nez v5, :cond_4a

    invoke-virtual {p2}, Ldb/d;->a()V

    iput v7, p2, Ldb/d;->a:I

    iget v5, p2, Ldb/d;->b:I

    iput v5, p2, Ldb/d;->c:I

    iput p1, p2, Ldb/d;->e:I

    invoke-virtual {p2}, Ldb/d;->c()V

    iput p1, p2, Ldb/d;->e:I

    iget-object p1, v0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    invoke-virtual {v1, p1}, Lbb/c;->a(Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)I

    move-result p1

    iput p1, p2, Ldb/d;->j:I

    invoke-virtual {p2, v6}, Ldb/d;->d(I)V

    goto :goto_6a

    :cond_4a
    invoke-virtual {p2}, Ldb/d;->a()V

    iput v6, p2, Ldb/d;->a:I

    iget v5, p2, Ldb/d;->b:I

    if-ne v5, v6, :cond_55

    const/4 v5, 0x2

    goto :goto_56

    :cond_55
    const/4 v5, 0x1

    :goto_56
    iput v5, p2, Ldb/d;->c:I

    iput p1, p2, Ldb/d;->e:I

    invoke-virtual {p2}, Ldb/d;->c()V

    iput p1, p2, Ldb/d;->e:I

    iget-object p1, v0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    invoke-virtual {v1, p1}, Lbb/c;->a(Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)I

    move-result p1

    iput p1, p2, Ldb/d;->j:I

    invoke-virtual {p2, v6}, Ldb/d;->d(I)V

    :goto_6a
    invoke-virtual {p0, p2, p3, p4, p5}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    iget-object p1, p0, Leb/a;->s:Landroid/view/View;

    if-eqz p1, :cond_d0

    const/4 v0, 0x0

    iput-object v0, p0, Leb/a;->s:Landroid/view/View;

    invoke-virtual {v4, v3}, Leb/b;->a(Leb/b;)V

    iget v0, v4, Leb/b;->c:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7e

    const/4 v0, -0x1

    goto :goto_80

    :cond_7e
    aget v0, v2, v0

    :goto_80
    invoke-virtual {p2}, Ldb/d;->a()V

    iput v6, p2, Ldb/d;->a:I

    iget v3, p2, Ldb/d;->b:I

    if-ne v3, v6, :cond_8a

    const/4 v6, 0x2

    :cond_8a
    iput v6, p2, Ldb/d;->c:I

    iput v0, p2, Ldb/d;->e:I

    invoke-virtual {p2}, Ldb/d;->c()V

    iget v0, v4, Leb/b;->f:I

    iput v0, p2, Ldb/d;->j:I

    iget-object v3, p0, Ldb/h;->b:Ldb/b;

    iget-object v5, v3, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v5}, Landroidx/recyclerview/widget/t;->k()I

    move-result v5

    sub-int/2addr v0, v5

    invoke-virtual {p2, v0}, Ldb/d;->d(I)V

    invoke-virtual {p0, p2, p3, p4, p5}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    iget v0, v4, Leb/b;->d:I

    if-ne v0, v1, :cond_aa

    const/4 v0, -0x1

    goto :goto_ac

    :cond_aa
    aget v0, v2, v0

    :goto_ac
    invoke-virtual {p2}, Ldb/d;->a()V

    iput v7, p2, Ldb/d;->a:I

    iget v2, p2, Ldb/d;->b:I

    iput v2, p2, Ldb/d;->c:I

    iput v0, p2, Ldb/d;->e:I

    invoke-virtual {p2}, Ldb/d;->c()V

    iget v0, v4, Leb/b;->g:I

    iput v0, p2, Ldb/d;->j:I

    iget-object v0, v3, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/t;->g()I

    move-result v0

    iget v2, p2, Ldb/d;->j:I

    sub-int/2addr v0, v2

    invoke-virtual {p2, v0}, Ldb/d;->d(I)V

    invoke-virtual {p0, p2, p3, p4, p5}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    iput v1, p0, Leb/a;->r:I

    return-object p1

    :cond_d0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Required value was null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Ldb/e;)V
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v7, p5

    iget-object v8, v0, Ldb/h;->b:Ldb/b;

    iget-object v9, v8, Ldb/b;->b:Lab/c;

    iget v4, v6, Ldb/d;->j:I

    iget-object v10, v0, Leb/a;->o:Leb/b;

    invoke-virtual {v10, v4}, Leb/b;->b(I)V

    iget-object v11, v10, Leb/b;->h:[I

    iget-object v12, v10, Leb/b;->i:[I

    iget v13, v10, Leb/b;->a:I

    iget v4, v6, Ldb/d;->e:I

    invoke-virtual {v0, v4, v2, v3}, Leb/a;->l(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result v4

    iget v5, v6, Ldb/d;->e:I

    invoke-virtual {v0, v5, v2, v3}, Leb/a;->m(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result v5

    invoke-virtual {v6}, Ldb/d;->b()Z

    move-result v14

    iget-boolean v15, v6, Ldb/d;->f:Z

    if-eq v14, v15, :cond_34

    sub-int v5, v13, v4

    goto :goto_35

    :cond_34
    add-int/2addr v5, v4

    :goto_35
    move/from16 v16, v5

    const/4 v15, 0x0

    :goto_38
    iget-object v5, v0, Leb/a;->n:[Landroid/view/View;

    move-object/from16 v17, v5

    if-ge v15, v13, :cond_52

    invoke-interface {v1, v6, v3}, Lgb/c;->b(Ldb/d;Landroidx/recyclerview/widget/RecyclerView$z;)Z

    move-result v18

    if-eqz v18, :cond_52

    if-lez v16, :cond_52

    iget v14, v6, Ldb/d;->e:I

    invoke-virtual {v0, v14, v2, v3}, Leb/a;->m(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result v5

    if-gt v5, v13, :cond_c5

    sub-int v16, v16, v5

    if-gez v16, :cond_59

    :cond_52
    move-object/from16 v20, v9

    move-object/from16 v21, v11

    const/4 v3, -0x1

    goto/16 :goto_dc

    :cond_59
    move-object/from16 v20, v9

    invoke-interface {v1, v6}, Lgb/c;->a(Ldb/d;)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v21

    move-object/from16 v1, v21

    check-cast v1, Lab/a;

    move-object/from16 v21, v11

    iget-boolean v11, v3, Landroidx/recyclerview/widget/RecyclerView$z;->g:Z

    if-nez v11, :cond_72

    invoke-virtual {v8, v14}, Ldb/b;->g(I)I

    move-result v11

    goto :goto_a0

    :cond_72
    iget-object v11, v0, Leb/a;->p:Leb/c;

    iget-object v11, v11, Leb/c;->d:Landroid/util/SparseIntArray;

    const/4 v3, -0x1

    invoke-virtual {v11, v14, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v11

    if-eq v11, v3, :cond_7e

    goto :goto_a0

    :cond_7e
    invoke-virtual {v2, v14}, Landroidx/recyclerview/widget/RecyclerView$v;->b(I)I

    move-result v11

    if-ne v11, v3, :cond_9c

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v11, "Cannot find post layout position for pre layout position: "

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v11, "DpadRecyclerView"

    invoke-static {v11, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v8, v14}, Ldb/b;->g(I)I

    move-result v11

    goto :goto_a0

    :cond_9c
    invoke-virtual {v8, v11}, Ldb/b;->g(I)I

    move-result v11

    :goto_a0
    iput v4, v1, Lab/a;->g:I

    iput v11, v1, Lab/a;->h:I

    iput v5, v1, Lab/a;->f:I

    iget v1, v0, Leb/a;->r:I

    if-ne v14, v1, :cond_ac

    iput-object v9, v0, Leb/a;->s:Landroid/view/View;

    :cond_ac
    aput-object v9, v17, v15

    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v6}, Ldb/d;->b()Z

    move-result v1

    iget-boolean v3, v6, Ldb/d;->f:Z

    if-eq v1, v3, :cond_c3

    add-int/2addr v4, v5

    :goto_b9
    move-object/from16 v1, p2

    move-object/from16 v3, p4

    move-object/from16 v9, v20

    move-object/from16 v11, v21

    goto/16 :goto_38

    :cond_c3
    sub-int/2addr v4, v5

    goto :goto_b9

    :cond_c5
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, " requires "

    const-string v3, ", but spanCount is "

    const-string v4, "Item at position "

    invoke-static {v4, v14, v2, v5, v3}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_dc
    iget-object v1, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/t;->j()I

    move-result v9

    const/4 v11, 0x0

    :goto_e3
    const-string v14, "Required value was null."

    iget-object v1, v0, Leb/a;->l:Ldb/f;

    iget-object v2, v0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v4, v0, Leb/a;->m:Landroid/graphics/Rect;

    if-ge v11, v15, :cond_1f1

    move-object/from16 v16, v1

    aget-object v1, v17, v11

    if-eqz v1, :cond_1eb

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    check-cast v14, Lab/a;

    invoke-virtual {v0, v1, v6}, Ldb/h;->a(Landroid/view/View;Ldb/d;)V

    invoke-virtual {v2, v4, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->d(Landroid/graphics/Rect;Landroid/view/View;)V

    iget v3, v4, Landroid/graphics/Rect;->top:I

    iget v5, v4, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v5

    iget v5, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v3, v5

    iget v5, v14, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v3, v5

    iget v5, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v4

    iget v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v5, v4

    iget v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v5, v4

    iget v4, v14, Lab/a;->g:I

    iget v0, v14, Lab/a;->f:I

    move/from16 p3, v0

    iget-boolean v0, v6, Ldb/d;->f:Z

    if-nez v0, :cond_127

    add-int v0, v4, p3

    aget v0, v12, v0

    aget v4, v12, v4

    sub-int/2addr v0, v4

    goto :goto_131

    :cond_127
    sub-int v0, v13, v4

    aget v4, v12, v0

    sub-int v0, v0, p3

    aget v0, v12, v0

    sub-int v0, v4, v0

    :goto_131
    invoke-virtual/range {v20 .. v20}, Lab/c;->b()Z

    move-result v4

    if-eqz v4, :cond_152

    iget v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    move-object/from16 p3, v1

    const/4 v1, 0x0

    invoke-static {v0, v9, v5, v4, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->x(IIIIZ)I

    move-result v0

    iget-object v4, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t;->l()I

    move-result v4

    iget v2, v2, Landroidx/recyclerview/widget/RecyclerView$o;->m:I

    iget v5, v14, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    const/4 v1, 0x1

    invoke-static {v4, v2, v3, v5, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->x(IIIIZ)I

    move-result v1

    move v3, v0

    move v4, v1

    goto :goto_16d

    :cond_152
    move-object/from16 p3, v1

    const/4 v1, 0x1

    iget v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    const/4 v1, 0x0

    invoke-static {v0, v9, v3, v4, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->x(IIIIZ)I

    move-result v0

    iget-object v1, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/t;->l()I

    move-result v1

    iget v2, v2, Landroidx/recyclerview/widget/RecyclerView$o;->l:I

    iget v3, v14, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    const/4 v4, 0x1

    invoke-static {v1, v2, v5, v3, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->x(IIIIZ)I

    move-result v1

    move v4, v0

    move v3, v1

    :goto_16d
    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 p2, v9

    move-object v2, v14

    move-object/from16 v14, v16

    const/4 v9, -0x1

    invoke-virtual/range {v0 .. v5}, Leb/a;->o(Landroid/view/View;Lab/a;IIZ)V

    invoke-interface {v14, v1}, Ldb/f;->b(Landroid/view/View;)V

    iget-object v0, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result v0

    invoke-virtual {v6}, Ldb/d;->b()Z

    move-result v1

    if-eqz v1, :cond_1b7

    iget-object v1, v2, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result v1

    iget v3, v2, Lab/a;->g:I

    iget v2, v2, Lab/a;->f:I

    add-int/2addr v2, v3

    add-int/lit8 v4, v2, -0x1

    iput v4, v10, Leb/b;->d:I

    iget v4, v10, Leb/b;->e:I

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v10, Leb/b;->e:I

    move v0, v3

    :goto_1a2
    if-ge v0, v2, :cond_1a9

    aput v1, v21, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1a2

    :cond_1a9
    iget v0, v10, Leb/b;->f:I

    iget v1, v10, Leb/b;->e:I

    add-int/2addr v0, v1

    iput v0, v10, Leb/b;->g:I

    iget v0, v10, Leb/b;->c:I

    if-ne v0, v9, :cond_1e2

    iput v3, v10, Leb/b;->c:I

    goto :goto_1e2

    :cond_1b7
    iget-object v1, v2, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result v1

    iget v3, v2, Lab/a;->g:I

    iget v2, v2, Lab/a;->f:I

    iput v3, v10, Leb/b;->c:I

    iget v4, v10, Leb/b;->e:I

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v10, Leb/b;->e:I

    add-int/2addr v2, v3

    :goto_1cc
    if-ge v3, v2, :cond_1d3

    aput v1, v21, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1cc

    :cond_1d3
    iget v0, v10, Leb/b;->g:I

    iget v1, v10, Leb/b;->e:I

    sub-int/2addr v0, v1

    iput v0, v10, Leb/b;->f:I

    iget v0, v10, Leb/b;->d:I

    if-ne v0, v9, :cond_1e2

    add-int/lit8 v2, v2, -0x1

    iput v2, v10, Leb/b;->d:I

    :cond_1e2
    :goto_1e2
    add-int/lit8 v11, v11, 0x1

    const/4 v3, -0x1

    move-object/from16 v0, p0

    move/from16 v9, p2

    goto/16 :goto_e3

    :cond_1eb
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v14}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f1
    move-object v9, v1

    move-object/from16 v11, v17

    const/4 v1, 0x1

    iget v0, v10, Leb/b;->e:I

    iput v0, v7, Ldb/e;->a:I

    const/4 v3, 0x0

    :goto_1fa
    if-ge v3, v15, :cond_2d6

    const/4 v5, 0x1

    aget-object v1, v11, v3

    if-eqz v1, :cond_2ce

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Lab/a;

    move-object/from16 v16, v2

    iget-object v2, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result v2

    if-eq v2, v0, :cond_2b6

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$p;->b:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iput v2, v4, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$p;->b:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iput v2, v4, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$p;->b:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    iput v2, v4, Landroid/graphics/Rect;->right:I

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$p;->b:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    iput v2, v4, Landroid/graphics/Rect;->bottom:I

    move/from16 v17, v0

    iget v0, v4, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, v2

    iget v2, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v0, v2

    iget v2, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v0, v2

    iget v2, v4, Landroid/graphics/Rect;->left:I

    move-object/from16 p3, v1

    iget v1, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v1

    iget v1, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v2, v1

    iget v1, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v2, v1

    iget v1, v5, Lab/a;->g:I

    move/from16 v19, v1

    iget v1, v5, Lab/a;->f:I

    move/from16 v21, v1

    iget-boolean v1, v6, Ldb/d;->f:Z

    if-nez v1, :cond_270

    add-int v1, v19, v21

    aget v1, v12, v1

    aget v19, v12, v19

    sub-int v1, v1, v19

    goto :goto_27a

    :cond_270
    sub-int v1, v13, v19

    aget v19, v12, v1

    sub-int v1, v1, v21

    aget v1, v12, v1

    sub-int v1, v19, v1

    :goto_27a
    invoke-virtual/range {v20 .. v20}, Lab/c;->b()Z

    move-result v19

    move/from16 v21, v3

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v19, :cond_299

    move-object/from16 v19, v4

    iget v4, v5, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    move-object/from16 v22, v12

    const/4 v12, 0x0

    invoke-static {v1, v3, v2, v4, v12}, Landroidx/recyclerview/widget/RecyclerView$o;->x(IIIIZ)I

    move-result v1

    sub-int v0, v17, v0

    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    move v3, v1

    :goto_296
    move v4, v0

    move-object v2, v5

    goto :goto_2ac

    :cond_299
    move-object/from16 v19, v4

    move-object/from16 v22, v12

    const/4 v12, 0x0

    sub-int v2, v17, v2

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    iget v4, v5, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v1, v3, v0, v4, v12}, Landroidx/recyclerview/widget/RecyclerView$o;->x(IIIIZ)I

    move-result v0

    move v3, v2

    goto :goto_296

    :goto_2ac
    const/4 v5, 0x1

    const/4 v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-virtual/range {v0 .. v5}, Leb/a;->o(Landroid/view/View;Lab/a;IIZ)V

    goto :goto_2c1

    :cond_2b6
    move/from16 v17, v0

    move/from16 v21, v3

    move-object/from16 v19, v4

    move-object/from16 v22, v12

    const/4 v12, 0x1

    move-object/from16 v0, p0

    :goto_2c1
    add-int/lit8 v3, v21, 0x1

    move-object/from16 v2, v16

    move/from16 v0, v17

    move-object/from16 v4, v19

    move-object/from16 v12, v22

    const/4 v1, 0x1

    goto/16 :goto_1fa

    :cond_2ce
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v14}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2d6
    move-object/from16 v0, p0

    move-object/from16 v16, v2

    move-object/from16 v22, v12

    const/4 v12, 0x1

    iget-boolean v1, v6, Ldb/d;->l:Z

    iget v2, v6, Ldb/d;->a:I

    if-ne v2, v12, :cond_2e5

    const/4 v5, 0x1

    goto :goto_2e6

    :cond_2e5
    const/4 v5, 0x0

    :goto_2e6
    iget v2, v6, Ldb/d;->j:I

    iget v3, v10, Leb/b;->e:I

    iget-object v4, v0, Ldb/h;->d:Ldb/i;

    if-eqz v1, :cond_2fc

    if-eqz v5, :cond_2f6

    iput v2, v4, Ldb/i;->d:I

    sub-int/2addr v2, v3

    iput v2, v4, Ldb/i;->b:I

    goto :goto_309

    :cond_2f6
    iput v2, v4, Ldb/i;->b:I

    add-int/2addr v2, v3

    iput v2, v4, Ldb/i;->d:I

    goto :goto_309

    :cond_2fc
    if-eqz v5, :cond_304

    iput v2, v4, Ldb/i;->c:I

    sub-int/2addr v2, v3

    iput v2, v4, Ldb/i;->a:I

    goto :goto_309

    :cond_304
    iput v2, v4, Ldb/i;->a:I

    add-int/2addr v2, v3

    iput v2, v4, Ldb/i;->c:I

    :goto_309
    const/4 v1, 0x0

    const/4 v5, 0x0

    :goto_30b
    if-ge v1, v15, :cond_39c

    aget-object v2, v11, v1

    if-eqz v2, :cond_396

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lab/a;

    iget-object v10, v8, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v10, v2}, Landroidx/recyclerview/widget/t;->d(Landroid/view/View;)I

    move-result v10

    iget-boolean v12, v6, Ldb/d;->l:Z

    if-eqz v12, :cond_345

    iget-boolean v12, v6, Ldb/d;->f:Z

    if-nez v12, :cond_334

    invoke-virtual/range {v16 .. v16}, Landroidx/recyclerview/widget/RecyclerView$o;->I()I

    move-result v12

    iget v3, v3, Lab/a;->g:I

    aget v3, v22, v3

    add-int/2addr v12, v3

    iput v12, v4, Ldb/i;->a:I

    add-int/2addr v12, v10

    iput v12, v4, Ldb/i;->c:I

    goto :goto_368

    :cond_334
    iget v3, v3, Lab/a;->g:I

    sub-int v3, v13, v3

    aget v3, v22, v3

    invoke-virtual/range {v16 .. v16}, Landroidx/recyclerview/widget/RecyclerView$o;->J()I

    move-result v12

    sub-int/2addr v3, v12

    iput v3, v4, Ldb/i;->c:I

    sub-int/2addr v3, v10

    iput v3, v4, Ldb/i;->a:I

    goto :goto_368

    :cond_345
    iget-boolean v12, v6, Ldb/d;->f:Z

    if-nez v12, :cond_358

    invoke-virtual/range {v16 .. v16}, Landroidx/recyclerview/widget/RecyclerView$o;->K()I

    move-result v12

    iget v3, v3, Lab/a;->g:I

    aget v3, v22, v3

    add-int/2addr v12, v3

    iput v12, v4, Ldb/i;->b:I

    add-int/2addr v12, v10

    iput v12, v4, Ldb/i;->d:I

    goto :goto_368

    :cond_358
    iget v3, v3, Lab/a;->g:I

    sub-int v3, v13, v3

    aget v3, v22, v3

    invoke-virtual/range {v16 .. v16}, Landroidx/recyclerview/widget/RecyclerView$o;->H()I

    move-result v12

    sub-int/2addr v3, v12

    iput v3, v4, Ldb/i;->d:I

    sub-int/2addr v3, v10

    iput v3, v4, Ldb/i;->b:I

    :goto_368
    iget v3, v4, Ldb/i;->a:I

    iget v10, v4, Ldb/i;->b:I

    iget v12, v4, Ldb/i;->c:I

    iget v0, v4, Ldb/i;->d:I

    invoke-static {v2, v3, v10, v12, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->U(Landroid/view/View;IIII)V

    invoke-interface {v9, v2}, Ldb/f;->c(Landroid/view/View;)V

    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$d0;->isRemoved()Z

    move-result v2

    if-nez v2, :cond_38e

    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$d0;->isUpdated()Z

    move-result v0

    if-eqz v0, :cond_38f

    :cond_38e
    const/4 v5, 0x1

    :cond_38f
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v0, p0

    const/4 v12, 0x1

    goto/16 :goto_30b

    :cond_396
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v14}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_39c
    const/4 v1, 0x0

    iput v1, v4, Ldb/i;->a:I

    iput v1, v4, Ldb/i;->b:I

    iput v1, v4, Ldb/i;->c:I

    iput v1, v4, Ldb/i;->d:I

    invoke-interface {v9}, Ldb/f;->a()V

    const/4 v0, 0x0

    invoke-static {v11, v0}, La8/d;->j([Ljava/lang/Object;Led/z;)V

    iput-boolean v5, v7, Ldb/e;->b:Z

    return-void
.end method

.method public final e(Landroid/view/View;Landroid/view/View;Ldb/d;Lgb/b;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    invoke-static/range {p1 .. p1}, Ldb/b;->f(Landroid/view/View;)I

    move-result v5

    new-instance v6, Lv/h;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lv/h;-><init>(I)V

    new-instance v8, Lv/h;

    invoke-direct {v8, v7}, Lv/h;-><init>(I)V

    iget-object v9, v2, Lgb/b;->a:Lv/h;

    invoke-virtual {v9}, Lv/h;->f()I

    move-result v10

    const/4 v11, 0x0

    :goto_20
    iget-object v14, v0, Ldb/h;->b:Ldb/b;

    if-ge v11, v10, :cond_67

    invoke-virtual {v9, v11}, Lv/h;->d(I)I

    move-result v15

    invoke-virtual {v9, v11}, Lv/h;->g(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$d0;

    iget-object v12, v7, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Lab/a;

    iget v12, v12, Lab/a;->h:I

    const/4 v13, -0x1

    if-eq v12, v13, :cond_63

    if-ge v15, v5, :cond_41

    const/4 v13, 0x1

    goto :goto_42

    :cond_41
    const/4 v13, 0x0

    :goto_42
    iget-boolean v15, v1, Ldb/d;->f:Z

    if-eq v13, v15, :cond_48

    const/4 v13, 0x1

    goto :goto_49

    :cond_48
    const/4 v13, 0x2

    :goto_49
    iget-object v7, v7, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v14, v14, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v14, v7}, Landroidx/recyclerview/widget/t;->c(Landroid/view/View;)I

    move-result v7

    const/4 v14, 0x1

    if-ne v13, v14, :cond_5c

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v12, v7}, Lv/h;->e(ILjava/lang/Object;)V

    goto :goto_63

    :cond_5c
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v8, v12, v7}, Lv/h;->e(ILjava/lang/Object;)V

    :cond_63
    :goto_63
    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x0

    goto :goto_20

    :cond_67
    invoke-virtual {v6}, Lv/h;->f()I

    move-result v5

    const/4 v7, 0x0

    const/4 v9, 0x0

    :goto_6d
    if-ge v7, v5, :cond_80

    invoke-virtual {v6, v7}, Lv/h;->d(I)I

    invoke-virtual {v6, v7}, Lv/h;->g(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    add-int/2addr v9, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_6d

    :cond_80
    invoke-virtual {v8}, Lv/h;->f()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_86
    if-ge v7, v5, :cond_99

    invoke-virtual {v8, v7}, Lv/h;->d(I)I

    invoke-virtual {v8, v7}, Lv/h;->g(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    add-int/2addr v6, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_86

    :cond_99
    sget v5, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    if-lez v9, :cond_c8

    invoke-static/range {p1 .. p1}, Ldb/b;->f(Landroid/view/View;)I

    move-result v5

    invoke-virtual {v1}, Ldb/d;->a()V

    const/4 v7, 0x1

    iput v7, v1, Ldb/d;->a:I

    iget v8, v1, Ldb/d;->b:I

    if-ne v8, v7, :cond_ad

    const/4 v13, 0x2

    goto :goto_ae

    :cond_ad
    const/4 v13, 0x1

    :goto_ae
    iput v13, v1, Ldb/d;->c:I

    iput v5, v1, Ldb/d;->e:I

    invoke-virtual {v1}, Ldb/d;->c()V

    iget-object v5, v14, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    move-object/from16 v7, p1

    invoke-virtual {v5, v7}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v5

    iput v5, v1, Ldb/d;->j:I

    invoke-virtual {v1, v9}, Ldb/d;->d(I)V

    invoke-virtual {v2, v1}, Lgb/b;->d(Ldb/d;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    :cond_c8
    if-lez v6, :cond_f0

    invoke-static/range {p2 .. p2}, Ldb/b;->f(Landroid/view/View;)I

    move-result v5

    invoke-virtual {v1}, Ldb/d;->a()V

    const/4 v7, 0x2

    iput v7, v1, Ldb/d;->a:I

    iget v7, v1, Ldb/d;->b:I

    iput v7, v1, Ldb/d;->c:I

    iput v5, v1, Ldb/d;->e:I

    invoke-virtual {v1}, Ldb/d;->c()V

    iget-object v5, v14, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    move-object/from16 v7, p2

    invoke-virtual {v5, v7}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v5

    iput v5, v1, Ldb/d;->j:I

    invoke-virtual {v1, v6}, Ldb/d;->d(I)V

    invoke-virtual {v2, v1}, Lgb/b;->d(Ldb/d;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    :cond_f0
    return-void
.end method

.method public final g(I)V
    .registers 4

    iget-object v0, p0, Leb/a;->o:Leb/b;

    iget v1, v0, Leb/b;->f:I

    add-int/2addr v1, p1

    iput v1, v0, Leb/b;->f:I

    iget v1, v0, Leb/b;->g:I

    add-int/2addr v1, p1

    iput v1, v0, Leb/b;->g:I

    iget-object v0, p0, Leb/a;->q:Leb/b;

    iget v1, v0, Leb/b;->f:I

    add-int/2addr v1, p1

    iput v1, v0, Leb/b;->f:I

    iget v1, v0, Leb/b;->g:I

    add-int/2addr v1, p1

    iput v1, v0, Leb/b;->g:I

    return-void
.end method

.method public final h()V
    .registers 3

    iget-object v0, p0, Leb/a;->p:Leb/c;

    iget-object v1, v0, Leb/c;->b:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, v0, Leb/c;->c:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public final i(Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 9

    invoke-super {p0, p1}, Ldb/h;->i(Landroidx/recyclerview/widget/RecyclerView$z;)V

    iget-object p1, p0, Leb/a;->p:Leb/c;

    iget-object v0, p1, Leb/c;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v1

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_39

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_15

    goto :goto_36

    :cond_15
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lab/a;

    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result v4

    iget-object v5, p1, Leb/c;->b:Landroid/util/SparseIntArray;

    iget v6, v3, Lab/a;->f:I

    invoke-virtual {v5, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    iget-object v5, p1, Leb/c;->c:Landroid/util/SparseIntArray;

    iget v6, v3, Lab/a;->g:I

    invoke-virtual {v5, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    iget-object v5, p1, Leb/c;->d:Landroid/util/SparseIntArray;

    iget v3, v3, Lab/a;->h:I

    invoke-virtual {v5, v4, v3}, Landroid/util/SparseIntArray;->put(II)V

    :goto_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_39
    iget-object p1, p0, Ldb/h;->b:Ldb/b;

    iget-object p1, p1, Ldb/b;->d:Landroidx/recyclerview/widget/t;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t;->l()I

    move-result p1

    iget-object v0, p0, Leb/a;->o:Leb/b;

    invoke-virtual {v0, p1}, Leb/b;->c(I)V

    iget-object p1, p0, Leb/a;->q:Leb/b;

    iget v0, v0, Leb/b;->b:I

    invoke-virtual {p1, v0}, Leb/b;->c(I)V

    return-void
.end method

.method public final l(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 6

    iget-boolean p3, p3, Landroidx/recyclerview/widget/RecyclerView$z;->g:Z

    iget-object v0, p0, Ldb/h;->b:Ldb/b;

    if-nez p3, :cond_c

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p2}, Ldb/b;->h(IZ)I

    move-result p1

    return p1

    :cond_c
    iget-object p3, p0, Leb/a;->p:Leb/c;

    iget-object p3, p3, Leb/c;->c:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {p3, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p3

    if-eq p3, v1, :cond_18

    return p3

    :cond_18
    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/RecyclerView$v;->b(I)I

    move-result p2

    const/4 p3, 0x0

    if-ne p2, v1, :cond_37

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Cannot find post layout position for pre layout position: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "DpadRecyclerView"

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, p1, p3}, Ldb/b;->h(IZ)I

    move-result p1

    return p1

    :cond_37
    invoke-virtual {v0, p2, p3}, Ldb/b;->h(IZ)I

    move-result p1

    return p1
.end method

.method public final m(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 7

    iget-object v0, p0, Ldb/h;->b:Ldb/b;

    iget-object v0, v0, Ldb/b;->b:Lab/c;

    iget-boolean p3, p3, Landroidx/recyclerview/widget/RecyclerView$z;->g:Z

    const/4 v1, 0x1

    if-nez p3, :cond_f

    iget-object p1, v0, Lab/c;->t:Lza/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v1

    :cond_f
    iget-object p3, p0, Leb/a;->p:Leb/c;

    iget-object p3, p3, Leb/c;->b:Landroid/util/SparseIntArray;

    const/4 v2, -0x1

    invoke-virtual {p3, p1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result p3

    if-eq p3, v2, :cond_1b

    return p3

    :cond_1b
    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/RecyclerView$v;->b(I)I

    move-result p2

    if-ne p2, v2, :cond_3a

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Cannot find post layout position for pre layout position: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DpadRecyclerView"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, v0, Lab/c;->t:Lza/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v1

    :cond_3a
    iget-object p1, v0, Lab/c;->t:Lza/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v1
.end method

.method public final o(Landroid/view/View;Lab/a;IIZ)V
    .registers 7

    iget-object v0, p0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-boolean v0, v0, Landroidx/recyclerview/widget/RecyclerView$o;->h:Z

    if-eqz p5, :cond_21

    if-eqz v0, :cond_43

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p5

    iget v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-static {p5, p3, v0}, Leb/a;->n(III)Z

    move-result p5

    if-eqz p5, :cond_43

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p5

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {p5, p4, p2}, Leb/a;->n(III)Z

    move-result p2

    if-nez p2, :cond_42

    goto :goto_43

    :cond_21
    invoke-virtual {p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result p5

    if-nez p5, :cond_43

    if-eqz v0, :cond_43

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p5

    iget v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-static {p5, p3, v0}, Leb/a;->n(III)Z

    move-result p5

    if-eqz p5, :cond_43

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p5

    iget p2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {p5, p4, p2}, Leb/a;->n(III)Z

    move-result p2

    if-nez p2, :cond_42

    goto :goto_43

    :cond_42
    return-void

    :cond_43
    :goto_43
    invoke-virtual {p1, p3, p4}, Landroid/view/View;->measure(II)V

    return-void
.end method
