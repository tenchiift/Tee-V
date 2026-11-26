###### Class cb.c (cb.c)
.class public final Lcb/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcb/g;


# instance fields
.field public final a:Ldb/b;

.field public final b:Lab/c;

.field public final c:Landroid/view/FocusFinder;


# direct methods
.method public constructor <init>(Ldb/b;Lab/c;)V
    .registers 4

    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcb/c;->a:Ldb/b;

    iput-object p2, p0, Lcb/c;->b:Lab/c;

    iput-object v0, p0, Lcb/c;->c:Landroid/view/FocusFinder;

    return-void
.end method


# virtual methods
.method public final a(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;Landroid/view/View;II)Landroid/view/View;
    .registers 10

    iget-object v0, p0, Lcb/c;->b:Lab/c;

    invoke-virtual {v0}, Lab/c;->b()Z

    move-result v1

    iget-object v2, p0, Lcb/c;->a:Ldb/b;

    invoke-virtual {v2}, Ldb/b;->m()Z

    move-result v3

    invoke-static {p4, v1, v3}, Lcb/d$a;->b(IZZ)I

    move-result v1

    iget-object v3, p0, Lcb/c;->c:Landroid/view/FocusFinder;

    invoke-virtual {v3, p1, p2, v1}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_1b

    goto/16 :goto_7a

    :cond_1b
    invoke-virtual {v2, p2}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v3

    invoke-virtual {v2, p1}, Ldb/b;->e(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v4

    if-ne v4, v3, :cond_28

    if-eq p1, p2, :cond_28

    goto :goto_7b

    :cond_28
    iget p2, v0, Lab/c;->b:I

    const/4 v3, 0x1

    if-ne p2, v3, :cond_7b

    invoke-virtual {v0}, Lab/c;->b()Z

    move-result p2

    iget-boolean v0, v0, Lab/c;->j:Z

    invoke-static {p4, p2, v0}, Lcb/d$a;->a(IZZ)Lcb/d;

    move-result-object p2

    if-nez p2, :cond_3a

    goto :goto_7b

    :cond_3a
    iget-boolean p4, v2, Ldb/b;->i:Z

    sget-object v0, Lcb/d;->b:Lcb/d;

    if-eqz p4, :cond_47

    sget-object p4, Lcb/d;->a:Lcb/d;

    if-eq p2, p4, :cond_7b

    if-ne p2, v0, :cond_47

    goto :goto_7b

    :cond_47
    sget-object p1, Lcb/d;->c:Lcb/d;

    if-eq p2, p1, :cond_7a

    sget-object p1, Lcb/d;->d:Lcb/d;

    if-ne p2, p1, :cond_50

    goto :goto_7a

    :cond_50
    if-eq p2, v0, :cond_56

    if-ne p2, p1, :cond_55

    goto :goto_56

    :cond_55
    const/4 v3, -0x1

    :cond_56
    :goto_56
    add-int/2addr p3, v3

    if-ltz p3, :cond_7a

    iget-object p1, v2, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result p2

    if-ne p3, p2, :cond_62

    goto :goto_7a

    :cond_62
    :goto_62
    if-ltz p3, :cond_7a

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result p2

    if-ge p3, p2, :cond_7a

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object p2

    if-nez p2, :cond_71

    goto :goto_7a

    :cond_71
    invoke-static {p2}, Ldb/b;->l(Landroid/view/View;)Z

    move-result p4

    if-eqz p4, :cond_78

    return-object p2

    :cond_78
    add-int/2addr p3, v3

    goto :goto_62

    :cond_7a
    :goto_7a
    return-object v1

    :cond_7b
    :goto_7b
    return-object p1
.end method
