###### Class cb.a (cb.a)
.class public final Lcb/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcb/g;


# instance fields
.field public final a:Ldb/b;


# direct methods
.method public constructor <init>(Ldb/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcb/a;->a:Ldb/b;

    return-void
.end method


# virtual methods
.method public final a(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;Landroid/view/View;II)Landroid/view/View;
    .registers 15

    iget-object p2, p0, Lcb/a;->a:Ldb/b;

    iget-object v0, p2, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v1, p2, Ldb/b;->b:Lab/c;

    invoke-virtual {v1}, Lab/c;->b()Z

    move-result v2

    invoke-virtual {p2}, Ldb/b;->m()Z

    move-result v3

    invoke-static {p4, v2, v3}, Lcb/d$a;->a(IZZ)Lcb/d;

    move-result-object p4

    const/4 v2, 0x0

    if-nez p4, :cond_17

    goto/16 :goto_11e

    :cond_17
    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSpanCount()I

    move-result p1

    sget-object v3, Lcb/d;->c:Lcb/d;

    sget-object v4, Lcb/d;->d:Lcb/d;

    const/4 v5, 0x1

    if-ne p1, v5, :cond_76

    if-eq p4, v3, :cond_75

    if-ne p4, v4, :cond_27

    goto :goto_75

    :cond_27
    iget-boolean p1, p2, Ldb/b;->i:Z

    if-eqz p1, :cond_2d

    goto/16 :goto_11e

    :cond_2d
    invoke-virtual {p2}, Ldb/b;->i()Z

    move-result p1

    if-eqz p1, :cond_11e

    invoke-virtual {p2}, Ldb/b;->j()Z

    move-result p1

    if-nez p1, :cond_3b

    goto/16 :goto_11e

    :cond_3b
    sget-object p1, Lcb/d;->b:Lcb/d;

    const/4 v1, 0x0

    if-eq p4, p1, :cond_45

    if-ne p4, v4, :cond_43

    goto :goto_45

    :cond_43
    const/4 p1, 0x0

    goto :goto_46

    :cond_45
    :goto_45
    const/4 p1, 0x1

    :goto_46
    invoke-virtual {p2}, Ldb/b;->m()Z

    move-result p2

    xor-int/2addr p1, p2

    const/4 p2, -0x1

    if-eqz p1, :cond_50

    const/4 p1, 0x1

    goto :goto_51

    :cond_50
    const/4 p1, -0x1

    :goto_51
    add-int p4, p3, p1

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v3

    if-ne p4, v3, :cond_5a

    goto :goto_64

    :cond_5a
    if-ne p4, p2, :cond_63

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result p2

    add-int/lit8 v1, p2, -0x1

    goto :goto_64

    :cond_63
    move v1, p4

    :goto_64
    if-eq v1, p3, :cond_11e

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_73

    invoke-static {p2}, Ldb/b;->l(Landroid/view/View;)Z

    move-result p4

    if-eqz p4, :cond_73

    return-object p2

    :cond_73
    add-int/2addr v1, p1

    goto :goto_64

    :cond_75
    :goto_75
    return-object v2

    :cond_76
    if-eq p4, v3, :cond_7c

    if-eq p4, v4, :cond_7c

    goto/16 :goto_11e

    :cond_7c
    invoke-virtual {p2, p3, v5}, Ldb/b;->h(IZ)I

    move-result p1

    iget-object v3, v1, Lab/c;->t:Lza/h;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, v1, Lab/c;->b:I

    if-ne v5, v3, :cond_8b

    goto/16 :goto_11e

    :cond_8b
    invoke-virtual {p2, p3}, Ldb/b;->g(I)I

    move-result v3

    if-ne p4, v4, :cond_94

    add-int/lit8 v6, p3, 0x1

    goto :goto_96

    :cond_94
    add-int/lit8 v6, p3, -0x1

    :goto_96
    invoke-virtual {p2, v6}, Ldb/b;->g(I)I

    move-result v7

    invoke-virtual {p2, p3, v5}, Ldb/b;->h(IZ)I

    move-result v8

    iget-object v9, v1, Lab/c;->t:Lza/h;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_a3
    if-ne v7, v3, :cond_c1

    if-ltz v6, :cond_c1

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_b5

    invoke-static {v7}, Ldb/b;->l(Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_b5

    goto/16 :goto_11e

    :cond_b5
    if-ne p4, v4, :cond_ba

    add-int/lit8 v6, v6, 0x1

    goto :goto_bc

    :cond_ba
    add-int/lit8 v6, v6, -0x1

    :goto_bc
    invoke-virtual {p2, v6}, Ldb/b;->g(I)I

    move-result v7

    goto :goto_a3

    :cond_c1
    if-ne p4, v4, :cond_e8

    iget p4, v1, Lab/c;->b:I

    sub-int p4, p3, p4

    add-int/2addr p4, v5

    :goto_c8
    add-int/lit8 v1, p3, -0x1

    if-gt p4, v1, :cond_112

    invoke-virtual {p2, p4}, Ldb/b;->g(I)I

    move-result v1

    invoke-virtual {p2, p4, v5}, Ldb/b;->h(IZ)I

    move-result v4

    invoke-virtual {v0, p4}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v6

    if-ne v1, v3, :cond_e5

    if-eq v4, p1, :cond_e5

    if-eqz v6, :cond_e5

    invoke-static {v6}, Ldb/b;->l(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_e5

    goto :goto_112

    :cond_e5
    add-int/lit8 p4, p4, 0x1

    goto :goto_c8

    :cond_e8
    iget p1, v1, Lab/c;->b:I

    add-int/2addr p1, p3

    sub-int/2addr p1, v5

    move p4, p1

    :goto_ed
    add-int/lit8 p1, p3, 0x1

    if-lt p4, p1, :cond_112

    invoke-virtual {p2, p4, v5}, Ldb/b;->h(IZ)I

    move-result p1

    iget-object v4, v1, Lab/c;->t:Lza/h;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2, p4}, Ldb/b;->g(I)I

    move-result v4

    invoke-virtual {v0, p4}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v6

    if-ne v4, v3, :cond_10f

    if-eq p1, v8, :cond_10f

    if-eqz v6, :cond_10f

    invoke-static {v6}, Ldb/b;->l(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_10f

    goto :goto_112

    :cond_10f
    add-int/lit8 p4, p4, -0x1

    goto :goto_ed

    :cond_112
    :goto_112
    invoke-virtual {v0, p4}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_11f

    invoke-static {p1}, Ldb/b;->l(Landroid/view/View;)Z

    move-result p2

    if-nez p2, :cond_11f

    :cond_11e
    :goto_11e
    return-object v2

    :cond_11f
    return-object p1
.end method
