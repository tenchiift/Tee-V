###### Class studio.scillarium.ottnavigator.ui.CastProxy (studio.scillarium.ottnavigator.ui.CastProxy)
.class public final Lstudio/scillarium/ottnavigator/ui/CastProxy;
.super Landroid/widget/FrameLayout;


# instance fields
.field public final a:Landroidx/mediarouter/app/MediaRouteButton;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result p2

    if-nez p2, :cond_2e

    sget-boolean p2, Lkg/v0$a;->m:Z

    if-eqz p2, :cond_2e

    sget-object p2, Lkg/g3;->D1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    if-eqz p2, :cond_2e

    new-instance p2, Landroidx/mediarouter/app/MediaRouteButton;

    invoke-direct {p2, p1}, Landroidx/mediarouter/app/MediaRouteButton;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setFocusable(Z)V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/CastProxy;->a:Landroidx/mediarouter/app/MediaRouteButton;

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_2e
    const/4 p1, 0x0

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/CastProxy;->a:Landroidx/mediarouter/app/MediaRouteButton;

    return-void
.end method


# virtual methods
.method public final getButton()Landroidx/mediarouter/app/MediaRouteButton;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/CastProxy;->a:Landroidx/mediarouter/app/MediaRouteButton;

    return-object v0
.end method
