###### Class db.h (db.h)
.class public abstract Ldb/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Ldb/b;

.field public final c:Lbb/b;

.field public final d:Ldb/i;

.field public final e:Ldb/j;

.field public final f:Ldb/a;

.field public final g:Ldb/g;

.field public final h:Ldb/d;

.field public final i:Ldb/e;

.field public final j:Lgb/a;

.field public final k:Lgb/b;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iput-object p2, p0, Ldb/h;->b:Ldb/b;

    iput-object p3, p0, Ldb/h;->c:Lbb/b;

    new-instance p3, Ldb/i;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p3, Ldb/i;->a:I

    iput v0, p3, Ldb/i;->b:I

    iput v0, p3, Ldb/i;->c:I

    iput v0, p3, Ldb/i;->d:I

    iput-object p3, p0, Ldb/h;->d:Ldb/i;

    new-instance p3, Ldb/j;

    invoke-direct {p3, p1, p2}, Ldb/j;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;)V

    iput-object p3, p0, Ldb/h;->e:Ldb/j;

    new-instance p1, Ldb/a;

    invoke-direct {p1, p2}, Ldb/a;-><init>(Ldb/b;)V

    iput-object p1, p0, Ldb/h;->f:Ldb/a;

    new-instance p1, Ldb/g;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 p2, -0x1

    iput p2, p1, Ldb/g;->a:I

    iput p2, p1, Ldb/g;->b:I

    const p2, 0x7fffffff

    iput p2, p1, Ldb/g;->c:I

    const/high16 p2, -0x80000000

    iput p2, p1, Ldb/g;->d:I

    iput-object p1, p0, Ldb/h;->g:Ldb/g;

    new-instance p1, Ldb/d;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 p2, 0x2

    iput p2, p1, Ldb/d;->a:I

    iput p2, p1, Ldb/d;->b:I

    iput p2, p1, Ldb/d;->c:I

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldb/d;->g:Z

    const p3, 0x800003

    iput p3, p1, Ldb/d;->k:I

    iput-boolean p2, p1, Ldb/d;->l:Z

    sget-object p2, Lza/a;->a:Lza/a;

    iput-object p2, p1, Ldb/d;->o:Lza/a;

    iput-object p1, p0, Ldb/h;->h:Ldb/d;

    new-instance p1, Ldb/e;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldb/h;->i:Ldb/e;

    new-instance p1, Lgb/a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldb/h;->j:Lgb/a;

    new-instance p1, Lgb/b;

    invoke-direct {p1}, Lgb/b;-><init>()V

    iput-object p1, p0, Ldb/h;->k:Lgb/b;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Ldb/d;)V
    .registers 7

    iget-boolean v0, p2, Ldb/d;->n:Z

    const/4 v1, -0x1

    const/4 v2, 0x0

    iget-object v3, p0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-nez v0, :cond_16

    invoke-virtual {p2}, Ldb/d;->b()Z

    move-result p2

    if-eqz p2, :cond_12

    invoke-virtual {v3, p1, v1, v2}, Landroidx/recyclerview/widget/RecyclerView$o;->b(Landroid/view/View;IZ)V

    return-void

    :cond_12
    invoke-virtual {v3, p1, v2, v2}, Landroidx/recyclerview/widget/RecyclerView$o;->b(Landroid/view/View;IZ)V

    return-void

    :cond_16
    invoke-virtual {p2}, Ldb/d;->b()Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_21

    invoke-virtual {v3, p1, v1, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->b(Landroid/view/View;IZ)V

    return-void

    :cond_21
    invoke-virtual {v3, p1, v2, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->b(Landroid/view/View;IZ)V

    return-void
.end method

.method public final b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I
    .registers 18

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    iget v0, p1, Ldb/d;->d:I

    iget-object v6, p0, Ldb/h;->i:Ldb/e;

    const/4 v7, 0x0

    iput v7, v6, Ldb/e;->a:I

    iput-boolean v7, v6, Ldb/e;->b:Z

    iget-object v8, p0, Ldb/h;->e:Ldb/j;

    invoke-virtual {v8, v3, p1}, Ldb/j;->b(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V

    move v9, v0

    const/4 v10, 0x0

    :goto_14
    invoke-interface {p2, p1, v4}, Lgb/c;->b(Ldb/d;Landroidx/recyclerview/widget/RecyclerView$z;)Z

    move-result v0

    if-eqz v0, :cond_75

    if-gtz v9, :cond_20

    iget-boolean v0, p1, Ldb/d;->m:Z

    if-eqz v0, :cond_75

    :cond_20
    iget-object v5, p0, Ldb/h;->i:Ldb/e;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Ldb/h;->d(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Ldb/e;)V

    iget v0, v6, Ldb/e;->a:I

    iget v5, p1, Ldb/d;->a:I

    const/4 v11, 0x1

    if-eq v5, v11, :cond_35

    const/4 v12, 0x2

    if-ne v5, v12, :cond_33

    goto :goto_36

    :cond_33
    const/4 p1, 0x0

    throw p1

    :cond_35
    const/4 v11, -0x1

    :goto_36
    mul-int v11, v11, v0

    iget v0, p1, Ldb/d;->j:I

    add-int/2addr v0, v11

    iput v0, p1, Ldb/d;->j:I

    iget v0, v6, Ldb/e;->a:I

    add-int/2addr v10, v0

    iget-boolean v5, v6, Ldb/e;->b:Z

    if-nez v5, :cond_45

    sub-int/2addr v9, v0

    :cond_45
    if-lez v0, :cond_4b

    invoke-virtual {v8, v3, p1}, Ldb/j;->b(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V

    goto :goto_70

    :cond_4b
    invoke-interface {p2, p1, v4}, Lgb/c;->b(Ldb/d;Landroidx/recyclerview/widget/RecyclerView$z;)Z

    move-result v0

    if-eqz v0, :cond_6f

    iget v0, p1, Ldb/d;->e:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v11, "View at position "

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " could not be laid out"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "DpadRecyclerView"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Ldb/d;->c()V

    goto :goto_70

    :cond_6f
    const/4 v9, 0x0

    :goto_70
    iput v7, v6, Ldb/e;->a:I

    iput-boolean v7, v6, Ldb/e;->b:Z

    goto :goto_14

    :cond_75
    invoke-virtual {v8, v3, p1}, Ldb/j;->b(Landroidx/recyclerview/widget/RecyclerView$v;Ldb/d;)V

    return v10
.end method

.method public abstract c(ILdb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)Landroid/view/View;
.end method

.method public abstract d(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Ldb/e;)V
.end method

.method public abstract e(Landroid/view/View;Landroid/view/View;Ldb/d;Lgb/b;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)V
.end method

.method public f(Landroid/view/View;Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)Z
    .registers 6

    const/4 p1, 0x0

    return p1
.end method

.method public g(I)V
    .registers 2

    return-void
.end method

.method public h()V
    .registers 1

    return-void
.end method

.method public i(Landroidx/recyclerview/widget/RecyclerView$z;)V
    .registers 12

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p1

    iget-object v0, p0, Ldb/h;->b:Ldb/b;

    iget-object v1, v0, Ldb/b;->b:Lab/c;

    iget v2, v1, Lab/c;->c:I

    invoke-virtual {v1}, Lab/c;->b()Z

    move-result v3

    invoke-virtual {v0}, Ldb/b;->m()Z

    move-result v4

    iget-object v5, v0, Ldb/b;->k:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v5, :cond_1a

    :cond_18
    const/4 v5, 0x0

    goto :goto_36

    :cond_1a
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-virtual {v1}, Lab/c;->b()Z

    move-result v8

    const/4 v9, -0x2

    if-eqz v8, :cond_2b

    iget v8, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v8, v9, :cond_2b

    :goto_29
    const/4 v5, 0x1

    goto :goto_36

    :cond_2b
    invoke-virtual {v1}, Lab/c;->a()Z

    move-result v8

    if-eqz v8, :cond_18

    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v5, v9, :cond_18

    goto :goto_29

    :goto_36
    iget-object v1, v1, Lab/c;->d:Lza/a;

    iget-object v8, p0, Ldb/h;->h:Ldb/d;

    iput p1, v8, Ldb/d;->p:I

    iput-boolean v4, v8, Ldb/d;->f:Z

    iput v2, v8, Ldb/d;->k:I

    iput-boolean v3, v8, Ldb/d;->l:Z

    iput-boolean v5, v8, Ldb/d;->m:Z

    iput-boolean v7, v8, Ldb/d;->g:Z

    if-eqz v4, :cond_49

    goto :goto_4a

    :cond_49
    const/4 v6, 0x2

    :goto_4a
    iput v6, v8, Ldb/d;->b:I

    if-nez v5, :cond_51

    iput-object v1, v8, Ldb/d;->o:Lza/a;

    goto :goto_55

    :cond_51
    sget-object p1, Lza/a;->a:Lza/a;

    iput-object p1, v8, Ldb/d;->o:Lza/a;

    :goto_55
    iput v6, v8, Ldb/d;->c:I

    iput-boolean v7, v8, Ldb/d;->q:Z

    iput-boolean v7, v8, Ldb/d;->r:Z

    iget-object p1, p0, Ldb/h;->c:Lbb/b;

    iput-boolean v3, p1, Lbb/b;->g:Z

    iput-boolean v4, p1, Lbb/b;->h:Z

    iget-object v1, p1, Lbb/b;->e:Lbb/c;

    iget-object p1, p1, Lbb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v3, :cond_6d

    iget v2, p1, Landroidx/recyclerview/widget/RecyclerView$o;->o:I

    goto :goto_6f

    :cond_6d
    iget v2, p1, Landroidx/recyclerview/widget/RecyclerView$o;->n:I

    :goto_6f
    iput v2, v1, Lbb/c;->d:I

    iput-boolean v4, v1, Lbb/c;->c:Z

    if-eqz v3, :cond_82

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->K()I

    move-result v2

    iput v2, v1, Lbb/c;->e:I

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->H()I

    move-result p1

    iput p1, v1, Lbb/c;->f:I

    goto :goto_9c

    :cond_82
    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$o;->b:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_8d

    sget-object v3, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingStart()I

    move-result v2

    goto :goto_8e

    :cond_8d
    const/4 v2, 0x0

    :goto_8e
    iput v2, v1, Lbb/c;->e:I

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$o;->b:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_9a

    sget-object v2, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Landroid/view/View;->getPaddingEnd()I

    move-result v7

    :cond_9a
    iput v7, v1, Lbb/c;->f:I

    :goto_9c
    iget-boolean p1, v0, Ldb/b;->j:Z

    iput-boolean p1, v8, Ldb/d;->r:Z

    return-void
.end method

.method public final j(ILandroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;Z)V
    .registers 16

    iget-object v0, p0, Ldb/h;->j:Lgb/a;

    if-eqz p4, :cond_6

    iput-object p2, v0, Lgb/a;->a:Landroidx/recyclerview/widget/RecyclerView$v;

    :cond_6
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget-object v2, p0, Ldb/h;->h:Ldb/d;

    iput-boolean p4, v2, Ldb/d;->g:Z

    const/4 v3, 0x2

    iget-object v4, p0, Ldb/h;->b:Ldb/b;

    const/4 v5, 0x0

    iget-object v6, p0, Ldb/h;->f:Ldb/a;

    if-gez p1, :cond_54

    invoke-virtual {v4}, Ldb/b;->d()Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_1d

    goto :goto_8c

    :cond_1d
    invoke-static {v7}, Ldb/b;->f(Landroid/view/View;)I

    move-result v8

    invoke-virtual {v2}, Ldb/d;->a()V

    const/4 v9, 0x1

    iput v9, v2, Ldb/d;->a:I

    iget v10, v2, Ldb/d;->b:I

    if-ne v10, v9, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v3, 0x1

    :goto_2d
    iput v3, v2, Ldb/d;->c:I

    iput v8, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iget-object v3, v4, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v3, v7}, Landroidx/recyclerview/widget/t;->e(Landroid/view/View;)I

    move-result v3

    iput v3, v2, Ldb/d;->j:I

    invoke-virtual {v6, v2}, Ldb/a;->a(Ldb/d;)V

    iget-object v3, v4, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/t;->k()I

    move-result v3

    iget v6, v2, Ldb/d;->j:I

    sub-int/2addr v3, v6

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v6, v2, Ldb/d;->h:I

    add-int/2addr v1, v6

    sub-int/2addr v1, v3

    invoke-virtual {v2, v1}, Ldb/d;->d(I)V

    goto :goto_8c

    :cond_54
    invoke-virtual {v4}, Ldb/b;->c()Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_5b

    goto :goto_8c

    :cond_5b
    invoke-static {v7}, Ldb/b;->f(Landroid/view/View;)I

    move-result v8

    invoke-virtual {v2}, Ldb/d;->a()V

    iput v3, v2, Ldb/d;->a:I

    iget v3, v2, Ldb/d;->b:I

    iput v3, v2, Ldb/d;->c:I

    iput v8, v2, Ldb/d;->e:I

    invoke-virtual {v2}, Ldb/d;->c()V

    iget-object v3, v4, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v3, v7}, Landroidx/recyclerview/widget/t;->b(Landroid/view/View;)I

    move-result v3

    iput v3, v2, Ldb/d;->j:I

    invoke-virtual {v6, v2}, Ldb/a;->a(Ldb/d;)V

    iget v3, v2, Ldb/d;->j:I

    iget-object v6, v4, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v6}, Landroidx/recyclerview/widget/t;->g()I

    move-result v6

    sub-int/2addr v3, v6

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v6, v2, Ldb/d;->i:I

    add-int/2addr v1, v6

    sub-int/2addr v1, v3

    invoke-virtual {v2, v1}, Ldb/d;->d(I)V

    :goto_8c
    neg-int p1, p1

    iget-object v1, v4, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/t;->o(I)V

    iget v1, v2, Ldb/d;->j:I

    add-int/2addr v1, p1

    iput v1, v2, Ldb/d;->j:I

    invoke-virtual {p0, p1}, Ldb/h;->g(I)V

    invoke-virtual {p0, v2, v0, p2, p3}, Ldb/h;->b(Ldb/d;Lgb/c;Landroidx/recyclerview/widget/RecyclerView$v;Landroidx/recyclerview/widget/RecyclerView$z;)I

    move-result p1

    if-eqz p4, :cond_a3

    const/4 p2, 0x0

    iput-object p2, v0, Lgb/a;->a:Landroidx/recyclerview/widget/RecyclerView$v;

    :cond_a3
    if-nez p1, :cond_aa

    iget-object p1, p0, Ldb/h;->c:Lbb/b;

    invoke-virtual {p1}, Lbb/b;->g()V

    :cond_aa
    iput-boolean v5, v2, Ldb/d;->g:Z

    invoke-virtual {p0}, Ldb/h;->k()V

    return-void
.end method

.method public final k()V
    .registers 8

    iget-object v0, p0, Ldb/h;->h:Ldb/d;

    iget-boolean v1, v0, Ldb/d;->q:Z

    iget-object v2, p0, Ldb/h;->b:Ldb/b;

    const/4 v3, 0x0

    if-eqz v1, :cond_48

    iget-object v1, p0, Ldb/h;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v4

    if-nez v4, :cond_12

    goto :goto_48

    :cond_12
    iget-object v4, v0, Ldb/d;->o:Lza/a;

    sget-object v5, Lza/a;->b:Lza/a;

    const/4 v6, 0x1

    if-ne v4, v5, :cond_20

    iput-boolean v6, v0, Ldb/d;->r:Z

    iput-boolean v6, v2, Ldb/b;->j:Z

    iput-boolean v6, v2, Ldb/b;->i:Z

    return-void

    :cond_20
    iget-boolean v4, v0, Ldb/d;->f:Z

    if-nez v4, :cond_26

    const/4 v4, 0x0

    goto :goto_2b

    :cond_26
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v4

    sub-int/2addr v4, v6

    :goto_2b
    iget-object v5, v2, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v5, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_36

    iput-boolean v3, v0, Ldb/d;->r:Z

    goto :goto_3f

    :cond_36
    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v1

    if-eq v1, v5, :cond_3d

    const/4 v3, 0x1

    :cond_3d
    iput-boolean v3, v0, Ldb/d;->r:Z

    :goto_3f
    iget-boolean v1, v0, Ldb/d;->r:Z

    iget-boolean v0, v0, Ldb/d;->q:Z

    iput-boolean v1, v2, Ldb/b;->j:Z

    iput-boolean v0, v2, Ldb/b;->i:Z

    return-void

    :cond_48
    :goto_48
    iput-boolean v3, v0, Ldb/d;->r:Z

    iput-boolean v3, v2, Ldb/b;->j:Z

    iput-boolean v3, v2, Ldb/b;->i:Z

    return-void
.end method
