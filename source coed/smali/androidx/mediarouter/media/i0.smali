###### Class androidx.mediarouter.media.i0 (androidx.mediarouter.media.i0)
.class public Landroidx/mediarouter/media/i0;
.super Landroid/media/MediaRouter$Callback;


# instance fields
.field public final a:Landroidx/mediarouter/media/v0$b;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/v0$b;)V
    .registers 2

    invoke-direct {p0}, Landroid/media/MediaRouter$Callback;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/i0;->a:Landroidx/mediarouter/media/v0$b;

    return-void
.end method


# virtual methods
.method public final onRouteAdded(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/media/i0;->a:Landroidx/mediarouter/media/v0$b;

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/v0$b;->j(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b

    invoke-virtual {p1}, Landroidx/mediarouter/media/v0$b;->t()V

    :cond_b
    return-void
.end method

.method public final onRouteChanged(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 7

    iget-object p1, p0, Landroidx/mediarouter/media/i0;->a:Landroidx/mediarouter/media/v0$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Landroidx/mediarouter/media/v0$b;->o(Ljava/lang/Object;)Landroidx/mediarouter/media/v0$b$c;

    move-result-object v0

    if-nez v0, :cond_3f

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/v0$b;->k(Ljava/lang/Object;)I

    move-result p2

    if-ltz p2, :cond_3f

    iget-object v0, p1, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/mediarouter/media/v0$b$b;

    new-instance v0, Landroidx/mediarouter/media/n$a;

    iget-object v1, p2, Landroidx/mediarouter/media/v0$b$b;->b:Ljava/lang/String;

    iget-object v2, p2, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    iget-object v3, p1, Landroidx/mediarouter/media/p;->a:Landroid/content/Context;

    check-cast v2, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {v2, v3}, Landroid/media/MediaRouter$RouteInfo;->getName(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_2e

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_30

    :cond_2e
    const-string v2, ""

    :goto_30
    invoke-direct {v0, v1, v2}, Landroidx/mediarouter/media/n$a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2, v0}, Landroidx/mediarouter/media/v0$b;->p(Landroidx/mediarouter/media/v0$b$b;Landroidx/mediarouter/media/n$a;)V

    invoke-virtual {v0}, Landroidx/mediarouter/media/n$a;->b()Landroidx/mediarouter/media/n;

    move-result-object v0

    iput-object v0, p2, Landroidx/mediarouter/media/v0$b$b;->c:Landroidx/mediarouter/media/n;

    invoke-virtual {p1}, Landroidx/mediarouter/media/v0$b;->t()V

    :cond_3f
    return-void
.end method

.method public final onRouteGrouped(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;Landroid/media/MediaRouter$RouteGroup;I)V
    .registers 5

    iget-object p1, p0, Landroidx/mediarouter/media/i0;->a:Landroidx/mediarouter/media/v0$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onRouteRemoved(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 4

    iget-object p1, p0, Landroidx/mediarouter/media/i0;->a:Landroidx/mediarouter/media/v0$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Landroidx/mediarouter/media/v0$b;->o(Ljava/lang/Object;)Landroidx/mediarouter/media/v0$b$c;

    move-result-object v0

    if-nez v0, :cond_19

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/v0$b;->k(Ljava/lang/Object;)I

    move-result p2

    if-ltz p2, :cond_19

    iget-object v0, p1, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {p1}, Landroidx/mediarouter/media/v0$b;->t()V

    :cond_19
    return-void
.end method

.method public final onRouteSelected(Landroid/media/MediaRouter;ILandroid/media/MediaRouter$RouteInfo;)V
    .registers 6

    iget-object p1, p0, Landroidx/mediarouter/media/i0;->a:Landroidx/mediarouter/media/v0$b;

    iget-object p2, p1, Landroidx/mediarouter/media/v0$b;->j:Ljava/lang/Object;

    const v0, 0x800003

    check-cast p2, Landroid/media/MediaRouter;

    invoke-virtual {p2, v0}, Landroid/media/MediaRouter;->getSelectedRoute(I)Landroid/media/MediaRouter$RouteInfo;

    move-result-object p2

    if-eq p3, p2, :cond_10

    goto :goto_54

    :cond_10
    invoke-static {p3}, Landroidx/mediarouter/media/v0$b;->o(Ljava/lang/Object;)Landroidx/mediarouter/media/v0$b$c;

    move-result-object p2

    const/4 v0, 0x3

    if-eqz p2, :cond_25

    iget-object p1, p2, Landroidx/mediarouter/media/v0$b$c;->a:Landroidx/mediarouter/media/w$g;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object p2, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {p2, p1, v0}, Landroidx/mediarouter/media/w$d;->h(Landroidx/mediarouter/media/w$g;I)V

    return-void

    :cond_25
    invoke-virtual {p1, p3}, Landroidx/mediarouter/media/v0$b;->k(Ljava/lang/Object;)I

    move-result p2

    if-ltz p2, :cond_54

    iget-object p3, p1, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/mediarouter/media/v0$b$b;

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b;->i:Landroidx/mediarouter/media/w$d;

    iget-object p2, p2, Landroidx/mediarouter/media/v0$b$b;->b:Ljava/lang/String;

    iget-object p3, p1, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    const/16 v1, 0x106

    invoke-virtual {p3, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p3, p1, Landroidx/mediarouter/media/w$d;->l:Landroidx/mediarouter/media/v0$d;

    invoke-virtual {p1, p3}, Landroidx/mediarouter/media/w$d;->d(Landroidx/mediarouter/media/p;)Landroidx/mediarouter/media/w$f;

    move-result-object p1

    if-eqz p1, :cond_54

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/w$f;->a(Ljava/lang/String;)Landroidx/mediarouter/media/w$g;

    move-result-object p1

    if-eqz p1, :cond_54

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object p2, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {p2, p1, v0}, Landroidx/mediarouter/media/w$d;->h(Landroidx/mediarouter/media/w$g;I)V

    :cond_54
    :goto_54
    return-void
.end method

.method public final onRouteUngrouped(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;Landroid/media/MediaRouter$RouteGroup;)V
    .registers 4

    iget-object p1, p0, Landroidx/mediarouter/media/i0;->a:Landroidx/mediarouter/media/v0$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onRouteUnselected(Landroid/media/MediaRouter;ILandroid/media/MediaRouter$RouteInfo;)V
    .registers 4

    iget-object p1, p0, Landroidx/mediarouter/media/i0;->a:Landroidx/mediarouter/media/v0$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onRouteVolumeChanged(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 9

    iget-object p1, p0, Landroidx/mediarouter/media/i0;->a:Landroidx/mediarouter/media/v0$b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Landroidx/mediarouter/media/v0$b;->o(Ljava/lang/Object;)Landroidx/mediarouter/media/v0$b$c;

    move-result-object v0

    if-nez v0, :cond_7e

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/v0$b;->k(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_7e

    iget-object v1, p1, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/v0$b$b;

    invoke-virtual {p2}, Landroid/media/MediaRouter$RouteInfo;->getVolume()I

    move-result p2

    iget-object v1, v0, Landroidx/mediarouter/media/v0$b$b;->c:Landroidx/mediarouter/media/n;

    invoke-virtual {v1}, Landroidx/mediarouter/media/n;->f()I

    move-result v1

    if-eq p2, v1, :cond_7e

    iget-object v1, v0, Landroidx/mediarouter/media/v0$b$b;->c:Landroidx/mediarouter/media/n;

    if-eqz v1, :cond_76

    new-instance v2, Landroid/os/Bundle;

    iget-object v3, v1, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    invoke-direct {v2, v3}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v1}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_45

    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v1}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_46

    :cond_45
    move-object v3, v4

    :goto_46
    invoke-virtual {v1}, Landroidx/mediarouter/media/n;->a()V

    iget-object v5, v1, Landroidx/mediarouter/media/n;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_58

    new-instance v4, Ljava/util/ArrayList;

    iget-object v1, v1, Landroidx/mediarouter/media/n;->c:Ljava/util/List;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :cond_58
    const-string v1, "volume"

    invoke-virtual {v2, v1, p2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    if-eqz v4, :cond_64

    const-string p2, "controlFilters"

    invoke-virtual {v2, p2, v4}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_64
    if-eqz v3, :cond_6b

    const-string p2, "groupMemberIds"

    invoke-virtual {v2, p2, v3}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_6b
    new-instance p2, Landroidx/mediarouter/media/n;

    invoke-direct {p2, v2}, Landroidx/mediarouter/media/n;-><init>(Landroid/os/Bundle;)V

    iput-object p2, v0, Landroidx/mediarouter/media/v0$b$b;->c:Landroidx/mediarouter/media/n;

    invoke-virtual {p1}, Landroidx/mediarouter/media/v0$b;->t()V

    return-void

    :cond_76
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "descriptor must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7e
    return-void
.end method
