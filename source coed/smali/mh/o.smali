###### Class mh.o (mh.o)
.class public final Lmh/o;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$q;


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

    iput-object p1, p0, Lmh/o;->a:Lmh/p;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .registers 3

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationZ(F)V

    return-void
.end method

.method public final b(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lmh/o;->a:Lmh/p;

    iget-boolean v1, v0, Lmh/p;->s:Z

    if-eqz v1, :cond_24

    iget-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->O(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v1

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result v1

    goto :goto_17

    :cond_16
    const/4 v1, -0x1

    :goto_17
    iget-object v2, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result v2

    if-eq v1, v2, :cond_24

    iget v0, v0, Lmh/p;->t:F

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_24
    return-void
.end method
