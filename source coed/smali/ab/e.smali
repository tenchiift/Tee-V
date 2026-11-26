###### Class ab.e (ab.e)
.class public final Lab/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Ldb/b;

.field public c:Z

.field public d:I

.field public e:I

.field public f:I

.field public g:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

.field public h:Z

.field public final i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lza/p;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lza/o;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Lab/d;

.field public l:Landroidx/recyclerview/widget/RecyclerView$d0;

.field public m:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lab/e;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iput-object p2, p0, Lab/e;->b:Ldb/b;

    const/4 p1, -0x1

    iput p1, p0, Lab/e;->d:I

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lab/e;->i:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lab/e;->j:Ljava/util/ArrayList;

    new-instance p1, Lab/d;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lab/d;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Lab/e;->k:Lab/d;

    return-void
.end method

.method public static c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :goto_4
    if-eqz p0, :cond_12

    instance-of v0, p0, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_d

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    return-object p0

    :cond_d
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_4

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final a()V
    .registers 10

    iget-object v0, p0, Lab/e;->b:Ldb/b;

    iget-object v1, v0, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v2, p0, Lab/e;->g:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-nez v2, :cond_a

    goto/16 :goto_a1

    :cond_a
    iget v3, p0, Lab/e;->d:I

    const/4 v4, 0x0

    const/4 v5, -0x1

    if-ne v3, v5, :cond_12

    move-object v3, v4

    goto :goto_16

    :cond_12
    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v3

    :goto_16
    if-eqz v3, :cond_1d

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->N(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v3

    goto :goto_1e

    :cond_1d
    move-object v3, v4

    :goto_1e
    iget-object v6, p0, Lab/e;->l:Landroidx/recyclerview/widget/RecyclerView$d0;

    iget-object v7, p0, Lab/e;->i:Ljava/util/ArrayList;

    if-eq v3, v6, :cond_4d

    if-eqz v6, :cond_43

    instance-of v8, v6, Lza/i;

    if-eqz v8, :cond_2f

    check-cast v6, Lza/i;

    invoke-interface {v6}, Lza/i;->c()V

    :cond_2f
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    :goto_35
    if-ge v5, v6, :cond_43

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lza/p;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v6, v6, -0x1

    goto :goto_35

    :cond_43
    instance-of v6, v3, Lza/i;

    if-eqz v6, :cond_4d

    move-object v6, v3

    check-cast v6, Lza/i;

    invoke-interface {v6}, Lza/i;->a()V

    :cond_4d
    iput-object v3, p0, Lab/e;->l:Landroidx/recyclerview/widget/RecyclerView$d0;

    if-eqz v3, :cond_67

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    :goto_57
    if-ge v5, v4, :cond_7b

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lza/p;

    iget v8, p0, Lab/e;->d:I

    invoke-interface {v6, v3, v8}, Lza/p;->a(Landroidx/recyclerview/widget/RecyclerView$d0;I)V

    add-int/lit8 v4, v4, -0x1

    goto :goto_57

    :cond_67
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_6d
    if-ge v5, v3, :cond_7b

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lza/p;

    invoke-interface {v6, v4, v5}, Lza/p;->a(Landroidx/recyclerview/widget/RecyclerView$d0;I)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_6d

    :cond_7b
    iget-boolean v0, v0, Ldb/b;->g:Z

    if-nez v0, :cond_a1

    invoke-virtual {v2}, Landroid/view/View;->isLayoutRequested()Z

    move-result v0

    if-nez v0, :cond_a1

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->w()I

    move-result v0

    const/4 v3, 0x0

    :goto_8a
    if-ge v3, v0, :cond_a1

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView$o;->v(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_9e

    invoke-virtual {v4}, Landroid/view/View;->isLayoutRequested()Z

    move-result v4

    if-eqz v4, :cond_9e

    iget-object v0, p0, Lab/e;->k:Lab/d;

    invoke-virtual {v2, v0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    :cond_9e
    add-int/lit8 v3, v3, 0x1

    goto :goto_8a

    :cond_a1
    :goto_a1
    return-void
.end method

.method public final b()V
    .registers 6

    iget-object v0, p0, Lab/e;->g:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-nez v0, :cond_5

    goto :goto_51

    :cond_5
    iget v1, p0, Lab/e;->d:I

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v1, v3, :cond_d

    move-object v1, v2

    goto :goto_15

    :cond_d
    iget-object v4, p0, Lab/e;->b:Ldb/b;

    iget-object v4, v4, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v1

    :goto_15
    if-eqz v1, :cond_1b

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->N(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v2

    :cond_1b
    instance-of v0, v2, Lza/i;

    if-eqz v0, :cond_25

    move-object v0, v2

    check-cast v0, Lza/i;

    invoke-interface {v0}, Lza/i;->d()V

    :cond_25
    iget-object v0, p0, Lab/e;->i:Ljava/util/ArrayList;

    if-eqz v2, :cond_3d

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_2f
    if-ge v3, v1, :cond_51

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lza/p;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v1, v1, -0x1

    goto :goto_2f

    :cond_3d
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_43
    if-ge v3, v1, :cond_51

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lza/p;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v1, v1, -0x1

    goto :goto_43

    :cond_51
    :goto_51
    return-void
.end method

.method public final d(Landroid/view/View;)V
    .registers 6

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iget-boolean v0, p0, Lab/e;->c:Z

    if-eqz v0, :cond_8

    goto :goto_66

    :cond_8
    iget-object v0, p0, Lab/e;->g:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-nez v0, :cond_d

    goto :goto_66

    :cond_d
    invoke-static {p1}, Lab/e;->c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    if-eq v1, v0, :cond_14

    goto :goto_66

    :cond_14
    invoke-virtual {p1}, Landroid/view/View;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-virtual {p1}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-nez v1, :cond_2d

    invoke-virtual {p1}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2d

    invoke-static {v1}, Lab/e;->c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    if-eq v1, v0, :cond_2d

    goto :goto_66

    :cond_2d
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->E(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_35

    const/4 v1, 0x0

    goto :goto_39

    :cond_35
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->N(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v1

    :goto_39
    if-nez v1, :cond_3c

    goto :goto_66

    :cond_3c
    iget-object v1, p0, Lab/e;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_44
    const/4 v3, -0x1

    if-ge v3, v2, :cond_53

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lza/o;

    invoke-interface {v3}, Lza/o;->a()V

    add-int/lit8 v2, v2, -0x1

    goto :goto_44

    :cond_53
    invoke-static {v0}, Lab/e;->c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    instance-of v1, v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_66

    check-cast v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_66

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    invoke-virtual {v0, p1}, Lab/e;->e(Landroid/view/View;)V

    :cond_66
    :goto_66
    return-void
.end method

.method public final e(Landroid/view/View;)V
    .registers 5

    const/4 v0, 0x0

    iput-object v0, p0, Lab/e;->m:Landroid/view/View;

    iget-object v0, p0, Lab/e;->g:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v0, :cond_39

    iget v1, p0, Lab/e;->d:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->J(IZ)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    if-nez v0, :cond_11

    goto :goto_39

    :cond_11
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    :goto_15
    if-eqz v1, :cond_37

    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    if-ne v1, v2, :cond_32

    iget-object p1, p0, Lab/e;->j:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_23
    const/4 v1, -0x1

    if-ge v1, v0, :cond_39

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lza/o;

    invoke-interface {v1}, Lza/o;->a()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_23

    :cond_32
    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    goto :goto_15

    :cond_37
    iput-object p1, p0, Lab/e;->m:Landroid/view/View;

    :cond_39
    :goto_39
    return-void
.end method

.method public final f(II)Z
    .registers 8

    iget v0, p0, Lab/e;->d:I

    iget v1, p0, Lab/e;->e:I

    iget-object v2, p0, Lab/e;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_10

    const/4 p1, -0x1

    goto :goto_19

    :cond_10
    sub-int/2addr v2, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_19
    iput p1, p0, Lab/e;->d:I

    iput p2, p0, Lab/e;->e:I

    if-ne p1, v0, :cond_23

    if-eq p2, v1, :cond_22

    goto :goto_23

    :cond_22
    return v4

    :cond_23
    :goto_23
    return v3
.end method
