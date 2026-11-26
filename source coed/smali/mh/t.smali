###### Class mh.t (mh.t)
.class public final Lmh/t;
.super Landroidx/recyclerview/widget/RecyclerView$f;


# instance fields
.field public final i:Lmh/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/b<",
            "TVH;TT;>;"
        }
    .end annotation
.end field

.field public final j:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lmh/b;Ljava/util/ArrayList;)V
    .registers 3

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$f;-><init>()V

    iput-object p1, p0, Lmh/t;->i:Lmh/b;

    iput-object p2, p0, Lmh/t;->j:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final getItemCount()I
    .registers 2

    iget-object v0, p0, Lmh/t;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$d0;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;I)V"
        }
    .end annotation

    iget-object v0, p0, Lmh/t;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    iget-object v0, p0, Lmh/t;->i:Lmh/b;

    invoke-interface {v0, p1, p2}, Lmh/b;->a(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)TVH;"
        }
    .end annotation

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iget-object v0, p0, Lmh/t;->i:Lmh/b;

    invoke-interface {v0}, Lmh/b;->b()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p2, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setClickable(Z)V

    invoke-interface {v0, p1}, Lmh/b;->c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object p1

    return-object p1
.end method

.method public final onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;)V"
        }
    .end annotation

    iget-object v0, p0, Lmh/t;->i:Lmh/b;

    invoke-interface {v0, p1}, Lmh/b;->d(Landroidx/recyclerview/widget/RecyclerView$d0;)V

    return-void
.end method
