###### Class cb.h (cb.h)
.class public final Lcb/h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

.field public final b:Lah/a1;

.field public c:Z


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;Lah/a1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcb/h;->a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iput-object p2, p0, Lcb/h;->b:Lah/a1;

    invoke-virtual {p1}, Landroid/view/View;->hasFocus()Z

    move-result p1

    iput-boolean p1, p0, Lcb/h;->c:Z

    return-void
.end method


# virtual methods
.method public final onGlobalFocusChanged(Landroid/view/View;Landroid/view/View;)V
    .registers 6

    iget-boolean v0, p0, Lcb/h;->c:Z

    iget-object v1, p0, Lcb/h;->a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v0, :cond_3f

    const/4 v0, 0x0

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_d
    if-eqz p1, :cond_1b

    instance-of v2, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_16

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_1c

    :cond_16
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_d

    :cond_1b
    move-object p1, v0

    :goto_1c
    if-eq p1, v1, :cond_1f

    goto :goto_3e

    :cond_1f
    if-eqz p2, :cond_34

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_25
    if-eqz p1, :cond_34

    instance-of p2, p1, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p2, :cond_2f

    move-object v0, p1

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_34

    :cond_2f
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_25

    :cond_34
    :goto_34
    if-eq v0, v1, :cond_3e

    iget-object p1, p0, Lcb/h;->b:Lah/a1;

    invoke-virtual {p1}, Lah/a1;->invoke()Ljava/lang/Object;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcb/h;->c:Z

    :cond_3e
    :goto_3e
    return-void

    :cond_3f
    invoke-virtual {v1}, Landroid/view/View;->hasFocus()Z

    move-result p1

    iput-boolean p1, p0, Lcb/h;->c:Z

    return-void
.end method
