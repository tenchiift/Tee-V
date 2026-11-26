###### Class androidx.recyclerview.widget.w (androidx.recyclerview.widget.w)
.class public final Landroidx/recyclerview/widget/w;
.super Ljava/lang/Object;


# instance fields
.field public final synthetic a:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/a$a;)V
    .registers 5

    iget v0, p1, Landroidx/recyclerview/widget/a$a;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    if-eq v0, v1, :cond_30

    const/4 v1, 0x2

    if-eq v0, v1, :cond_26

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1c

    const/16 v1, 0x8

    if-eq v0, v1, :cond_12

    return-void

    :cond_12
    iget-object v0, v2, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    iget v1, p1, Landroidx/recyclerview/widget/a$a;->b:I

    iget p1, p1, Landroidx/recyclerview/widget/a$a;->d:I

    invoke-virtual {v0, v1, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->k0(II)V

    return-void

    :cond_1c
    iget-object v0, v2, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    iget v1, p1, Landroidx/recyclerview/widget/a$a;->b:I

    iget p1, p1, Landroidx/recyclerview/widget/a$a;->d:I

    invoke-virtual {v0, v1, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->m0(II)V

    return-void

    :cond_26
    iget-object v0, v2, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    iget v1, p1, Landroidx/recyclerview/widget/a$a;->b:I

    iget p1, p1, Landroidx/recyclerview/widget/a$a;->d:I

    invoke-virtual {v0, v1, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->l0(II)V

    return-void

    :cond_30
    iget-object v0, v2, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    iget v1, p1, Landroidx/recyclerview/widget/a$a;->b:I

    iget p1, p1, Landroidx/recyclerview/widget/a$a;->d:I

    invoke-virtual {v0, v1, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->i0(II)V

    return-void
.end method

.method public final b(IILjava/lang/Object;)V
    .registers 12

    iget-object v0, p0, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/d;->h()I

    move-result v1

    add-int/2addr p2, p1

    const/4 v2, 0x0

    :goto_a
    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ge v2, v1, :cond_38

    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v5, v2}, Landroidx/recyclerview/widget/d;->g(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5}, Landroidx/recyclerview/widget/RecyclerView;->O(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v6

    if-eqz v6, :cond_35

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$d0;->shouldIgnore()Z

    move-result v7

    if-eqz v7, :cond_21

    goto :goto_35

    :cond_21
    iget v7, v6, Landroidx/recyclerview/widget/RecyclerView$d0;->mPosition:I

    if-lt v7, p1, :cond_35

    if-ge v7, p2, :cond_35

    invoke-virtual {v6, v3}, Landroidx/recyclerview/widget/RecyclerView$d0;->addFlags(I)V

    invoke-virtual {v6, p3}, Landroidx/recyclerview/widget/RecyclerView$d0;->addChangePayload(Ljava/lang/Object;)V

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$p;

    iput-boolean v4, v3, Landroidx/recyclerview/widget/RecyclerView$p;->c:Z

    :cond_35
    :goto_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_38
    iget-object p3, v0, Landroidx/recyclerview/widget/RecyclerView;->c:Landroidx/recyclerview/widget/RecyclerView$v;

    iget-object v1, p3, Landroidx/recyclerview/widget/RecyclerView$v;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v4

    :goto_41
    if-ltz v2, :cond_5b

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView$d0;

    if-nez v5, :cond_4c

    goto :goto_58

    :cond_4c
    iget v6, v5, Landroidx/recyclerview/widget/RecyclerView$d0;->mPosition:I

    if-lt v6, p1, :cond_58

    if-ge v6, p2, :cond_58

    invoke-virtual {v5, v3}, Landroidx/recyclerview/widget/RecyclerView$d0;->addFlags(I)V

    invoke-virtual {p3, v2}, Landroidx/recyclerview/widget/RecyclerView$v;->h(I)V

    :cond_58
    :goto_58
    add-int/lit8 v2, v2, -0x1

    goto :goto_41

    :cond_5b
    iput-boolean v4, v0, Landroidx/recyclerview/widget/RecyclerView;->m0:Z

    return-void
.end method

.method public final c(II)V
    .registers 11

    iget-object v0, p0, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/d;->h()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a
    const/4 v4, 0x1

    if-ge v3, v1, :cond_34

    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v5, v3}, Landroidx/recyclerview/widget/d;->g(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5}, Landroidx/recyclerview/widget/RecyclerView;->O(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v5

    if-eqz v5, :cond_31

    invoke-virtual {v5}, Landroidx/recyclerview/widget/RecyclerView$d0;->shouldIgnore()Z

    move-result v6

    if-nez v6, :cond_31

    iget v6, v5, Landroidx/recyclerview/widget/RecyclerView$d0;->mPosition:I

    if-lt v6, p1, :cond_31

    sget-boolean v6, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    if-eqz v6, :cond_2a

    invoke-virtual {v5}, Landroidx/recyclerview/widget/RecyclerView$d0;->toString()Ljava/lang/String;

    :cond_2a
    invoke-virtual {v5, p2, v2}, Landroidx/recyclerview/widget/RecyclerView$d0;->offsetPosition(IZ)V

    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView;->i0:Landroidx/recyclerview/widget/RecyclerView$z;

    iput-boolean v4, v5, Landroidx/recyclerview/widget/RecyclerView$z;->f:Z

    :cond_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_34
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->c:Landroidx/recyclerview/widget/RecyclerView$v;

    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$v;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_3d
    if-ge v5, v3, :cond_58

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/recyclerview/widget/RecyclerView$d0;

    if-eqz v6, :cond_55

    iget v7, v6, Landroidx/recyclerview/widget/RecyclerView$d0;->mPosition:I

    if-lt v7, p1, :cond_55

    sget-boolean v7, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    if-eqz v7, :cond_52

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$d0;->toString()Ljava/lang/String;

    :cond_52
    invoke-virtual {v6, p2, v2}, Landroidx/recyclerview/widget/RecyclerView$d0;->offsetPosition(IZ)V

    :cond_55
    add-int/lit8 v5, v5, 0x1

    goto :goto_3d

    :cond_58
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V

    iput-boolean v4, v0, Landroidx/recyclerview/widget/RecyclerView;->l0:Z

    return-void
.end method

.method public final d(II)V
    .registers 14

    iget-object v0, p0, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/d;->h()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ge p1, p2, :cond_10

    move v4, p1

    move v5, p2

    const/4 v6, -0x1

    goto :goto_13

    :cond_10
    move v5, p1

    move v4, p2

    const/4 v6, 0x1

    :goto_13
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_15
    if-ge v8, v1, :cond_45

    iget-object v9, v0, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    invoke-virtual {v9, v8}, Landroidx/recyclerview/widget/d;->g(I)Landroid/view/View;

    move-result-object v9

    invoke-static {v9}, Landroidx/recyclerview/widget/RecyclerView;->O(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v9

    if-eqz v9, :cond_42

    iget v10, v9, Landroidx/recyclerview/widget/RecyclerView$d0;->mPosition:I

    if-lt v10, v4, :cond_42

    if-le v10, v5, :cond_2a

    goto :goto_42

    :cond_2a
    sget-boolean v10, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    if-eqz v10, :cond_31

    invoke-virtual {v9}, Landroidx/recyclerview/widget/RecyclerView$d0;->toString()Ljava/lang/String;

    :cond_31
    iget v10, v9, Landroidx/recyclerview/widget/RecyclerView$d0;->mPosition:I

    if-ne v10, p1, :cond_3b

    sub-int v10, p2, p1

    invoke-virtual {v9, v10, v7}, Landroidx/recyclerview/widget/RecyclerView$d0;->offsetPosition(IZ)V

    goto :goto_3e

    :cond_3b
    invoke-virtual {v9, v6, v7}, Landroidx/recyclerview/widget/RecyclerView$d0;->offsetPosition(IZ)V

    :goto_3e
    iget-object v9, v0, Landroidx/recyclerview/widget/RecyclerView;->i0:Landroidx/recyclerview/widget/RecyclerView$z;

    iput-boolean v3, v9, Landroidx/recyclerview/widget/RecyclerView$z;->f:Z

    :cond_42
    :goto_42
    add-int/lit8 v8, v8, 0x1

    goto :goto_15

    :cond_45
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->c:Landroidx/recyclerview/widget/RecyclerView$v;

    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$v;->c:Ljava/util/ArrayList;

    if-ge p1, p2, :cond_4e

    move v4, p1

    move v5, p2

    goto :goto_51

    :cond_4e
    move v5, p1

    move v4, p2

    const/4 v2, 0x1

    :goto_51
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    :goto_56
    if-ge v8, v6, :cond_7c

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/recyclerview/widget/RecyclerView$d0;

    if-eqz v9, :cond_79

    iget v10, v9, Landroidx/recyclerview/widget/RecyclerView$d0;->mPosition:I

    if-lt v10, v4, :cond_79

    if-le v10, v5, :cond_67

    goto :goto_79

    :cond_67
    if-ne v10, p1, :cond_6f

    sub-int v10, p2, p1

    invoke-virtual {v9, v10, v7}, Landroidx/recyclerview/widget/RecyclerView$d0;->offsetPosition(IZ)V

    goto :goto_72

    :cond_6f
    invoke-virtual {v9, v2, v7}, Landroidx/recyclerview/widget/RecyclerView$d0;->offsetPosition(IZ)V

    :goto_72
    sget-boolean v10, Landroidx/recyclerview/widget/RecyclerView;->F0:Z

    if-eqz v10, :cond_79

    invoke-virtual {v9}, Landroidx/recyclerview/widget/RecyclerView$d0;->toString()Ljava/lang/String;

    :cond_79
    :goto_79
    add-int/lit8 v8, v8, 0x1

    goto :goto_56

    :cond_7c
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V

    iput-boolean v3, v0, Landroidx/recyclerview/widget/RecyclerView;->l0:Z

    return-void
.end method
