###### Class hb.b (hb.b)
.class public final Lhb/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Ldb/b;

.field public final c:Lbb/b;

.field public final d:Lab/c;

.field public final e:Lab/e;

.field public final f:Lcb/i;

.field public g:Z

.field public h:Landroid/media/AudioManager;

.field public i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

.field public j:Lhb/d;

.field public k:Lhb/f;

.field public final l:Lhb/e;

.field public final m:Lhb/b$a;

.field public final n:Lhb/b$b;

.field public final o:Lhb/b$c;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;Lab/c;Lab/e;Lcb/i;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iput-object p2, p0, Lhb/b;->b:Ldb/b;

    iput-object p3, p0, Lhb/b;->c:Lbb/b;

    iput-object p4, p0, Lhb/b;->d:Lab/c;

    iput-object p5, p0, Lhb/b;->e:Lab/e;

    iput-object p6, p0, Lhb/b;->f:Lcb/i;

    new-instance p1, Lhb/e;

    invoke-direct {p1, p4, p3, p2}, Lhb/e;-><init>(Lab/c;Lbb/b;Ldb/b;)V

    iput-object p1, p0, Lhb/b;->l:Lhb/e;

    new-instance p1, Lhb/b$a;

    invoke-direct {p1, p0}, Lhb/b$a;-><init>(Lhb/b;)V

    iput-object p1, p0, Lhb/b;->m:Lhb/b$a;

    new-instance p1, Lhb/b$b;

    invoke-direct {p1, p0}, Lhb/b$b;-><init>(Lhb/b;)V

    iput-object p1, p0, Lhb/b;->n:Lhb/b$b;

    new-instance p1, Lhb/b$c;

    invoke-direct {p1, p0}, Lhb/b$c;-><init>(Lhb/b;)V

    iput-object p1, p0, Lhb/b;->o:Lhb/b$c;

    return-void
.end method

