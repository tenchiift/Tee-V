###### Class androidx.mediarouter.media.e (androidx.mediarouter.media.e)
.class public final Landroidx/mediarouter/media/e;
.super Landroidx/mediarouter/media/p;


# instance fields
.field public final i:Landroid/media/MediaRouter2;

.field public final j:Landroidx/mediarouter/media/w$d$e;

.field public final k:Landroid/util/ArrayMap;

.field public final l:Landroidx/mediarouter/media/e$e;

.field public final m:Landroidx/mediarouter/media/e$f;

.field public final n:Landroidx/mediarouter/media/e$b;

.field public final o:Landroidx/mediarouter/media/a;

.field public p:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/media/MediaRoute2Info;",
            ">;"
        }
    .end annotation
.end field

.field public final q:Landroid/util/ArrayMap;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "MR2Provider"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/mediarouter/media/w$d$e;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroidx/mediarouter/media/p;-><init>(Landroid/content/Context;Landroidx/mediarouter/media/p$d;)V

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/e;->k:Landroid/util/ArrayMap;

    new-instance v0, Landroidx/mediarouter/media/e$e;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/e$e;-><init>(Landroidx/mediarouter/media/e;)V

    iput-object v0, p0, Landroidx/mediarouter/media/e;->l:Landroidx/mediarouter/media/e$e;

    new-instance v0, Landroidx/mediarouter/media/e$f;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/e$f;-><init>(Landroidx/mediarouter/media/e;)V

    iput-object v0, p0, Landroidx/mediarouter/media/e;->m:Landroidx/mediarouter/media/e$f;

    new-instance v0, Landroidx/mediarouter/media/e$b;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/e$b;-><init>(Landroidx/mediarouter/media/e;)V

    iput-object v0, p0, Landroidx/mediarouter/media/e;->n:Landroidx/mediarouter/media/e$b;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/e;->p:Ljava/util/List;

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/e;->q:Landroid/util/ArrayMap;

    invoke-static {p1}, Landroid/media/MediaRouter2;->getInstance(Landroid/content/Context;)Landroid/media/MediaRouter2;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    iput-object p2, p0, Landroidx/mediarouter/media/e;->j:Landroidx/mediarouter/media/w$d$e;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Landroidx/mediarouter/media/a;

    invoke-direct {p2, p1}, Landroidx/mediarouter/media/a;-><init>(Landroid/os/Handler;)V

    iput-object p2, p0, Landroidx/mediarouter/media/e;->o:Landroidx/mediarouter/media/a;

    return-void
.end method

.method public static j(Landroid/media/MediaRouter2$RoutingController;)Landroid/os/Messenger;
    .registers 2

    invoke-virtual {p0}, Landroid/media/MediaRouter2$RoutingController;->getControlHints()Landroid/os/Bundle;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const-string v0, "androidx.mediarouter.media.KEY_MESSENGER"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Landroid/os/Messenger;

    return-object p0
.end method

