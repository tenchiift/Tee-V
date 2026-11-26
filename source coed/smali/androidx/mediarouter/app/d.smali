###### Class androidx.mediarouter.app.d (androidx.mediarouter.app.d)
.class public final Landroidx/mediarouter/app/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/d;->a:Landroidx/mediarouter/app/f;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .registers 11

    iget-object v0, p0, Landroidx/mediarouter/app/d;->a:Landroidx/mediarouter/app/f;

    iget-object v1, v0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v1, v0, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    const/4 v2, 0x1

    if-eqz v1, :cond_67

    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v1

    if-eqz v1, :cond_67

    new-instance v1, Landroidx/mediarouter/app/e;

    invoke-direct {v1, v0}, Landroidx/mediarouter/app/e;-><init>(Landroidx/mediarouter/app/f;)V

    iget-object v3, v0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v3}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_23
    iget-object v6, v0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v4, v6, :cond_66

    iget-object v6, v0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v6, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    add-int v7, v3, v4

    iget-object v8, v0, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    invoke-virtual {v8, v7}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/mediarouter/media/w$g;

    iget-object v8, v0, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    invoke-virtual {v8, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_63

    new-instance v7, Landroid/view/animation/AlphaAnimation;

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v9}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iget v8, v0, Landroidx/mediarouter/app/f;->h0:I

    int-to-long v8, v8

    invoke-virtual {v7, v8, v9}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v7, v2}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    invoke-virtual {v7, v2}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    if-nez v5, :cond_5d

    invoke-virtual {v7, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    const/4 v5, 0x1

    :cond_5d
    invoke-virtual {v6}, Landroid/view/View;->clearAnimation()V

    invoke-virtual {v6, v7}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_63
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    :cond_66
    return-void

    :cond_67
    invoke-virtual {v0, v2}, Landroidx/mediarouter/app/f;->i(Z)V

    return-void
.end method
