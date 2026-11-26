###### Class mh.n (mh.n)
.class public final Lmh/n;
.super Ljava/lang/Object;

# interfaces
.implements Lza/p;


# instance fields
.field public final synthetic a:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lmh/p;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmh/n;->a:Lmh/p;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;I)V
    .registers 9

    iget-object v0, p0, Lmh/n;->a:Lmh/p;

    iget-object v1, v0, Lmh/p;->h:Ljava/util/List;

    iget-object v2, v0, Lmh/p;->c:Lpc/p;

    if-eqz v2, :cond_17

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_17
    if-ltz p2, :cond_2d

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-ge p2, v2, :cond_2d

    iget-object v2, v0, Lmh/p;->b:Lpc/l;

    if-eqz v2, :cond_2d

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v2, p2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2d
    iget-object p2, v0, Lmh/p;->r:Landroid/view/View;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz p2, :cond_63

    if-eqz p1, :cond_3a

    iget-object v4, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    goto :goto_3b

    :cond_3a
    move-object v4, v2

    :goto_3b
    invoke-virtual {p2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_63

    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget-wide v4, v0, Lmh/p;->q:J

    invoke-virtual {p2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget-boolean v4, v0, Lmh/p;->s:Z

    if-eqz v4, :cond_60

    iget v4, v0, Lmh/p;->t:F

    invoke-virtual {p2, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    :cond_60
    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_63
    if-eqz p1, :cond_a8

    iget p2, v0, Lmh/p;->p:F

    cmpl-float p2, p2, v3

    if-gtz p2, :cond_6f

    iget-boolean p2, v0, Lmh/p;->s:Z

    if-eqz p2, :cond_a8

    :cond_6f
    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget v2, v0, Lmh/p;->p:F

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget v2, v0, Lmh/p;->p:F

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget v2, v0, Lmh/p;->p:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_8f

    sget-boolean v1, Lvh/m1;->a:Z

    const/4 v1, 0x4

    invoke-static {v1}, Lvh/m1;->m(I)I

    move-result v1

    int-to-float v1, v1

    :cond_8f
    invoke-virtual {p2, v1}, Landroid/view/ViewPropertyAnimator;->translationZ(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget-wide v1, v0, Lmh/p;->q:J

    invoke-virtual {p2, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget-boolean v1, v0, Lmh/p;->s:Z

    if-eqz v1, :cond_a0

    invoke-virtual {p2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    :cond_a0
    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iput-object p1, v0, Lmh/p;->r:Landroid/view/View;

    return-void

    :cond_a8
    iput-object v2, v0, Lmh/p;->r:Landroid/view/View;

    return-void
.end method