.method public static l(Landroidx/mediarouter/media/p$e;)Ljava/lang/String;
    .registers 3

    instance-of v0, p0, Landroidx/mediarouter/media/e$c;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    check-cast p0, Landroidx/mediarouter/media/e$c;

    iget-object p0, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    if-nez p0, :cond_d

    return-object v1

    :cond_d
    invoke-virtual {p0}, Landroid/media/MediaRouter2$RoutingController;->getId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final d(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/media/e;->k:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/e$c;

    iget-object v2, v1, Landroidx/mediarouter/media/e$c;->f:Ljava/lang/String;

    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a

    return-object v1

    :cond_25
    const/4 p1, 0x0

    return-object p1
.end method

.method public final e(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/e;->q:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-instance v0, Landroidx/mediarouter/media/e$d;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroidx/mediarouter/media/e$d;-><init>(Ljava/lang/String;Landroidx/mediarouter/media/e$c;)V

    return-object v0
.end method

.method public final f(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/p$e;
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/e;->q:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Landroidx/mediarouter/media/e;->k:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/e$c;

    iget-object v3, v2, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    invoke-virtual {v3}, Landroid/media/MediaRouter2$RoutingController;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_12

    new-instance p1, Landroidx/mediarouter/media/e$d;

    invoke-direct {p1, v0, v2}, Landroidx/mediarouter/media/e$d;-><init>(Ljava/lang/String;Landroidx/mediarouter/media/e$c;)V

    return-object p1

    :cond_30
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not find the matching GroupRouteController. routeId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", routeGroupId="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MR2Provider"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Landroidx/mediarouter/media/e$d;

    const/4 p2, 0x0

    invoke-direct {p1, v0, p2}, Landroidx/mediarouter/media/e$d;-><init>(Ljava/lang/String;Landroidx/mediarouter/media/e$c;)V

    return-object p1
.end method

.method public final g(Landroidx/mediarouter/media/o;)V
    .registers 11

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    const/4 v2, 0x0

    goto :goto_9

    :cond_7
    iget v2, v0, Landroidx/mediarouter/media/w$d;->x:I

    :goto_9
    iget-object v3, p0, Landroidx/mediarouter/media/e;->n:Landroidx/mediarouter/media/e$b;

    iget-object v4, p0, Landroidx/mediarouter/media/e;->m:Landroidx/mediarouter/media/e$f;

    iget-object v5, p0, Landroidx/mediarouter/media/e;->l:Landroidx/mediarouter/media/e$e;

    if-lez v2, :cond_c3

    if-nez v0, :cond_15

    :goto_13
    const/4 v0, 0x0

    goto :goto_1c

    :cond_15
    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->n:Landroidx/mediarouter/media/n0;

    if-nez v0, :cond_1a

    goto :goto_13

    :cond_1a
    iget-boolean v0, v0, Landroidx/mediarouter/media/n0;->b:Z

    :goto_1c
    if-nez p1, :cond_25

    new-instance p1, Landroidx/mediarouter/media/o;

    sget-object v2, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    invoke-direct {p1, v2, v1}, Landroidx/mediarouter/media/o;-><init>(Landroidx/mediarouter/media/v;Z)V

    :cond_25
    invoke-virtual {p1}, Landroidx/mediarouter/media/o;->a()V

    iget-object v2, p1, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v2}, Landroidx/mediarouter/media/v;->a()V

    iget-object v2, v2, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    const-string v6, "android.media.intent.category.LIVE_AUDIO"

    if-eqz v0, :cond_3d

    invoke-interface {v2, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_40

    :cond_3d
    invoke-interface {v2, v6}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_40
    :goto_40
    new-instance v0, Landroidx/mediarouter/media/v$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v2}, Landroidx/mediarouter/media/v$a;->a(Ljava/util/Collection;)V

    invoke-virtual {v0}, Landroidx/mediarouter/media/v$a;->c()Landroidx/mediarouter/media/v;

    move-result-object v0

    invoke-virtual {p1}, Landroidx/mediarouter/media/o;->b()Z

    move-result p1

    if-eqz v0, :cond_bb

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iget-object v6, v0, Landroidx/mediarouter/media/v;->a:Landroid/os/Bundle;

    const-string v7, "selector"

    invoke-virtual {v2, v7, v6}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const-string v6, "activeScan"

    invoke-virtual {v2, v6, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object p1, p0, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {v0}, Landroidx/mediarouter/media/v;->a()V

    iget-object v7, v0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    const/4 v8, 0x0

    invoke-interface {v7, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_82

    new-instance v0, Landroid/media/RouteDiscoveryPreference$Builder;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Landroid/media/RouteDiscoveryPreference$Builder;

    invoke-direct {v2, v0, v1}, Landroid/media/RouteDiscoveryPreference$Builder;-><init>(Ljava/util/List;Z)V

    invoke-virtual {v2}, Landroid/media/RouteDiscoveryPreference$Builder;->build()Landroid/media/RouteDiscoveryPreference;

    move-result-object v0

    goto :goto_ab

    :cond_82
    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0}, Landroidx/mediarouter/media/v;->a()V

    iget-object v0, v0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-static {v0}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object v0

    new-instance v2, Landroidx/mediarouter/media/e0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v0, v2}, Lj$/util/stream/Stream;->map(Ljava/util/function/Function;)Lj$/util/stream/Stream;

    move-result-object v0

    invoke-static {}, Lj$/util/stream/Collectors;->toList()Lj$/util/stream/Collector;

    move-result-object v2

    invoke-interface {v0, v2}, Lj$/util/stream/Stream;->collect(Lj$/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    new-instance v2, Landroid/media/RouteDiscoveryPreference$Builder;

    invoke-direct {v2, v0, v1}, Landroid/media/RouteDiscoveryPreference$Builder;-><init>(Ljava/util/List;Z)V

    invoke-virtual {v2}, Landroid/media/RouteDiscoveryPreference$Builder;->build()Landroid/media/RouteDiscoveryPreference;

    move-result-object v0

    :goto_ab
    iget-object v1, p0, Landroidx/mediarouter/media/e;->o:Landroidx/mediarouter/media/a;

    invoke-virtual {p1, v1, v5, v0}, Landroid/media/MediaRouter2;->registerRouteCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$RouteCallback;Landroid/media/RouteDiscoveryPreference;)V

    iget-object p1, p0, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {p1, v1, v4}, Landroid/media/MediaRouter2;->registerTransferCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$TransferCallback;)V

    iget-object p1, p0, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {p1, v1, v3}, Landroid/media/MediaRouter2;->registerControllerCallback(Ljava/util/concurrent/Executor;Landroid/media/MediaRouter2$ControllerCallback;)V

    return-void

    :cond_bb
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "selector must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c3
    iget-object p1, p0, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {p1, v5}, Landroid/media/MediaRouter2;->unregisterRouteCallback(Landroid/media/MediaRouter2$RouteCallback;)V

    iget-object p1, p0, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {p1, v4}, Landroid/media/MediaRouter2;->unregisterTransferCallback(Landroid/media/MediaRouter2$TransferCallback;)V

    iget-object p1, p0, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {p1, v3}, Landroid/media/MediaRouter2;->unregisterControllerCallback(Landroid/media/MediaRouter2$ControllerCallback;)V

    return-void
.end method

.method public final k(Ljava/lang/String;)Landroid/media/MediaRoute2Info;
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    iget-object v1, p0, Landroidx/mediarouter/media/e;->p:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Landroidx/appcompat/widget/q;->c(Ljava/lang/Object;)Landroid/media/MediaRoute2Info;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    return-object v2

    :cond_23
    return-object v0
.end method

.method public final m()V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {v0}, Landroid/media/MediaRouter2;->getRoutes()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Lj$/util/stream/Stream;->distinct()Lj$/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/media/b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-interface {v0, v1}, Lj$/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Lj$/util/stream/Stream;

    move-result-object v0

    invoke-static {}, Lj$/util/stream/Collectors;->toList()Lj$/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Lj$/util/stream/Stream;->collect(Lj$/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iget-object v1, p0, Landroidx/mediarouter/media/e;->p:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    return-void

    :cond_2a
    iput-object v0, p0, Landroidx/mediarouter/media/e;->p:Ljava/util/List;

    iget-object v0, p0, Landroidx/mediarouter/media/e;->q:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    iget-object v1, p0, Landroidx/mediarouter/media/e;->p:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_37
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_74

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Landroidx/appcompat/widget/q;->c(Ljava/lang/Object;)Landroid/media/MediaRoute2Info;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaRoute2Info;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    if-eqz v3, :cond_60

    const-string v4, "androidx.mediarouter.media.KEY_ORIGINAL_ROUTE_ID"

    invoke-virtual {v3, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_54

    goto :goto_60

    :cond_54
    invoke-virtual {v2}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_37

    :cond_60
    :goto_60
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Cannot find the original route Id. route="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MR2Provider"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_37

    :cond_74
    iget-object v0, p0, Landroidx/mediarouter/media/e;->p:Ljava/util/List;

    invoke-static {v0}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/media/c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-interface {v0, v1}, Lj$/util/stream/Stream;->map(Ljava/util/function/Function;)Lj$/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/media/d;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-interface {v0, v1}, Lj$/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Lj$/util/stream/Stream;

    move-result-object v0

    invoke-static {}, Lj$/util/stream/Collectors;->toList()Lj$/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Lj$/util/stream/Stream;->collect(Lj$/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_dd

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_d3

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/n;

    if-eqz v1, :cond_cb

    if-nez v2, :cond_b9

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    goto :goto_bf

    :cond_b9
    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c3

    :goto_bf
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a3

    :cond_c3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "route descriptor already added"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_cb
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "route must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d3
    new-instance v0, Landroidx/mediarouter/media/r;

    const/4 v1, 0x1

    invoke-direct {v0, v2, v1}, Landroidx/mediarouter/media/r;-><init>(Ljava/util/List;Z)V

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/p;->h(Landroidx/mediarouter/media/r;)V

    return-void

    :cond_dd
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "routes must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final n(Landroid/media/MediaRouter2$RoutingController;)V
    .registers 16

    iget-object v0, p0, Landroidx/mediarouter/media/e;->k:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroidx/mediarouter/media/e$c;

    const-string v2, "MR2Provider"

    if-nez v1, :cond_1f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setDynamicRouteDescriptors: No matching routeController found. routingController="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1f
    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getSelectedRoutes()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Landroidx/mediarouter/media/g0;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getSelectedRoutes()Ljava/util/List;

    move-result-object v0

    const/4 v4, 0x0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Landroidx/appcompat/widget/q;->c(Ljava/lang/Object;)Landroid/media/MediaRoute2Info;

    move-result-object v0

    invoke-static {v0}, Landroidx/mediarouter/media/g0;->c(Landroid/media/MediaRoute2Info;)Landroidx/mediarouter/media/n;

    move-result-object v4

    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getControlHints()Landroid/os/Bundle;

    move-result-object v0

    iget-object v5, p0, Landroidx/mediarouter/media/p;->a:Landroid/content/Context;

    const v6, 0x7f130352

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v0, :cond_6a

    :try_start_48
    const-string v7, "androidx.mediarouter.media.KEY_SESSION_NAME"

    invoke-virtual {v0, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_55

    move-object v5, v7

    :cond_55
    const-string v7, "androidx.mediarouter.media.KEY_GROUP_ROUTE"

    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_6a

    new-instance v7, Landroidx/mediarouter/media/n;

    invoke-direct {v7, v0}, Landroidx/mediarouter/media/n;-><init>(Landroid/os/Bundle;)V
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_62} :catch_64

    move-object v6, v7

    goto :goto_6a

    :catch_64
    move-exception v0

    const-string v7, "Exception while unparceling control hints."

    invoke-static {v2, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6a
    :goto_6a
    const/4 v0, 0x1

    if-nez v6, :cond_f4

    new-instance v6, Landroidx/mediarouter/media/n$a;

    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7, v5}, Landroidx/mediarouter/media/n$a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x2

    const-string v7, "connectionState"

    iget-object v8, v6, Landroidx/mediarouter/media/n$a;->a:Landroid/os/Bundle;

    invoke-virtual {v8, v7, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v5, "playbackType"

    invoke-virtual {v8, v5, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getVolume()I

    move-result v5

    const-string v7, "volume"

    invoke-virtual {v8, v7, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getVolumeMax()I

    move-result v5

    const-string v7, "volumeMax"

    invoke-virtual {v8, v7, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getVolumeHandling()I

    move-result v5

    const-string v7, "volumeHandling"

    invoke-virtual {v8, v7, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v4}, Landroidx/mediarouter/media/n;->a()V

    iget-object v4, v4, Landroidx/mediarouter/media/n;->c:Ljava/util/List;

    check-cast v4, Ljava/util/List;

    invoke-virtual {v6, v4}, Landroidx/mediarouter/media/n$a;->a(Ljava/util/List;)V

    if-eqz v3, :cond_ec

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_e7

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_b4
    :goto_b4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_df

    iget-object v7, v6, Landroidx/mediarouter/media/n$a;->b:Ljava/util/ArrayList;

    if-nez v7, :cond_d1

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v6, Landroidx/mediarouter/media/n$a;->b:Ljava/util/ArrayList;

    :cond_d1
    iget-object v7, v6, Landroidx/mediarouter/media/n$a;->b:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b4

    iget-object v7, v6, Landroidx/mediarouter/media/n$a;->b:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b4

    :cond_df
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "groupMemberId must not be empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_e7
    invoke-virtual {v6}, Landroidx/mediarouter/media/n$a;->b()Landroidx/mediarouter/media/n;

    move-result-object v6

    goto :goto_f4

    :cond_ec
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "groupMemberIds must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_f4
    :goto_f4
    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getSelectableRoutes()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Landroidx/mediarouter/media/g0;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getDeselectableRoutes()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Landroidx/mediarouter/media/g0;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iget-object v5, p0, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    if-nez v5, :cond_10e

    const-string p1, "setDynamicRouteDescriptors: providerDescriptor is not set."

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_10e
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v5, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_14e

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_121
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Landroidx/mediarouter/media/n;

    invoke-virtual {v9}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13b

    const/4 v8, 0x3

    const/4 v10, 0x3

    goto :goto_13c

    :cond_13b
    const/4 v10, 0x1

    :goto_13c
    invoke-interface {v4, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    invoke-interface {p1, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    new-instance v8, Landroidx/mediarouter/media/p$b$b;

    const/4 v13, 0x1

    invoke-direct/range {v8 .. v13}, Landroidx/mediarouter/media/p$b$b;-><init>(Landroidx/mediarouter/media/n;IZZZ)V

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_121

    :cond_14e
    invoke-virtual {v1, v6, v2}, Landroidx/mediarouter/media/p$b;->m(Landroidx/mediarouter/media/n;Ljava/util/ArrayList;)V

    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/e;->k(Ljava/lang/String;)Landroid/media/MediaRoute2Info;

    move-result-object v0

    if-nez v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "transferTo: Specified route not found. routeId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MR2Provider"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1a
    iget-object p1, p0, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {p1, v0}, Landroid/media/MediaRouter2;->transferTo(Landroid/media/MediaRoute2Info;)V

    return-void
.end method

###### Class androidx.mediarouter.media.e.a (androidx.mediarouter.media.e$a)
.class public abstract Landroidx/mediarouter/media/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

###### Class androidx.mediarouter.media.e.b (androidx.mediarouter.media.e$b)
.class public final Landroidx/mediarouter/media/e$b;
.super Landroid/media/MediaRouter2$ControllerCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/e;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/e;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/e$b;->a:Landroidx/mediarouter/media/e;

    invoke-direct {p0}, Landroid/media/MediaRouter2$ControllerCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onControllerUpdated(Landroid/media/MediaRouter2$RoutingController;)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/e$b;->a:Landroidx/mediarouter/media/e;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/e;->n(Landroid/media/MediaRouter2$RoutingController;)V

    return-void
.end method

###### Class androidx.mediarouter.media.e.c (androidx.mediarouter.media.e$c)
.class public final Landroidx/mediarouter/media/e$c;
.super Landroidx/mediarouter/media/p$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/mediarouter/media/e$c$a;
    }
.end annotation


# instance fields
.field public final f:Ljava/lang/String;

.field public final g:Landroid/media/MediaRouter2$RoutingController;

.field public final h:Landroid/os/Messenger;

.field public final i:Landroid/os/Messenger;

.field public final j:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/mediarouter/media/w$c;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Landroid/os/Handler;

.field public final l:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final m:Landroidx/mediarouter/media/f;

.field public n:I

.field public final synthetic o:Landroidx/mediarouter/media/e;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/e;Landroid/media/MediaRouter2$RoutingController;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Landroidx/mediarouter/media/e$c;->o:Landroidx/mediarouter/media/e;

    invoke-direct {p0}, Landroidx/mediarouter/media/p$b;-><init>()V

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/e$c;->j:Landroid/util/SparseArray;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Landroidx/mediarouter/media/e$c;->l:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance p1, Landroidx/mediarouter/media/f;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Landroidx/mediarouter/media/f;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Landroidx/mediarouter/media/e$c;->m:Landroidx/mediarouter/media/f;

    const/4 p1, -0x1

    iput p1, p0, Landroidx/mediarouter/media/e$c;->n:I

    iput-object p2, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    iput-object p3, p0, Landroidx/mediarouter/media/e$c;->f:Ljava/lang/String;

    invoke-static {p2}, Landroidx/mediarouter/media/e;->j(Landroid/media/MediaRouter2$RoutingController;)Landroid/os/Messenger;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/media/e$c;->h:Landroid/os/Messenger;

    if-nez p1, :cond_2d

    const/4 p1, 0x0

    goto :goto_37

    :cond_2d
    new-instance p1, Landroid/os/Messenger;

    new-instance p2, Landroidx/mediarouter/media/e$c$a;

    invoke-direct {p2, p0}, Landroidx/mediarouter/media/e$c$a;-><init>(Landroidx/mediarouter/media/e$c;)V

    invoke-direct {p1, p2}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    :goto_37
    iput-object p1, p0, Landroidx/mediarouter/media/e$c;->i:Landroid/os/Messenger;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Landroidx/mediarouter/media/e$c;->k:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final d(Landroid/content/Intent;Landroidx/mediarouter/media/w$c;)Z
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Landroid/media/MediaRouter2$RoutingController;->isReleased()Z

    move-result v0

    if-nez v0, :cond_3b

    iget-object v0, p0, Landroidx/mediarouter/media/e$c;->h:Landroid/os/Messenger;

    if-nez v0, :cond_f

    goto :goto_3b

    :cond_f
    iget-object v1, p0, Landroidx/mediarouter/media/e$c;->l:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v1

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v2

    const/16 v3, 0x9

    iput v3, v2, Landroid/os/Message;->what:I

    iput v1, v2, Landroid/os/Message;->arg1:I

    iput-object p1, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Landroidx/mediarouter/media/e$c;->i:Landroid/os/Messenger;

    iput-object p1, v2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    :try_start_25
    invoke-virtual {v0, v2}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    if-eqz p2, :cond_32

    iget-object p1, p0, Landroidx/mediarouter/media/e$c;->j:Landroid/util/SparseArray;

    invoke-virtual {p1, v1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_2f
    .catch Landroid/os/DeadObjectException; {:try_start_25 .. :try_end_2f} :catch_3b
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_2f} :catch_30

    goto :goto_32

    :catch_30
    move-exception p1

    goto :goto_34

    :cond_32
    :goto_32
    const/4 p1, 0x1

    return p1

    :goto_34
    const-string p2, "MR2Provider"

    const-string v0, "Could not send control request to service."

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_3b
    :cond_3b
    :goto_3b
    const/4 p1, 0x0

    return p1
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    invoke-virtual {v0}, Landroid/media/MediaRouter2$RoutingController;->release()V

    return-void
.end method

.method public final g(I)V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p1}, Landroid/media/MediaRouter2$RoutingController;->setVolume(I)V

    iput p1, p0, Landroidx/mediarouter/media/e$c;->n:I

    iget-object p1, p0, Landroidx/mediarouter/media/e$c;->k:Landroid/os/Handler;

    iget-object v0, p0, Landroidx/mediarouter/media/e$c;->m:Landroidx/mediarouter/media/f;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final j(I)V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget v1, p0, Landroidx/mediarouter/media/e$c;->n:I

    if-gez v1, :cond_d

    invoke-virtual {v0}, Landroid/media/MediaRouter2$RoutingController;->getVolume()I

    move-result v1

    :cond_d
    add-int/2addr v1, p1

    iget-object p1, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    invoke-virtual {p1}, Landroid/media/MediaRouter2$RoutingController;->getVolumeMax()I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Landroidx/mediarouter/media/e$c;->n:I

    iget-object v0, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    invoke-virtual {v0, p1}, Landroid/media/MediaRouter2$RoutingController;->setVolume(I)V

    iget-object p1, p0, Landroidx/mediarouter/media/e$c;->k:Landroid/os/Handler;

    iget-object v0, p0, Landroidx/mediarouter/media/e$c;->m:Landroidx/mediarouter/media/f;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final n(Ljava/lang/String;)V
    .registers 4

    const-string v0, "MR2Provider"

    if-eqz p1, :cond_23

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_23

    :cond_b
    iget-object v1, p0, Landroidx/mediarouter/media/e$c;->o:Landroidx/mediarouter/media/e;

    invoke-virtual {v1, p1}, Landroidx/mediarouter/media/e;->k(Ljava/lang/String;)Landroid/media/MediaRoute2Info;

    move-result-object v1

    if-nez v1, :cond_1d

    const-string v1, "onAddMemberRoute: Specified route not found. routeId="

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1d
    iget-object p1, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    invoke-virtual {p1, v1}, Landroid/media/MediaRouter2$RoutingController;->selectRoute(Landroid/media/MediaRoute2Info;)V

    return-void

    :cond_23
    :goto_23
    const-string p1, "onAddMemberRoute: Ignoring null or empty routeId."

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .registers 4

    const-string v0, "MR2Provider"

    if-eqz p1, :cond_23

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_23

    :cond_b
    iget-object v1, p0, Landroidx/mediarouter/media/e$c;->o:Landroidx/mediarouter/media/e;

    invoke-virtual {v1, p1}, Landroidx/mediarouter/media/e;->k(Ljava/lang/String;)Landroid/media/MediaRoute2Info;

    move-result-object v1

    if-nez v1, :cond_1d

    const-string v1, "onRemoveMemberRoute: Specified route not found. routeId="

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1d
    iget-object p1, p0, Landroidx/mediarouter/media/e$c;->g:Landroid/media/MediaRouter2$RoutingController;

    invoke-virtual {p1, v1}, Landroid/media/MediaRouter2$RoutingController;->deselectRoute(Landroid/media/MediaRoute2Info;)V

    return-void

    :cond_23
    :goto_23
    const-string p1, "onRemoveMemberRoute: Ignoring null or empty routeId."

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final p(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "MR2Provider"

    if-eqz p1, :cond_32

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_32

    :cond_b
    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object v1, p0, Landroidx/mediarouter/media/e$c;->o:Landroidx/mediarouter/media/e;

    invoke-virtual {v1, p1}, Landroidx/mediarouter/media/e;->k(Ljava/lang/String;)Landroid/media/MediaRoute2Info;

    move-result-object v2

    if-nez v2, :cond_2c

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onUpdateMemberRoutes: Specified route not found. routeId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2c
    iget-object p1, v1, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {p1, v2}, Landroid/media/MediaRouter2;->transferTo(Landroid/media/MediaRoute2Info;)V

    return-void

    :cond_32
    :goto_32
    const-string p1, "onUpdateMemberRoutes: Ignoring null or empty routeIds."

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

###### Class androidx.mediarouter.media.e.c.a (androidx.mediarouter.media.e$c$a)
.class public final Landroidx/mediarouter/media/e$c$a;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/e$c;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/e$c;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/e$c$a;->a:Landroidx/mediarouter/media/e$c;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 7

    iget v0, p1, Landroid/os/Message;->what:I

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v3, p0, Landroidx/mediarouter/media/e$c$a;->a:Landroidx/mediarouter/media/e$c;

    iget-object v4, v3, Landroidx/mediarouter/media/e$c;->j:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/mediarouter/media/w$c;

    if-nez v4, :cond_1e

    const-string p1, "MR2Provider"

    const-string v0, "Pending callback not found for control request."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1e
    iget-object v3, v3, Landroidx/mediarouter/media/e$c;->j:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->remove(I)V

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3a

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2a

    return-void

    :cond_2a
    if-nez p1, :cond_2e

    const/4 p1, 0x0

    goto :goto_34

    :cond_2e
    const-string v0, "error"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_34
    check-cast v2, Landroid/os/Bundle;

    invoke-virtual {v4, v2, p1}, Landroidx/mediarouter/media/w$c;->a(Landroid/os/Bundle;Ljava/lang/String;)V

    return-void

    :cond_3a
    check-cast v2, Landroid/os/Bundle;

    invoke-virtual {v4, v2}, Landroidx/mediarouter/media/w$c;->b(Landroid/os/Bundle;)V

    return-void
.end method

###### Class androidx.mediarouter.media.e.d (androidx.mediarouter.media.e$d)
.class public final Landroidx/mediarouter/media/e$d;
.super Landroidx/mediarouter/media/p$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Landroidx/mediarouter/media/e$c;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroidx/mediarouter/media/e$c;)V
    .registers 3

    invoke-direct {p0}, Landroidx/mediarouter/media/p$e;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/e$d;->a:Ljava/lang/String;

    iput-object p2, p0, Landroidx/mediarouter/media/e$d;->b:Landroidx/mediarouter/media/e$c;

    return-void
.end method


# virtual methods
.method public final g(I)V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/e$d;->a:Ljava/lang/String;

    if-eqz v0, :cond_3c

    iget-object v1, p0, Landroidx/mediarouter/media/e$d;->b:Landroidx/mediarouter/media/e$c;

    if-nez v1, :cond_9

    goto :goto_3c

    :cond_9
    iget-object v2, v1, Landroidx/mediarouter/media/e$c;->l:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v3

    const/4 v4, 0x7

    iput v4, v3, Landroid/os/Message;->what:I

    iput v2, v3, Landroid/os/Message;->arg1:I

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v4, "volume"

    invoke-virtual {v2, v4, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "routeId"

    invoke-virtual {v2, p1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, v1, Landroidx/mediarouter/media/e$c;->i:Landroid/os/Messenger;

    iput-object p1, v3, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    :try_start_2e
    iget-object p1, v1, Landroidx/mediarouter/media/e$c;->h:Landroid/os/Messenger;

    invoke-virtual {p1, v3}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_33
    .catch Landroid/os/DeadObjectException; {:try_start_2e .. :try_end_33} :catch_3c
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_33} :catch_34

    return-void

    :catch_34
    move-exception p1

    const-string v0, "MR2Provider"

    const-string v1, "Could not send control request to service."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_3c
    :cond_3c
    :goto_3c
    return-void
.end method

.method public final j(I)V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/e$d;->a:Ljava/lang/String;

    if-eqz v0, :cond_3d

    iget-object v1, p0, Landroidx/mediarouter/media/e$d;->b:Landroidx/mediarouter/media/e$c;

    if-nez v1, :cond_9

    goto :goto_3d

    :cond_9
    iget-object v2, v1, Landroidx/mediarouter/media/e$c;->l:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v3

    const/16 v4, 0x8

    iput v4, v3, Landroid/os/Message;->what:I

    iput v2, v3, Landroid/os/Message;->arg1:I

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v4, "volume"

    invoke-virtual {v2, v4, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "routeId"

    invoke-virtual {v2, p1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, v1, Landroidx/mediarouter/media/e$c;->i:Landroid/os/Messenger;

    iput-object p1, v3, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    :try_start_2f
    iget-object p1, v1, Landroidx/mediarouter/media/e$c;->h:Landroid/os/Messenger;

    invoke-virtual {p1, v3}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_34
    .catch Landroid/os/DeadObjectException; {:try_start_2f .. :try_end_34} :catch_3d
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_34} :catch_35

    return-void

    :catch_35
    move-exception p1

    const-string v0, "MR2Provider"

    const-string v1, "Could not send control request to service."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_3d
    :cond_3d
    :goto_3d
    return-void
.end method

###### Class androidx.mediarouter.media.e.C0030e (androidx.mediarouter.media.e$e)
.class public final Landroidx/mediarouter/media/e$e;
.super Landroid/media/MediaRouter2$RouteCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/e;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/e;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/e$e;->a:Landroidx/mediarouter/media/e;

    invoke-direct {p0}, Landroid/media/MediaRouter2$RouteCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onRoutesAdded(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/MediaRoute2Info;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Landroidx/mediarouter/media/e$e;->a:Landroidx/mediarouter/media/e;

    invoke-virtual {p1}, Landroidx/mediarouter/media/e;->m()V

    return-void
.end method

.method public final onRoutesChanged(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/MediaRoute2Info;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Landroidx/mediarouter/media/e$e;->a:Landroidx/mediarouter/media/e;

    invoke-virtual {p1}, Landroidx/mediarouter/media/e;->m()V

    return-void
.end method

.method public final onRoutesRemoved(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/MediaRoute2Info;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Landroidx/mediarouter/media/e$e;->a:Landroidx/mediarouter/media/e;

    invoke-virtual {p1}, Landroidx/mediarouter/media/e;->m()V

    return-void
.end method

###### Class androidx.mediarouter.media.e.f (androidx.mediarouter.media.e$f)
.class public final Landroidx/mediarouter/media/e$f;
.super Landroid/media/MediaRouter2$TransferCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/e;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/e;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    invoke-direct {p0}, Landroid/media/MediaRouter2$TransferCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onStop(Landroid/media/MediaRouter2$RoutingController;)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    iget-object v0, v0, Landroidx/mediarouter/media/e;->k:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/p$e;

    if-eqz v0, :cond_2d

    iget-object p1, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    iget-object p1, p1, Landroidx/mediarouter/media/e;->j:Landroidx/mediarouter/media/w$d$e;

    iget-object p1, p1, Landroidx/mediarouter/media/w$d$e;->a:Landroidx/mediarouter/media/w$d;

    iget-object v1, p1, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    if-ne v0, v1, :cond_25

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$d;->c()Landroidx/mediarouter/media/w$g;

    move-result-object v0

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$d;->e()Landroidx/mediarouter/media/w$g;

    move-result-object v1

    if-eq v1, v0, :cond_2c

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Landroidx/mediarouter/media/w$d;->i(Landroidx/mediarouter/media/w$g;I)V

    return-void

    :cond_25
    sget-boolean p1, Landroidx/mediarouter/media/w;->c:Z

    if-eqz p1, :cond_2c

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_2c
    return-void

    :cond_2d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onStop: No matching routeController found. routingController="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MR2Provider"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onTransfer(Landroid/media/MediaRouter2$RoutingController;Landroid/media/MediaRouter2$RoutingController;)V
    .registers 11

    iget-object v0, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    iget-object v0, v0, Landroidx/mediarouter/media/e;->k:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    iget-object p1, p1, Landroidx/mediarouter/media/e;->i:Landroid/media/MediaRouter2;

    invoke-virtual {p1}, Landroid/media/MediaRouter2;->getSystemController()Landroid/media/MediaRouter2$RoutingController;

    move-result-object p1

    const/4 v0, 0x3

    if-ne p2, p1, :cond_26

    iget-object p1, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    iget-object p1, p1, Landroidx/mediarouter/media/e;->j:Landroidx/mediarouter/media/w$d$e;

    iget-object p1, p1, Landroidx/mediarouter/media/w$d$e;->a:Landroidx/mediarouter/media/w$d;

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$d;->c()Landroidx/mediarouter/media/w$g;

    move-result-object p2

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$d;->e()Landroidx/mediarouter/media/w$g;

    move-result-object v1

    if-eq v1, p2, :cond_25

    invoke-virtual {p1, p2, v0}, Landroidx/mediarouter/media/w$d;->i(Landroidx/mediarouter/media/w$g;I)V

    :cond_25
    return-void

    :cond_26
    invoke-virtual {p2}, Landroid/media/MediaRouter2$RoutingController;->getSelectedRoutes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_38

    const-string p1, "MR2Provider"

    const-string p2, "Selected routes are empty. This shouldn\'t happen."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_38
    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Landroidx/appcompat/widget/q;->c(Ljava/lang/Object;)Landroid/media/MediaRoute2Info;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaRoute2Info;->getId()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Landroidx/mediarouter/media/e$c;

    iget-object v3, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    invoke-direct {v2, v3, p2, p1}, Landroidx/mediarouter/media/e$c;-><init>(Landroidx/mediarouter/media/e;Landroid/media/MediaRouter2$RoutingController;Ljava/lang/String;)V

    iget-object v3, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    iget-object v3, v3, Landroidx/mediarouter/media/e;->k:Landroid/util/ArrayMap;

    invoke-virtual {v3, p2, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    iget-object v2, v2, Landroidx/mediarouter/media/e;->j:Landroidx/mediarouter/media/w$d$e;

    iget-object v2, v2, Landroidx/mediarouter/media/w$d$e;->a:Landroidx/mediarouter/media/w$d;

    iget-object v3, v2, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    :cond_5f
    :goto_5f
    if-ge v1, v4, :cond_7b

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v1, v1, 0x1

    check-cast v5, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v5}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v6

    iget-object v7, v2, Landroidx/mediarouter/media/w$d;->c:Landroidx/mediarouter/media/e;

    if-eq v6, v7, :cond_72

    goto :goto_5f

    :cond_72
    iget-object v6, v5, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-static {p1, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5f

    goto :goto_7c

    :cond_7b
    const/4 v5, 0x0

    :goto_7c
    if-nez v5, :cond_92

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSelectRoute: The target RouteInfo is not found for descriptorId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MediaRouter"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_95

    :cond_92
    invoke-virtual {v2, v5, v0}, Landroidx/mediarouter/media/w$d;->i(Landroidx/mediarouter/media/w$g;I)V

    :goto_95
    iget-object p1, p0, Landroidx/mediarouter/media/e$f;->a:Landroidx/mediarouter/media/e;

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/e;->n(Landroid/media/MediaRouter2$RoutingController;)V

    return-void
.end method

.method public final onTransferFailure(Landroid/media/MediaRoute2Info;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Transfer failed. requestedRoute="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MR2Provider"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
