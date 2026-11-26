###### Class cb.b (cb.b)
.class public final Lcb/b;
.super Ljava/lang/Object;

# interfaces
.implements Lcb/g;


# instance fields
.field public final a:Ldb/b;


# direct methods
.method public constructor <init>(Ldb/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcb/b;->a:Ldb/b;

    return-void
.end method


# virtual methods
.method public final a(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;Landroid/view/View;II)Landroid/view/View;
    .registers 8

    iget-object p1, p0, Lcb/b;->a:Ldb/b;

    iget-object p2, p1, Ldb/b;->b:Lab/c;

    invoke-virtual {p2}, Lab/c;->b()Z

    move-result p2

    invoke-virtual {p1}, Ldb/b;->m()Z

    move-result v0

    invoke-static {p4, p2, v0}, Lcb/d$a;->a(IZZ)Lcb/d;

    move-result-object p2

    if-nez p2, :cond_13

    goto :goto_6f

    :cond_13
    sget-object p4, Lcb/d;->c:Lcb/d;

    sget-object v0, Lcb/d;->d:Lcb/d;

    if-eq p2, p4, :cond_1c

    if-eq p2, v0, :cond_1c

    goto :goto_6f

    :cond_1c
    invoke-virtual {p1, p3}, Ldb/b;->g(I)I

    move-result p4

    iget-object v1, p1, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-ne p2, v0, :cond_27

    add-int/lit8 p3, p3, 0x1

    goto :goto_29

    :cond_27
    add-int/lit8 p3, p3, -0x1

    :goto_29
    invoke-virtual {p1, p3}, Ldb/b;->g(I)I

    move-result v2

    :goto_2d
    if-ne v2, p4, :cond_4a

    if-ltz p3, :cond_4a

    invoke-virtual {v1, p3}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_3e

    invoke-static {v2}, Ldb/b;->l(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_3e

    goto :goto_6f

    :cond_3e
    if-ne p2, v0, :cond_43

    add-int/lit8 p3, p3, 0x1

    goto :goto_45

    :cond_43
    add-int/lit8 p3, p3, -0x1

    :goto_45
    invoke-virtual {p1, p3}, Ldb/b;->g(I)I

    move-result v2

    goto :goto_2d

    :cond_4a
    if-nez v2, :cond_4f

    if-nez p4, :cond_4f

    goto :goto_6f

    :cond_4f
    invoke-virtual {v1, p3}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object p1

    :goto_53
    if-eqz p1, :cond_67

    invoke-static {p1}, Ldb/b;->l(Landroid/view/View;)Z

    move-result p4

    if-nez p4, :cond_67

    if-ne p2, v0, :cond_60

    add-int/lit8 p3, p3, 0x1

    goto :goto_62

    :cond_60
    add-int/lit8 p3, p3, -0x1

    :goto_62
    invoke-virtual {v1, p3}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object p1

    goto :goto_53

    :cond_67
    if-eqz p1, :cond_70

    invoke-static {p1}, Ldb/b;->l(Landroid/view/View;)Z

    move-result p2

    if-nez p2, :cond_70

    :goto_6f
    const/4 p1, 0x0

    :cond_70
    return-object p1
.end method
