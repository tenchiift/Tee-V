###### Class bb.b (bb.b)
.class public final Lbb/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Ldb/b;

.field public c:Lcom/rubensousa/dpadrecyclerview/ChildAlignment;

.field public d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

.field public final e:Lbb/c;

.field public final f:Lbb/a;

.field public g:Z

.field public h:Z


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iput-object p2, p0, Lbb/b;->b:Ldb/b;

    new-instance p1, Lcom/rubensousa/dpadrecyclerview/ChildAlignment;

    const/4 p2, 0x0

    const/16 v0, 0x1e

    const/4 v1, 0x0

    invoke-direct {p1, v1, p2, v1, v0}, Lcom/rubensousa/dpadrecyclerview/ChildAlignment;-><init>(IFZI)V

    iput-object p1, p0, Lbb/b;->c:Lcom/rubensousa/dpadrecyclerview/ChildAlignment;

    new-instance v2, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    sget-object v3, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    sget-object p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    const/4 v4, 0x0

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;-><init>(Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;IFZZ)V

    iput-object v2, p0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    new-instance p1, Lbb/c;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/high16 p2, -0x80000000

    iput p2, p1, Lbb/c;->a:I

    const v0, 0x7fffffff

    iput v0, p1, Lbb/c;->b:I

    iput v0, p1, Lbb/c;->g:I

    iput p2, p1, Lbb/c;->h:I

    iput-object p1, p0, Lbb/b;->e:Lbb/c;

    new-instance p1, Lbb/a;

    invoke-direct {p1, v1}, Lbb/a;-><init>(I)V

    iput-object p1, p0, Lbb/b;->f:Lbb/a;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lbb/b;->g:Z

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Landroid/view/View;)I
    .registers 5

    invoke-virtual {p0, p1}, Lbb/b;->f(Landroid/view/View;)V

    invoke-virtual {p0}, Lbb/b;->g()V

    invoke-virtual {p0, p1}, Lbb/b;->b(Landroid/view/View;)I

    move-result v0

    if-eqz p2, :cond_28

    invoke-virtual {p0, p1, p2}, Lbb/b;->d(Landroid/view/View;Landroid/view/View;)I

    move-result p2

    if-eqz p2, :cond_28

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lab/a;

    iget-object p1, p1, Lab/a;->i:[I

    if-eqz p1, :cond_28

    array-length v1, p1

    if-nez v1, :cond_20

    goto :goto_28

    :cond_20
    aget p2, p1, p2

    const/4 v1, 0x0

    aget p1, p1, v1

    sub-int/2addr p2, p1

    add-int/2addr p2, v0

    return p2

    :cond_28
    :goto_28
    return v0
.end method

.method public final b(Landroid/view/View;)I
    .registers 7

    invoke-virtual {p0, p1}, Lbb/b;->c(Landroid/view/View;)I

    move-result p1

    iget-object v0, p0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    iget-object v1, p0, Lbb/b;->e:Lbb/c;

    invoke-virtual {v1, v0}, Lbb/c;->a(Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)I

    move-result v2

    invoke-virtual {v1, p1, v2, v0}, Lbb/c;->e(IILcom/rubensousa/dpadrecyclerview/ParentAlignment;)Z

    move-result v3

    invoke-virtual {v1, p1, v2, v0}, Lbb/c;->d(IILcom/rubensousa/dpadrecyclerview/ParentAlignment;)Z

    move-result v0

    iget-boolean v4, v1, Lbb/c;->c:Z

    if-nez v4, :cond_33

    if-eqz v3, :cond_24

    iget v0, v1, Lbb/c;->a:I

    iget v1, v1, Lbb/c;->e:I

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1

    :cond_24
    if-eqz v0, :cond_4e

    iget v0, v1, Lbb/c;->b:I

    iget v2, v1, Lbb/c;->d:I

    iget v1, v1, Lbb/c;->f:I

    sub-int/2addr v2, v1

    sub-int/2addr p1, v2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :cond_33
    if-eqz v0, :cond_42

    iget v0, v1, Lbb/c;->b:I

    iget v2, v1, Lbb/c;->d:I

    iget v1, v1, Lbb/c;->f:I

    sub-int/2addr v2, v1

    sub-int/2addr p1, v2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :cond_42
    if-eqz v3, :cond_4e

    iget v0, v1, Lbb/c;->a:I

    iget v1, v1, Lbb/c;->e:I

    sub-int/2addr p1, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1

    :cond_4e
    sub-int/2addr p1, v2

    return p1
.end method

.method public final c(Landroid/view/View;)I
    .registers 3

    invoke-virtual {p0, p1}, Lbb/b;->f(Landroid/view/View;)V

    iget-boolean v0, p0, Lbb/b;->g:Z

    if-eqz v0, :cond_15

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lab/a;

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iget v0, v0, Lab/a;->e:I

    :goto_13
    add-int/2addr p1, v0

    return p1

    :cond_15
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lab/a;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    iget v0, v0, Lab/a;->e:I

    goto :goto_13
.end method

.method public final d(Landroid/view/View;Landroid/view/View;)I
    .registers 13

    const/4 v0, 0x0

    if-eqz p1, :cond_65

    if-nez p2, :cond_6

    goto :goto_65

    :cond_6
    iget-object v1, p0, Lbb/b;->b:Ldb/b;

    invoke-virtual {v1, p1}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v1

    instance-of v2, v1, Lza/i;

    if-nez v2, :cond_11

    goto :goto_65

    :cond_11
    check-cast v1, Lza/i;

    invoke-interface {v1}, Lza/i;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_65

    :cond_1e
    :goto_1e
    if-eq p2, p1, :cond_65

    if-eqz p2, :cond_65

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eq v2, v4, :cond_58

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    :goto_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_58

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v5, 0x1

    if-ltz v5, :cond_54

    check-cast v6, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v8

    if-eq v8, v4, :cond_52

    iget v9, v6, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->g:I

    if-eq v9, v4, :cond_4d

    goto :goto_4f

    :cond_4d
    iget v9, v6, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->f:I

    :goto_4f
    if-ne v9, v8, :cond_52

    return v5

    :cond_52
    move v5, v7

    goto :goto_32

    :cond_54
    invoke-static {}, Ldc/l;->N()V

    throw v3

    :cond_58
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of v2, p2, Landroid/view/View;

    if-eqz v2, :cond_63

    check-cast p2, Landroid/view/View;

    goto :goto_1e

    :cond_63
    move-object p2, v3

    goto :goto_1e

    :cond_65
    :goto_65
    return v0
.end method

.method public final e(ILandroid/view/View;)Landroid/view/View;
    .registers 6

    iget-object v0, p0, Lbb/b;->b:Ldb/b;

    invoke-virtual {v0, p2}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    instance-of v1, v0, Lza/i;

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    check-cast v0, Lza/i;

    goto :goto_f

    :cond_e
    move-object v0, v2

    :goto_f
    if-eqz v0, :cond_32

    invoke-interface {v0}, Lza/i;->b()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_18

    goto :goto_32

    :cond_18
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_1f

    goto :goto_32

    :cond_1f
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;

    iget v0, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->g:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2b

    goto :goto_2d

    :cond_2b
    iget v0, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->f:I

    :goto_2d
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_32
    :goto_32
    return-object v2
.end method

.method public final f(Landroid/view/View;)V
    .registers 16

    move-object v1, p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lab/a;

    iget-object v0, p0, Lbb/b;->b:Ldb/b;

    invoke-virtual {v0, p1}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    if-nez v0, :cond_11

    return-void

    :cond_11
    instance-of v2, v0, Lza/i;

    const/4 v7, 0x0

    if-eqz v2, :cond_1d

    check-cast v0, Lza/i;

    invoke-interface {v0}, Lza/i;->b()Ljava/util/List;

    move-result-object v0

    goto :goto_1e

    :cond_1d
    move-object v0, v7

    :goto_1e
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    if-eqz v2, :cond_91

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2b

    goto/16 :goto_91

    :cond_2b
    iget-boolean v4, p0, Lbb/b;->g:Z

    iget-boolean v5, p0, Lbb/b;->h:Z

    move-object v2, v0

    iget-object v0, p0, Lbb/b;->f:Lbb/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v6, Lab/a;->i:[I

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_3f

    goto :goto_85

    :cond_3f
    if-eqz v3, :cond_4b

    array-length v8, v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v10

    if-eq v8, v10, :cond_49

    goto :goto_4b

    :cond_49
    :goto_49
    move-object v8, v3

    goto :goto_52

    :cond_4b
    :goto_4b
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [I

    goto :goto_49

    :goto_52
    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v11, 0x0

    :goto_59
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_84

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v12, v11, 0x1

    if-ltz v11, :cond_80

    move-object v3, v2

    check-cast v3, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;

    iget v2, v3, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->f:I

    const/4 v13, -0x1

    if-eq v2, v13, :cond_76

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_76

    goto :goto_77

    :cond_76
    move-object v2, v1

    :goto_77
    invoke-virtual/range {v0 .. v5}, Lbb/a;->l(Landroid/view/View;Landroid/view/View;Lza/r;ZZ)I

    move-result v2

    aput v2, v8, v11

    move-object v1, p1

    move v11, v12

    goto :goto_59

    :cond_80
    invoke-static {}, Ldc/l;->N()V

    throw v7

    :cond_84
    move-object v7, v8

    :goto_85
    iput-object v7, v6, Lab/a;->i:[I

    if-nez v7, :cond_8c

    iput v9, v6, Lab/a;->e:I

    return-void

    :cond_8c
    aget v0, v7, v9

    iput v0, v6, Lab/a;->e:I

    return-void

    :cond_91
    :goto_91
    iget-object v3, p0, Lbb/b;->c:Lcom/rubensousa/dpadrecyclerview/ChildAlignment;

    iget-boolean v4, p0, Lbb/b;->g:Z

    iget-boolean v5, p0, Lbb/b;->h:Z

    iget-object v0, p0, Lbb/b;->f:Lbb/a;

    move-object v2, p1

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lbb/a;->l(Landroid/view/View;Landroid/view/View;Lza/r;ZZ)I

    move-result v0

    iput v0, v6, Lab/a;->e:I

    return-void
.end method

.method public final g()V
    .registers 22

    move-object/from16 v0, p0

    iget-object v1, v0, Lbb/b;->b:Ldb/b;

    iget-object v2, v1, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v3, v0, Lbb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v4

    if-nez v4, :cond_10

    goto/16 :goto_1a7

    :cond_10
    iget-boolean v5, v0, Lbb/b;->h:Z

    const/4 v6, -0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v5, :cond_44

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v5

    if-nez v5, :cond_1e

    goto :goto_29

    :cond_1e
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v5

    sub-int/2addr v5, v7

    invoke-virtual {v2, v5}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_2b

    :goto_29
    const/4 v5, -0x1

    goto :goto_2f

    :cond_2b
    invoke-static {v5}, Ldb/b;->b(Landroid/view/View;)I

    move-result v5

    :goto_2f
    sub-int/2addr v4, v7

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v9

    if-nez v9, :cond_37

    goto :goto_42

    :cond_37
    invoke-virtual {v2, v8}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_3e

    goto :goto_42

    :cond_3e
    invoke-static {v2}, Ldb/b;->b(Landroid/view/View;)I

    move-result v6

    :goto_42
    const/4 v2, 0x0

    goto :goto_71

    :cond_44
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v5

    if-nez v5, :cond_4b

    goto :goto_51

    :cond_4b
    invoke-virtual {v2, v8}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_53

    :goto_51
    const/4 v5, -0x1

    goto :goto_57

    :cond_53
    invoke-static {v5}, Ldb/b;->b(Landroid/view/View;)I

    move-result v5

    :goto_57
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v9

    if-nez v9, :cond_5e

    goto :goto_6e

    :cond_5e
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v9

    sub-int/2addr v9, v7

    invoke-virtual {v2, v9}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_6a

    goto :goto_6e

    :cond_6a
    invoke-static {v2}, Ldb/b;->b(Landroid/view/View;)I

    move-result v6

    :goto_6e
    sub-int/2addr v4, v7

    move v2, v4

    const/4 v4, 0x0

    :goto_71
    const/high16 v9, -0x80000000

    const v10, 0x7fffffff

    iget-object v11, v0, Lbb/b;->e:Lbb/c;

    if-ltz v5, :cond_1a8

    if-gez v6, :cond_7e

    goto/16 :goto_1a8

    :cond_7e
    iget-boolean v12, v0, Lbb/b;->h:Z

    if-nez v12, :cond_88

    if-ne v5, v4, :cond_86

    :goto_84
    const/4 v13, 0x1

    goto :goto_8b

    :cond_86
    const/4 v13, 0x0

    goto :goto_8b

    :cond_88
    if-ne v5, v2, :cond_86

    goto :goto_84

    :goto_8b
    if-nez v12, :cond_93

    if-ne v6, v2, :cond_91

    :goto_8f
    const/4 v2, 0x1

    goto :goto_96

    :cond_91
    const/4 v2, 0x0

    goto :goto_96

    :cond_93
    if-ne v6, v4, :cond_91

    goto :goto_8f

    :goto_96
    if-nez v13, :cond_ac

    iget v4, v11, Lbb/c;->g:I

    invoke-static {v4}, Lbb/c;->c(I)Z

    move-result v4

    if-eqz v4, :cond_ac

    if-nez v2, :cond_ac

    iget v4, v11, Lbb/c;->h:I

    invoke-static {v4}, Lbb/c;->c(I)Z

    move-result v4

    if-eqz v4, :cond_ac

    goto/16 :goto_1a7

    :cond_ac
    const/4 v4, 0x0

    if-eqz v13, :cond_117

    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v12

    if-nez v12, :cond_b7

    move-object v12, v4

    goto :goto_d0

    :cond_b7
    iget-boolean v13, v0, Lbb/b;->h:Z

    if-nez v13, :cond_c6

    iget-object v13, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13, v12}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    goto :goto_d0

    :cond_c6
    iget-object v13, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v13, v12}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    :goto_d0
    if-eqz v12, :cond_d7

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_da

    :cond_d7
    const v12, 0x7fffffff

    :goto_da
    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_113

    invoke-virtual {v0, v5}, Lbb/b;->c(Landroid/view/View;)I

    move-result v13

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lab/a;

    iget-object v5, v5, Lab/a;->i:[I

    if-eqz v5, :cond_10f

    array-length v14, v5

    if-nez v14, :cond_f2

    goto :goto_10f

    :cond_f2
    array-length v14, v5

    const-string v15, "Array is empty."

    if-eqz v14, :cond_109

    array-length v14, v5

    sub-int/2addr v14, v7

    aget v7, v5, v14

    array-length v14, v5

    if-eqz v14, :cond_103

    aget v5, v5, v8

    sub-int/2addr v7, v5

    add-int/2addr v13, v7

    goto :goto_10f

    :cond_103
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1, v15}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_109
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1, v15}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_10f
    :goto_10f
    move v15, v12

    move/from16 v17, v13

    goto :goto_11d

    :cond_113
    move v15, v12

    const/16 v17, 0x0

    goto :goto_11d

    :cond_117
    const v15, 0x7fffffff

    const v17, 0x7fffffff

    :goto_11d
    if-eqz v2, :cond_15c

    invoke-virtual {v3, v6}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_126

    goto :goto_13f

    :cond_126
    iget-boolean v4, v0, Lbb/b;->h:Z

    if-nez v4, :cond_135

    iget-object v4, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_13f

    :cond_135
    iget-object v4, v1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :goto_13f
    if-eqz v4, :cond_146

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_148

    :cond_146
    const/high16 v2, -0x80000000

    :goto_148
    invoke-virtual {v3, v6}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_157

    invoke-virtual {v0, v3}, Lbb/b;->c(Landroid/view/View;)I

    move-result v8

    move/from16 v16, v2

    move/from16 v18, v8

    goto :goto_160

    :cond_157
    move/from16 v16, v2

    const/16 v18, 0x0

    goto :goto_160

    :cond_15c
    const/high16 v16, -0x80000000

    const/high16 v18, -0x80000000

    :goto_160
    iget-boolean v2, v0, Lbb/b;->h:Z

    if-nez v2, :cond_18c

    iget-object v14, v0, Lbb/b;->e:Lbb/c;

    iget-object v2, v0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    move-object/from16 v20, v2

    move/from16 v19, v16

    move/from16 v16, v15

    move/from16 v15, v19

    move/from16 v19, v18

    move/from16 v18, v17

    move/from16 v17, v19

    move-object/from16 v19, v2

    invoke-virtual/range {v14 .. v20}, Lbb/c;->f(IIIILcom/rubensousa/dpadrecyclerview/ParentAlignment;Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)V

    iget-boolean v2, v1, Ldb/b;->i:Z

    if-eqz v2, :cond_183

    iput v10, v11, Lbb/c;->g:I

    iput v10, v11, Lbb/c;->b:I

    :cond_183
    iget-boolean v1, v1, Ldb/b;->j:Z

    if-eqz v1, :cond_1a7

    iput v9, v11, Lbb/c;->h:I

    iput v9, v11, Lbb/c;->a:I

    return-void

    :cond_18c
    iget-object v14, v0, Lbb/b;->e:Lbb/c;

    iget-object v2, v0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    move-object/from16 v20, v2

    move-object/from16 v19, v2

    invoke-virtual/range {v14 .. v20}, Lbb/c;->f(IIIILcom/rubensousa/dpadrecyclerview/ParentAlignment;Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)V

    iget-boolean v2, v1, Ldb/b;->i:Z

    if-eqz v2, :cond_19f

    iput v9, v11, Lbb/c;->h:I

    iput v9, v11, Lbb/c;->a:I

    :cond_19f
    iget-boolean v1, v1, Ldb/b;->j:Z

    if-eqz v1, :cond_1a7

    iput v10, v11, Lbb/c;->g:I

    iput v10, v11, Lbb/c;->b:I

    :cond_1a7
    :goto_1a7
    return-void

    :cond_1a8
    :goto_1a8
    iput v9, v11, Lbb/c;->h:I

    iput v9, v11, Lbb/c;->a:I

    iput v10, v11, Lbb/c;->g:I

    iput v10, v11, Lbb/c;->b:I

    return-void
.end method