.method public static d(Lhb/b;Z)V
    .registers 8

    iget-object v0, p0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->P()Z

    move-result v0

    iget-object v1, p0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v2

    iget-object v3, p0, Lhb/b;->e:Lab/e;

    iget v4, v3, Lab/e;->d:I

    iget v3, v3, Lab/e;->e:I

    const/4 v5, 0x0

    if-nez v2, :cond_18

    :goto_15
    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_22

    :cond_18
    if-lt v4, v2, :cond_1e

    add-int/lit8 v4, v2, -0x1

    const/4 v3, 0x0

    goto :goto_22

    :cond_1e
    const/4 v2, -0x1

    if-ne v4, v2, :cond_22

    goto :goto_15

    :cond_22
    :goto_22
    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_29

    return-void

    :cond_29
    iget-object v2, p0, Lhb/b;->c:Lbb/b;

    invoke-virtual {v2, v3, v1}, Lbb/b;->e(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v1, v2, p1, v0}, Lhb/b;->e(Landroid/view/View;Landroid/view/View;ZZ)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)Z
    .registers 13

    iget-object v0, p0, Lhb/b;->b:Ldb/b;

    invoke-virtual {v0, p1}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    goto/16 :goto_bd

    :cond_b
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    const/4 v2, 0x0

    if-eq p1, v0, :cond_11

    goto :goto_12

    :cond_11
    move-object p1, v2

    :goto_12
    iget-object v3, p0, Lhb/b;->c:Lbb/b;

    invoke-virtual {v3, v0, p1}, Lbb/b;->a(Landroid/view/View;Landroid/view/View;)I

    move-result v3

    iget-object v4, p0, Lhb/b;->l:Lhb/e;

    iget-object v5, v4, Lhb/e;->d:Ljava/util/LinkedList;

    invoke-virtual {v4}, Lhb/e;->b()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_be

    if-nez v3, :cond_27

    goto/16 :goto_be

    :cond_27
    invoke-virtual {v4, v3}, Lhb/e;->a(I)V

    invoke-virtual {v5}, Ljava/util/LinkedList;->size()I

    move-result v6

    iget-object v4, v4, Lhb/e;->a:Lab/c;

    iget v4, v4, Lab/c;->q:I

    if-ge v6, v4, :cond_bd

    instance-of v4, v5, Ljava/util/RandomAccess;

    if-nez v4, :cond_6c

    instance-of v4, v5, Lqc/a;

    if-eqz v4, :cond_47

    instance-of v4, v5, Lqc/b;

    if-eqz v4, :cond_41

    goto :goto_47

    :cond_41
    const-string p1, "kotlin.collections.MutableIterable"

    invoke-static {v5, p1}, Lkotlin/jvm/internal/d0;->d(Ljava/lang/Object;Ljava/lang/String;)V

    throw v2

    :cond_47
    :goto_47
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4b
    :goto_4b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lhb/e$a;

    iget-object v6, v4, Lhb/e$a;->a:Landroid/view/View;

    if-ne v6, v0, :cond_65

    iget-object v4, v4, Lhb/e$a;->b:Landroid/view/View;

    invoke-static {v4, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_65

    const/4 v4, 0x1

    goto :goto_66

    :cond_65
    const/4 v4, 0x0

    :goto_66
    if-ne v4, v7, :cond_4b

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_4b

    :cond_6c
    invoke-virtual {v5}, Ljava/util/LinkedList;->size()I

    move-result v2

    sub-int/2addr v2, v7

    if-ltz v2, :cond_9b

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_75
    invoke-virtual {v5, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lhb/e$a;

    iget-object v10, v9, Lhb/e$a;->a:Landroid/view/View;

    if-ne v10, v0, :cond_8a

    iget-object v9, v9, Lhb/e$a;->b:Landroid/view/View;

    invoke-static {v9, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8a

    const/4 v9, 0x1

    goto :goto_8b

    :cond_8a
    const/4 v9, 0x0

    :goto_8b
    if-ne v9, v7, :cond_8e

    goto :goto_95

    :cond_8e
    if-eq v6, v4, :cond_93

    invoke-virtual {v5, v6, v8}, Ljava/util/LinkedList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_93
    add-int/lit8 v6, v6, 0x1

    :goto_95
    if-eq v4, v2, :cond_9a

    add-int/lit8 v4, v4, 0x1

    goto :goto_75

    :cond_9a
    move v1, v6

    :cond_9b
    invoke-virtual {v5}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-ge v1, v2, :cond_b0

    invoke-virtual {v5}, Ljava/util/LinkedList;->size()I

    move-result v2

    sub-int/2addr v2, v7

    if-gt v1, v2, :cond_b0

    :goto_a8
    invoke-virtual {v5, v2}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    if-eq v2, v1, :cond_b0

    add-int/lit8 v2, v2, -0x1

    goto :goto_a8

    :cond_b0
    new-instance v1, Lhb/e$a;

    invoke-static {v3}, Ljava/lang/Integer;->signum(I)I

    move-result v2

    invoke-direct {v1, v0, p1, v2}, Lhb/e$a;-><init>(Landroid/view/View;Landroid/view/View;I)V

    invoke-virtual {v5, v1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    return v7

    :cond_bd
    :goto_bd
    return v1

    :cond_be
    :goto_be
    return v7
.end method

.method public final b(ZZ)Z
    .registers 14

    iget-object v3, p0, Lhb/b;->b:Ldb/b;

    invoke-virtual {v3}, Ldb/b;->m()Z

    move-result v0

    const/4 v8, 0x0

    if-nez v0, :cond_23

    if-eqz p1, :cond_16

    invoke-virtual {v3}, Ldb/b;->j()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-boolean v0, v3, Ldb/b;->i:Z

    if-nez v0, :cond_3d

    goto :goto_41

    :cond_16
    if-nez p1, :cond_3d

    invoke-virtual {v3}, Ldb/b;->i()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-boolean v0, v3, Ldb/b;->j:Z

    if-nez v0, :cond_3d

    goto :goto_41

    :cond_23
    if-eqz p1, :cond_30

    invoke-virtual {v3}, Ldb/b;->i()Z

    move-result v0

    if-eqz v0, :cond_30

    iget-boolean v0, v3, Ldb/b;->i:Z

    if-nez v0, :cond_3d

    goto :goto_41

    :cond_30
    if-nez p1, :cond_3d

    invoke-virtual {v3}, Ldb/b;->j()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-boolean v0, v3, Ldb/b;->j:Z

    if-nez v0, :cond_3d

    goto :goto_41

    :cond_3d
    iget-object v1, p0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-nez v1, :cond_42

    :goto_41
    return v8

    :cond_42
    iget-object v0, p0, Lhb/b;->k:Lhb/f;

    if-nez v0, :cond_65

    new-instance v0, Lhb/f;

    iget-object v2, p0, Lhb/b;->d:Lab/c;

    iget v2, v2, Lab/c;->p:I

    iget-object v4, p0, Lhb/b;->f:Lcb/i;

    iget-object v7, p0, Lhb/b;->n:Lhb/b$b;

    iget-object v5, p0, Lhb/b;->e:Lab/e;

    iget-object v6, p0, Lhb/b;->c:Lbb/b;

    invoke-direct/range {v0 .. v7}, Lhb/f;-><init>(Landroidx/recyclerview/widget/RecyclerView;ILdb/b;Lcb/i;Lab/e;Lbb/b;Lhb/f$a;)V

    invoke-virtual {v6}, Lbb/b;->g()V

    iput v8, v5, Lab/e;->f:I

    invoke-virtual {v0, p1}, Lhb/f;->n(Z)V

    iget-object v2, p0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v2, v0}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->N0(Landroidx/recyclerview/widget/RecyclerView$y;)V

    goto :goto_68

    :cond_65
    invoke-virtual {v0, p1}, Lhb/f;->n(Z)V

    :goto_68
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-eqz p2, :cond_e3

    iget-object p2, p0, Lhb/b;->k:Lhb/f;

    if-eqz p2, :cond_e3

    iget-object v3, p2, Lhb/f;->v:Lhb/f$a;

    iget-object v4, p2, Lhb/f;->t:Lab/e;

    iget-object v5, p2, Lhb/a;->q:Ldb/b;

    iget-object v6, v5, Ldb/b;->b:Lab/c;

    iget v6, v6, Lab/c;->b:I

    if-le v6, v2, :cond_85

    iget v4, v4, Lab/e;->d:I

    iget-object v5, p2, Lhb/f;->s:Lcb/i;

    invoke-virtual {p2, v4, v5, v8}, Lhb/f;->o(ILcb/i;Z)Landroid/view/View;

    move-result-object p2

    goto :goto_d7

    :cond_85
    iget v4, v4, Lab/e;->d:I

    iget-object p2, p2, Lhb/f;->w:Lhb/c;

    invoke-virtual {p2}, Lhb/c;->b()Z

    move-result v6

    if-nez v6, :cond_91

    :cond_8f
    :goto_8f
    move-object p2, v0

    goto :goto_d7

    :cond_91
    invoke-virtual {v5}, Ldb/b;->m()Z

    move-result v6

    if-nez v6, :cond_9f

    iget v7, p2, Lhb/c;->c:I

    if-lez v7, :cond_9d

    :goto_9b
    const/4 v7, 0x1

    goto :goto_a4

    :cond_9d
    const/4 v7, 0x0

    goto :goto_a4

    :cond_9f
    iget v7, p2, Lhb/c;->c:I

    if-gez v7, :cond_9d

    goto :goto_9b

    :goto_a4
    if-eq v7, v6, :cond_ab

    invoke-virtual {v5}, Ldb/b;->c()Landroid/view/View;

    move-result-object v6

    goto :goto_af

    :cond_ab
    invoke-virtual {v5}, Ldb/b;->d()Landroid/view/View;

    move-result-object v6

    :goto_af
    if-nez v6, :cond_b2

    goto :goto_8f

    :cond_b2
    invoke-static {v6}, Ldb/b;->f(Landroid/view/View;)I

    move-result v6

    if-eqz v7, :cond_ba

    const/4 v7, 0x1

    goto :goto_bb

    :cond_ba
    const/4 v7, -0x1

    :cond_bb
    :goto_bb
    if-eq v4, v6, :cond_8f

    invoke-virtual {p2}, Lhb/c;->b()Z

    move-result v9

    if-eqz v9, :cond_8f

    iget-object v9, v5, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v9, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v9

    add-int/2addr v4, v7

    if-eqz v9, :cond_bb

    invoke-static {v9}, Ldb/b;->l(Landroid/view/View;)Z

    move-result v10

    if-nez v10, :cond_d3

    goto :goto_bb

    :cond_d3
    invoke-virtual {p2}, Lhb/c;->a()Z

    move-object p2, v9

    :goto_d7
    if-eqz p2, :cond_e3

    invoke-static {p2}, Ldb/b;->b(Landroid/view/View;)I

    move-result v4

    invoke-interface {v3, v4}, Lhb/f$a;->c(I)V

    invoke-interface {v3, p2}, Lhb/f$a;->d(Landroid/view/View;)V

    :cond_e3
    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result p2

    if-ne p2, v2, :cond_ef

    if-eqz p1, :cond_ed

    const/4 p1, 0x2

    goto :goto_fc

    :cond_ed
    const/4 p1, 0x1

    goto :goto_fc

    :cond_ef
    invoke-virtual {v1}, Landroid/view/View;->getLayoutDirection()I

    move-result p2

    if-ne p2, v2, :cond_f6

    const/4 v8, 0x1

    :cond_f6
    xor-int/2addr p1, v8

    if-eqz p1, :cond_fb

    const/4 p1, 0x4

    goto :goto_fc

    :cond_fb
    const/4 p1, 0x3

    :goto_fc
    iget-object p2, p0, Lhb/b;->h:Landroid/media/AudioManager;

    if-eqz p2, :cond_101

    goto :goto_111

    :cond_101
    :try_start_101
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-class v1, Landroid/media/AudioManager;

    invoke-static {p2, v1}, Lj0/a;->e(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/AudioManager;
    :try_end_10d
    .catchall {:try_start_101 .. :try_end_10d} :catchall_10e

    move-object v0, p2

    :catchall_10e
    iput-object v0, p0, Lhb/b;->h:Landroid/media/AudioManager;

    move-object p2, v0

    :goto_111
    if-eqz p2, :cond_116

    invoke-virtual {p2, p1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    :cond_116
    return v2
.end method

.method public final c(IIZ)V
    .registers 16

    iget-object v0, p0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->T()Z

    move-result v2

    if-nez v2, :cond_22

    if-eqz v1, :cond_22

    iget-object v2, p0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Landroid/view/View;->isLayoutRequested()Z

    move-result v2

    if-nez v2, :cond_22

    invoke-static {v1}, Ldb/b;->b(Landroid/view/View;)I

    move-result v2

    if-ne v2, p1, :cond_22

    invoke-virtual {p0, p1, p2, v1, p3}, Lhb/b;->f(IILandroid/view/View;Z)V

    return-void

    :cond_22
    iget-object v2, p0, Lhb/b;->d:Lab/c;

    iget-boolean v2, v2, Lab/c;->s:Z

    const/high16 v3, -0x80000000

    iget-object v4, p0, Lhb/b;->e:Lab/e;

    if-nez v2, :cond_32

    invoke-virtual {v4, p1, p2}, Lab/e;->f(II)Z

    iput v3, v4, Lab/e;->f:I

    return-void

    :cond_32
    const/4 v2, 0x1

    iget-object v9, p0, Lhb/b;->b:Ldb/b;

    if-eqz p3, :cond_67

    iget-object v5, p0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v5, :cond_67

    invoke-virtual {v5}, Landroid/view/View;->isLayoutRequested()Z

    move-result v5

    if-nez v5, :cond_67

    invoke-virtual {v4, p1, p2}, Lab/e;->f(II)Z

    iput v3, v4, Lab/e;->f:I

    iget-boolean p3, v9, Ldb/b;->h:Z

    if-nez p3, :cond_52

    const-string p1, "DpadRecyclerView"

    const-string p2, "smooth scrolling is not supported when there are no views in the layout"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_52
    iget-object v6, p0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v6, :cond_af

    new-instance v5, Lhb/d;

    iget-object v10, p0, Lhb/b;->c:Lbb/b;

    iget-object v11, p0, Lhb/b;->o:Lhb/b$c;

    move v7, p1

    move v8, p2

    invoke-direct/range {v5 .. v11}, Lhb/d;-><init>(Landroidx/recyclerview/widget/RecyclerView;IILdb/b;Lbb/b;Lhb/d$a;)V

    invoke-virtual {v0, v5}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->N0(Landroidx/recyclerview/widget/RecyclerView$y;)V

    iput-boolean v2, v9, Ldb/b;->f:Z

    return-void

    :cond_67
    move v7, p1

    move v8, p2

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->T()Z

    move-result p1

    if-eqz p1, :cond_8c

    const/4 p1, 0x0

    iput-boolean p1, v9, Ldb/b;->f:Z

    iget-object p1, p0, Lhb/b;->k:Lhb/f;

    if-eqz p1, :cond_79

    invoke-virtual {p1}, Lhb/a;->m()V

    :cond_79
    const/4 p1, 0x0

    iput-object p1, p0, Lhb/b;->k:Lhb/f;

    iget-object p2, p0, Lhb/b;->j:Lhb/d;

    if-eqz p2, :cond_83

    invoke-virtual {p2}, Lhb/a;->m()V

    :cond_83
    iput-object p1, p0, Lhb/b;->j:Lhb/d;

    iget-object p1, p0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz p1, :cond_8c

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->v0()V

    :cond_8c
    if-eqz v1, :cond_a2

    iget-object p1, p0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz p1, :cond_a2

    invoke-virtual {p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result p1

    if-nez p1, :cond_a2

    invoke-static {v1}, Ldb/b;->b(Landroid/view/View;)I

    move-result p1

    if-ne p1, v7, :cond_a2

    invoke-virtual {p0, v7, v8, v1, p3}, Lhb/b;->f(IILandroid/view/View;Z)V

    return-void

    :cond_a2
    invoke-virtual {v4, v7, v8}, Lab/e;->f(II)Z

    move-result p1

    if-eqz p1, :cond_af

    iput v3, v4, Lab/e;->f:I

    iput-boolean v2, v4, Lab/e;->h:Z

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_af
    return-void
.end method

.method public final e(Landroid/view/View;Landroid/view/View;ZZ)V
    .registers 12

    const/4 v0, -0x1

    if-nez p1, :cond_5

    const/4 v1, -0x1

    goto :goto_9

    :cond_5
    invoke-static {p1}, Ldb/b;->b(Landroid/view/View;)I

    move-result v1

    :goto_9
    if-ne v1, v0, :cond_d

    goto/16 :goto_81

    :cond_d
    iget-object v0, p0, Lhb/b;->c:Lbb/b;

    invoke-virtual {v0, p1, p2}, Lbb/b;->d(Landroid/view/View;Landroid/view/View;)I

    move-result v2

    iget-object v3, p0, Lhb/b;->e:Lab/e;

    invoke-virtual {v3, v1, v2}, Lab/e;->f(II)Z

    move-result v1

    iget-object v2, p0, Lhb/b;->d:Lab/c;

    const/4 v4, 0x0

    iget-object v5, p0, Lhb/b;->b:Ldb/b;

    if-eqz v1, :cond_37

    iput v4, v3, Lab/e;->f:I

    iget-boolean v1, v5, Ldb/b;->g:Z

    const/4 v6, 0x1

    if-nez v1, :cond_28

    goto :goto_2b

    :cond_28
    iput-boolean v6, v3, Lab/e;->h:Z

    const/4 v6, 0x0

    :goto_2b
    iget-boolean v1, v2, Lab/c;->r:Z

    if-eqz v1, :cond_38

    iget-object v1, p0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_38

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    goto :goto_38

    :cond_37
    const/4 v6, 0x0

    :cond_38
    :goto_38
    if-nez p1, :cond_3b

    goto :goto_81

    :cond_3b
    if-eqz p2, :cond_43

    if-eqz p4, :cond_43

    invoke-virtual {v3, p2}, Lab/e;->d(Landroid/view/View;)V

    goto :goto_48

    :cond_43
    if-eqz p4, :cond_48

    invoke-virtual {v3, p1}, Lab/e;->d(Landroid/view/View;)V

    :cond_48
    :goto_48
    iget-boolean p4, v2, Lab/c;->k:Z

    if-eqz p4, :cond_77

    invoke-virtual {v0, p1, p2}, Lbb/b;->a(Landroid/view/View;Landroid/view/View;)I

    move-result p1

    if-nez p1, :cond_53

    goto :goto_76

    :cond_53
    iget-boolean p2, v5, Ldb/b;->g:Z

    if-eqz p2, :cond_58

    goto :goto_76

    :cond_58
    iget-object p2, v5, Ldb/b;->b:Lab/c;

    invoke-virtual {p2}, Lab/c;->a()Z

    move-result p2

    if-eqz p2, :cond_63

    move p2, p1

    const/4 p4, 0x0

    goto :goto_65

    :cond_63
    move p4, p1

    const/4 p2, 0x0

    :goto_65
    if-eqz p3, :cond_6f

    iget-object p3, p0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz p3, :cond_76

    invoke-virtual {p3, p2, p4, v4}, Landroidx/recyclerview/widget/RecyclerView;->o0(IIZ)V

    goto :goto_76

    :cond_6f
    iget-object p3, p0, Lhb/b;->i:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz p3, :cond_76

    invoke-virtual {p3, p2, p4}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    :cond_76
    :goto_76
    move v4, p1

    :cond_77
    if-eqz v6, :cond_81

    invoke-virtual {v3}, Lab/e;->a()V

    if-nez v4, :cond_81

    invoke-virtual {v3}, Lab/e;->b()V

    :cond_81
    :goto_81
    return-void
.end method

.method public final f(IILandroid/view/View;Z)V
    .registers 8

    const/4 v0, 0x1

    iput-boolean v0, p0, Lhb/b;->g:Z

    iget-object v0, p0, Lhb/b;->c:Lbb/b;

    invoke-virtual {v0, p2, p3}, Lbb/b;->e(ILandroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1c

    if-eqz p2, :cond_1c

    const-string p2, " doesn\'t exist for position "

    const-string v1, ",scroll instead started for subposition 0"

    const-string v2, "Subposition "

    invoke-static {v2, p1, p2, p1, v1}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "DpadRecyclerView"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1c
    iget-object p1, p0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->P()Z

    move-result p1

    invoke-virtual {p0, p3, v0, p4, p1}, Lhb/b;->e(Landroid/view/View;Landroid/view/View;ZZ)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lhb/b;->g:Z

    return-void
.end method

###### Class hb.b.a (hb.b$a)
.class public final Lhb/b$a;
.super Landroidx/recyclerview/widget/RecyclerView$t;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:I

.field public final synthetic c:Lhb/b;


# direct methods
.method public constructor <init>(Lhb/b;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lhb/b$a;->c:Lhb/b;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$t;-><init>()V

    const/4 p1, -0x1

    iput p1, p0, Lhb/b$a;->b:I

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 8

    iget-object v0, p0, Lhb/b$a;->c:Lhb/b;

    iget-object v1, v0, Lhb/b;->e:Lab/e;

    iget-object v2, v0, Lhb/b;->b:Ldb/b;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p1, :cond_c

    const/4 v5, 0x1

    goto :goto_d

    :cond_c
    const/4 v5, 0x0

    :goto_d
    iput-boolean v5, v2, Ldb/b;->e:Z

    iget-boolean v2, p0, Lhb/b$a;->a:Z

    if-eqz p1, :cond_14

    const/4 v3, 0x1

    :cond_14
    iput-boolean v3, p0, Lhb/b$a;->a:Z

    if-ne v2, v3, :cond_19

    goto :goto_3c

    :cond_19
    if-eqz v3, :cond_20

    iget p1, v1, Lab/e;->d:I

    iput p1, p0, Lhb/b$a;->b:I

    goto :goto_2a

    :cond_20
    iget p1, p0, Lhb/b$a;->b:I

    const/4 v2, -0x1

    if-eq p1, v2, :cond_2a

    invoke-virtual {v1}, Lab/e;->b()V

    iput v2, p0, Lhb/b$a;->b:I

    :cond_2a
    :goto_2a
    iget-boolean p1, p0, Lhb/b$a;->a:Z

    if-nez p1, :cond_3c

    iget-object p1, v0, Lhb/b;->l:Lhb/e;

    invoke-virtual {p1}, Lhb/e;->b()Z

    move-result v0

    if-nez v0, :cond_37

    goto :goto_3c

    :cond_37
    iget-object p1, p1, Lhb/e;->d:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    :cond_3c
    :goto_3c
    return-void
.end method

###### Class hb.b.C0241b (hb.b$b)
.class public final Lhb/b$b;
.super Ljava/lang/Object;

# interfaces
.implements Lhb/f$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lhb/b;


# direct methods
.method public constructor <init>(Lhb/b;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhb/b$b;->a:Lhb/b;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 5

    iget-object v0, p0, Lhb/b$b;->a:Lhb/b;

    const/4 v1, 0x0

    if-ltz p1, :cond_a

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Lhb/b;->c(IIZ)V

    return-void

    :cond_a
    invoke-static {v0, v1}, Lhb/b;->d(Lhb/b;Z)V

    return-void
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Lhb/b$b;->a:Lhb/b;

    const/4 v1, 0x0

    iput-object v1, v0, Lhb/b;->k:Lhb/f;

    return-void
.end method

.method public final c(I)V
    .registers 4

    iget-object v0, p0, Lhb/b$b;->a:Lhb/b;

    iget-object v0, v0, Lhb/b;->e:Lab/e;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lab/e;->f(II)Z

    return-void
.end method

.method public final d(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lhb/b$b;->a:Lhb/b;

    iget-object v1, v0, Lhb/b;->e:Lab/e;

    iget-object v2, v0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->P()Z

    move-result v2

    if-eqz v2, :cond_15

    const/4 v2, 0x1

    iput-boolean v2, v0, Lhb/b;->g:Z

    invoke-virtual {v1, p1}, Lab/e;->d(Landroid/view/View;)V

    const/4 v2, 0x0

    iput-boolean v2, v0, Lhb/b;->g:Z

    :cond_15
    invoke-virtual {v0, p1}, Lhb/b;->a(Landroid/view/View;)Z

    invoke-virtual {v1}, Lab/e;->a()V

    return-void
.end method

.method public final e(Landroid/view/View;)V
    .registers 6

    iget-object v0, p0, Lhb/b$b;->a:Lhb/b;

    iget-object v1, v0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$o;->P()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, p1, v2, v3, v1}, Lhb/b;->e(Landroid/view/View;Landroid/view/View;ZZ)V

    return-void
.end method

###### Class hb.b.c (hb.b$c)
.class public final Lhb/b$c;
.super Ljava/lang/Object;

# interfaces
.implements Lhb/d$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Lhb/b;


# direct methods
.method public constructor <init>(Lhb/b;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhb/b$c;->a:Lhb/b;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 5

    iget-object v0, p0, Lhb/b$c;->a:Lhb/b;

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

.method public final b()V
    .registers 4

    iget-object v0, p0, Lhb/b$c;->a:Lhb/b;

    iget-object v1, v0, Lhb/b;->b:Ldb/b;

    const/4 v2, 0x0

    iput-boolean v2, v1, Ldb/b;->f:Z

    const/4 v1, 0x0

    iput-object v1, v0, Lhb/b;->j:Lhb/d;

    return-void
.end method

.method public final c(ILandroid/view/View;)V
    .registers 6

    iget-object v0, p0, Lhb/b$c;->a:Lhb/b;

    iget-object v1, v0, Lhb/b;->e:Lab/e;

    iget-object v2, v0, Lhb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$o;->P()Z

    move-result v2

    if-eqz v2, :cond_21

    const/4 v2, 0x1

    iput-boolean v2, v0, Lhb/b;->g:Z

    iget-object v2, v0, Lhb/b;->c:Lbb/b;

    invoke-virtual {v2, p1, p2}, Lbb/b;->e(ILandroid/view/View;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {v1, p1}, Lab/e;->d(Landroid/view/View;)V

    goto :goto_1e

    :cond_1b
    invoke-virtual {v1, p2}, Lab/e;->d(Landroid/view/View;)V

    :goto_1e
    const/4 p1, 0x0

    iput-boolean p1, v0, Lhb/b;->g:Z

    :cond_21
    invoke-virtual {v1}, Lab/e;->a()V

    return-void
.end method
