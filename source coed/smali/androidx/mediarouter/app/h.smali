###### Class androidx.mediarouter.app.h (androidx.mediarouter.app.h)
.class public final Landroidx/mediarouter/app/h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/h;->a:Landroidx/mediarouter/app/f;

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public final onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public final onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 9

    iget-object p1, p0, Landroidx/mediarouter/app/h;->a:Landroidx/mediarouter/app/f;

    iget-object v0, p1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    iget-object v1, v0, Landroidx/mediarouter/app/OverlayListView;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_b
    :goto_b
    if-ge v3, v2, :cond_23

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/mediarouter/app/OverlayListView$a;

    iget-boolean v5, v4, Landroidx/mediarouter/app/OverlayListView$a;->j:Z

    if-nez v5, :cond_b

    invoke-virtual {v0}, Landroid/view/View;->getDrawingTime()J

    move-result-wide v5

    iput-wide v5, v4, Landroidx/mediarouter/app/OverlayListView$a;->i:J

    const/4 v5, 0x1

    iput-boolean v5, v4, Landroidx/mediarouter/app/OverlayListView$a;->j:Z

    goto :goto_b

    :cond_23
    iget-object v0, p1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    iget-object v1, p1, Landroidx/mediarouter/app/f;->n0:Landroidx/mediarouter/app/f$a;

    iget p1, p1, Landroidx/mediarouter/app/f;->g0:I

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
