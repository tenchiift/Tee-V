###### Class gb.b (gb.b)
.class public final Lgb/b;
.super Ljava/lang/Object;

# interfaces
.implements Lgb/c;


# instance fields
.field public final a:Lv/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/h<",
            "Landroidx/recyclerview/widget/RecyclerView$d0;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv/h;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lv/h;-><init>(I)V

    iput-object v0, p0, Lgb/b;->a:Lv/h;

    return-void
.end method


# virtual methods
.method public final a(Ldb/d;)Landroid/view/View;
    .registers 8

    invoke-virtual {p0, p1}, Lgb/b;->c(Ldb/d;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    if-eqz v0, :cond_27

    iget v1, p1, Ldb/d;->e:I

    iget-object v2, p0, Lgb/b;->a:Lv/h;

    iget-object v3, v2, Lv/h;->b:[I

    iget v4, v2, Lv/h;->d:I

    invoke-static {v3, v4, v1}, Lw/a;->a([III)I

    move-result v1

    if-ltz v1, :cond_21

    iget-object v3, v2, Lv/h;->c:[Ljava/lang/Object;

    aget-object v4, v3, v1

    sget-object v5, Lv/i;->a:Ljava/lang/Object;

    if-eq v4, v5, :cond_21

    aput-object v5, v3, v1

    const/4 v1, 0x1

    iput-boolean v1, v2, Lv/h;->a:Z

    :cond_21
    invoke-virtual {p0, p1}, Lgb/b;->d(Ldb/d;)V

    iget-object p1, v0, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    return-object p1

    :cond_27
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public final b(Ldb/d;Landroidx/recyclerview/widget/RecyclerView$z;)Z
    .registers 9

    iget-object p2, p0, Lgb/b;->a:Lv/h;

    invoke-virtual {p2}, Lv/h;->f()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_f

    :cond_9
    invoke-virtual {p0, p1}, Lgb/b;->c(Ldb/d;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    if-nez v0, :cond_11

    :goto_f
    const/4 p1, 0x0

    return p1

    :cond_11
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result v1

    iget-object v2, p2, Lv/h;->b:[I

    iget v3, p2, Lv/h;->d:I

    invoke-static {v2, v3, v1}, Lw/a;->a([III)I

    move-result v1

    const/4 v2, 0x1

    if-ltz v1, :cond_2c

    iget-object v3, p2, Lv/h;->c:[Ljava/lang/Object;

    aget-object v4, v3, v1

    sget-object v5, Lv/i;->a:Ljava/lang/Object;

    if-eq v4, v5, :cond_2c

    aput-object v5, v3, v1

    iput-boolean v2, p2, Lv/h;->a:Z

    :cond_2c
    iget p1, p1, Ldb/d;->e:I

    invoke-virtual {p2, p1, v0}, Lv/h;->e(ILjava/lang/Object;)V

    return v2
.end method

.method public final c(Ldb/d;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 10

    iget v0, p1, Ldb/d;->e:I

    iget-object v1, p0, Lgb/b;->a:Lv/h;

    invoke-virtual {v1, v0}, Lv/h;->c(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$d0;

    if-eqz v0, :cond_d

    return-object v0

    :cond_d
    invoke-virtual {v1}, Lv/h;->f()I

    move-result v0

    const/4 v2, 0x0

    const v3, 0x7fffffff

    const/4 v4, 0x0

    :goto_16
    if-ge v4, v0, :cond_36

    invoke-virtual {v1, v4}, Lv/h;->d(I)I

    move-result v5

    invoke-virtual {v1, v4}, Lv/h;->g(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/recyclerview/widget/RecyclerView$d0;

    iget v7, p1, Ldb/d;->e:I

    sub-int/2addr v5, v7

    iget v7, p1, Ldb/d;->c:I

    invoke-static {v7}, Landroidx/appcompat/widget/x;->b(I)I

    move-result v7

    mul-int v7, v7, v5

    if-ltz v7, :cond_33

    if-ge v7, v3, :cond_33

    move-object v2, v6

    move v3, v7

    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    :cond_36
    return-object v2
.end method

.method public final d(Ldb/d;)V
    .registers 3

    invoke-virtual {p0, p1}, Lgb/b;->c(Ldb/d;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, -0x1

    iput v0, p1, Ldb/d;->e:I

    return-void

    :cond_a
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result v0

    iput v0, p1, Ldb/d;->e:I

    return-void
.end method

.method public final e(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/recyclerview/widget/RecyclerView$d0;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lgb/b;->a:Lv/h;

    iget v1, v0, Lv/h;->d:I

    iget-object v2, v0, Lv/h;->c:[Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v1, :cond_10

    const/4 v5, 0x0

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_10
    iput v3, v0, Lv/h;->d:I

    iput-boolean v3, v0, Lv/h;->a:Z

    if-eqz p1, :cond_40

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1c
    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$d0;

    iget-object v2, v1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$p;

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$p;->a:Landroidx/recyclerview/widget/RecyclerView$d0;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$d0;->isRemoved()Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lv/h;->e(ILjava/lang/Object;)V

    goto :goto_1c

    :cond_40
    return-void
.end method
