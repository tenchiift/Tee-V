###### Class gb.a (gb.a)
.class public final Lgb/a;
.super Ljava/lang/Object;

# interfaces
.implements Lgb/c;


# instance fields
.field public a:Landroidx/recyclerview/widget/RecyclerView$v;


# virtual methods
.method public final a(Ldb/d;)Landroid/view/View;
    .registers 4

    iget-object v0, p0, Lgb/a;->a:Landroidx/recyclerview/widget/RecyclerView$v;

    if-eqz v0, :cond_e

    iget v1, p1, Ldb/d;->e:I

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$v;->d(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1}, Ldb/d;->c()V

    return-object v0

    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Required value was null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Ldb/d;Landroidx/recyclerview/widget/RecyclerView$z;)Z
    .registers 5

    iget-object v0, p0, Lgb/a;->a:Landroidx/recyclerview/widget/RecyclerView$v;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget p1, p1, Ldb/d;->e:I

    if-ltz p1, :cond_12

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$z;->b()I

    move-result p2

    if-ge p1, p2, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    return v1
.end method
