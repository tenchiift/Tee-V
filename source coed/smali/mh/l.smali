###### Class mh.l (mh.l)
.class public final Lmh/l;
.super Ljava/lang/Object;

# interfaces
.implements Lmh/b;


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/RecyclerView$d0;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public final b()I
    .registers 2

    const v0, 0x1090003

    return v0
.end method

.method public final c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 3

    new-instance v0, Lmh/k;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public final d(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 2

    return-void
.end method
