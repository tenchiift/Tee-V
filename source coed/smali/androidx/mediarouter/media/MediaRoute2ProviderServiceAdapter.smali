###### Class androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter (androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter)
.class Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;
.super Landroid/media/MediaRoute2ProviderService;


# static fields
.field public static final f:Z


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Landroidx/mediarouter/media/MediaRouteProviderService$b;

.field public final c:Lv/a;

.field public final d:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public volatile e:Landroidx/mediarouter/media/r;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "MR2ProviderService"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->f:Z

    return-void
.end method

.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService$b;)V
    .registers 3

    invoke-direct {p0}, Landroid/media/MediaRoute2ProviderService;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a:Ljava/lang/Object;

    new-instance v0, Lv/a;

    invoke-direct {v0}, Lv/a;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c:Lv/a;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->d:Landroid/util/SparseArray;

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a:Ljava/lang/Object;

    monitor-enter v0

    :cond_3
    :try_start_3
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c:Lv/a;

    invoke-virtual {v2, v1}, Lv/g;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    iput-object v1, p1, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->i:Ljava/lang/String;

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c:Lv/a;

    invoke-virtual {v2, v1, p1}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-object v1

    :catchall_1c
    move-exception p1

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw p1
.end method

.method public final attachBaseContext(Landroid/content/Context;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/media/MediaRoute2ProviderService;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public final b(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_8
    iget-object v2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c:Lv/a;

    invoke-virtual {v2}, Lv/a;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    monitor-exit v1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_41

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_17
    if-ge v2, v1, :cond_3f

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;

    iget-object v4, v3, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;

    if-eqz v4, :cond_34

    iget-object v3, v4, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->h:Lv/a;

    invoke-virtual {v3, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/p$e;

    goto :goto_3c

    :cond_34
    iget-object v3, v3, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->a:Lv/a;

    invoke-virtual {v3, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/p$e;

    :goto_3c
    if-eqz v3, :cond_17

    return-object v3

    :cond_3f
    const/4 p1, 0x0

    return-object p1

    :catchall_41
    move-exception p1

    :try_start_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_41

    throw p1
.end method

.method public final c(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c:Lv/a;

    invoke-virtual {v1, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;

    if-nez p1, :cond_f

    const/4 p1, 0x0

    goto :goto_11

    :cond_f
    iget-object p1, p1, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->b:Landroidx/mediarouter/media/p$b;

    :goto_11
    monitor-exit v0

    return-object p1

    :catchall_13
    move-exception p1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p1
.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/n;
    .registers 8

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    const/4 v1, 0x0

    if-nez v0, :cond_9

    move-object v0, v1

    goto :goto_b

    :cond_9
    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    :goto_b
    const-string v2, "MR2ProviderService"

    if-eqz v0, :cond_4d

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->e:Landroidx/mediarouter/media/r;

    if-nez v0, :cond_14

    goto :goto_4d

    :cond_14
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->e:Landroidx/mediarouter/media/r;

    iget-object v0, v0, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/n;

    invoke-virtual {v3}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1e

    return-object v3

    :cond_35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": Couldn\'t find a route : "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_4d
    :goto_4d
    const-string p1, ": no provider info"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public final e(Landroidx/mediarouter/media/MediaRouteProviderService$b$a;Landroidx/mediarouter/media/p$e;ILjava/lang/String;Ljava/lang/String;)V
    .registers 16

    const-string v0, "notifyRouteControllerAdded"

    invoke-virtual {p0, p5, v0}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->d(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/n;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    instance-of v1, p2, Landroidx/mediarouter/media/p$b;

    if-eqz v1, :cond_13

    check-cast p2, Landroidx/mediarouter/media/p$b;

    const/4 v1, 0x6

    move-object v5, p2

    const/4 v8, 0x6

    goto :goto_27

    :cond_13
    invoke-virtual {v0}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1f

    const/4 v1, 0x2

    goto :goto_20

    :cond_1f
    const/4 v1, 0x0

    :goto_20
    new-instance v2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;

    invoke-direct {v2, p5, p2}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;-><init>(Ljava/lang/String;Landroidx/mediarouter/media/p$e;)V

    move v8, v1

    move-object v5, v2

    :goto_27
    new-instance v3, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;

    const-wide/16 v6, 0x0

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;-><init>(Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;Landroidx/mediarouter/media/p$b;JILandroidx/mediarouter/media/MediaRouteProviderService$b$a;)V

    iput-object p5, v3, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->j:Ljava/lang/String;

    invoke-virtual {p0, v3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a(Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, v4, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->d:Landroid/util/SparseArray;

    invoke-virtual {p2, p3, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance p2, Landroid/media/RoutingSessionInfo$Builder;

    invoke-direct {p2, p1, p4}, Landroid/media/RoutingSessionInfo$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, p5}, Landroid/media/RoutingSessionInfo$Builder;->addSelectedRoute(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object p1

    invoke-virtual {v0}, Landroidx/mediarouter/media/n;->e()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/media/RoutingSessionInfo$Builder;->setName(Ljava/lang/CharSequence;)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object p1

    invoke-virtual {v0}, Landroidx/mediarouter/media/n;->g()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/media/RoutingSessionInfo$Builder;->setVolumeHandling(I)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object p1

    invoke-virtual {v0}, Landroidx/mediarouter/media/n;->f()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/media/RoutingSessionInfo$Builder;->setVolume(I)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object p1

    invoke-virtual {v0}, Landroidx/mediarouter/media/n;->h()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/media/RoutingSessionInfo$Builder;->setVolumeMax(I)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/RoutingSessionInfo$Builder;->build()Landroid/media/RoutingSessionInfo;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->b(Landroid/media/RoutingSessionInfo;)V

    return-void
.end method

.method public final f(ILandroid/content/Intent;Landroid/os/Messenger;Ljava/lang/String;)V
    .registers 7

    invoke-virtual {p0, p4}, Landroid/media/MediaRoute2ProviderService;->getSessionInfo(Ljava/lang/String;)Landroid/media/RoutingSessionInfo;

    move-result-object v0

    const-string v1, "MR2ProviderService"

    if-nez v0, :cond_e

    const-string p1, "onCustomCommand: Couldn\'t find a session"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_e
    invoke-virtual {p0, p4}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;

    move-result-object v0

    if-nez v0, :cond_1f

    const-string p2, "onControlRequest: Couldn\'t find a controller"

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    int-to-long p1, p1

    const/4 p3, 0x3

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_1f
    new-instance v1, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;

    invoke-direct {v1, p1, p2, p3, p4}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;-><init>(ILandroid/content/Intent;Landroid/os/Messenger;Ljava/lang/String;)V

    invoke-virtual {v0, p2, v1}, Landroidx/mediarouter/media/p$e;->d(Landroid/content/Intent;Landroidx/mediarouter/media/w$c;)Z

    return-void
.end method

.method public final g(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/mediarouter/media/p$b;",
            "Landroidx/mediarouter/media/n;",
            "Ljava/util/Collection<",
            "Landroidx/mediarouter/media/p$b$b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c:Lv/a;

    invoke-virtual {v1}, Lv/a;->entrySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Lv/a$a;

    invoke-virtual {v1}, Lv/a$a;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    move-object v2, v1

    check-cast v2, Lv/a$d;

    invoke-virtual {v2}, Lv/a$d;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-virtual {v2}, Lv/a$d;->next()Ljava/lang/Object;

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;

    iget-object v3, v2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->b:Landroidx/mediarouter/media/p$b;

    if-ne v3, p1, :cond_f

    monitor-exit v0

    goto :goto_2d

    :catchall_29
    move-exception p1

    goto :goto_3b

    :cond_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_29

    const/4 v2, 0x0

    :goto_2d
    if-nez v2, :cond_37

    const-string p1, "MR2ProviderService"

    const-string p2, "setDynamicRouteDescriptor: Ignoring unknown controller"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_37
    invoke-virtual {v2, p2, p3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->d(Landroidx/mediarouter/media/n;Ljava/util/Collection;)V

    return-void

    :goto_3b
    :try_start_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_29

    throw p1
.end method

.method public final h(Landroidx/mediarouter/media/r;)V
    .registers 6

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->e:Landroidx/mediarouter/media/r;

    if-nez p1, :cond_7

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_b

    :cond_7
    iget-object p1, p1, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    :goto_b
    invoke-static {p1}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object p1

    new-instance v0, Landroidx/mediarouter/media/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1, v0}, Lj$/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Lj$/util/stream/Stream;

    move-result-object p1

    new-instance v0, Landroidx/mediarouter/media/h;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Landroidx/mediarouter/media/i;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Landroidx/mediarouter/media/j;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, v1, v2}, Lj$/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/BinaryOperator;)Lj$/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Lj$/util/stream/Stream;->collect(Lj$/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_34
    iget-object v1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c:Lv/a;

    invoke-virtual {v1}, Lv/a;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-static {v1}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroidx/mediarouter/media/m;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v1, v2}, Lj$/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Lj$/util/stream/Stream;

    move-result-object v1

    invoke-static {}, Lj$/util/stream/Collectors;->toList()Lj$/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Lj$/util/stream/Stream;->collect(Lj$/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    monitor-exit v0
    :try_end_52
    .catchall {:try_start_34 .. :try_end_52} :catchall_a3

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_56
    :goto_56
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;

    iget-object v2, v1, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->b:Landroidx/mediarouter/media/p$b;

    check-cast v2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;

    iget-object v3, v2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->f:Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_56

    iget-object v2, v2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->f:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/n;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->d(Landroidx/mediarouter/media/n;Ljava/util/Collection;)V

    goto :goto_56

    :cond_7b
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-static {p1}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object p1

    new-instance v0, Landroidx/mediarouter/media/k;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1, v0}, Lj$/util/stream/Stream;->map(Ljava/util/function/Function;)Lj$/util/stream/Stream;

    move-result-object p1

    new-instance v0, Landroidx/mediarouter/media/l;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1, v0}, Lj$/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Lj$/util/stream/Stream;

    move-result-object p1

    invoke-static {}, Lj$/util/stream/Collectors;->toList()Lj$/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Lj$/util/stream/Stream;->collect(Lj$/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {p0, p1}, Landroid/media/MediaRoute2ProviderService;->notifyRoutes(Ljava/util/Collection;)V

    return-void

    :catchall_a3
    move-exception p1

    :try_start_a4
    monitor-exit v0
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_a3

    throw p1
.end method

.method public final onCreateSession(JLjava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 18

    move-object/from16 v7, p4

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    const/4 v8, 0x0

    if-nez v0, :cond_b

    move-object v0, v8

    goto :goto_d

    :cond_b
    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    :goto_d
    const-string v2, "onCreateSession"

    invoke-virtual {p0, v7, v2}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->d(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/n;

    move-result-object v9

    const/4 v2, 0x3

    if-nez v9, :cond_1a

    invoke-virtual {p0, p1, p2, v2}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_1a
    iget-object v5, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->e:Landroidx/mediarouter/media/r;

    iget-boolean v5, v5, Landroidx/mediarouter/media/r;->b:Z

    const-string v6, "MR2ProviderService"

    const/4 v10, 0x1

    if-eqz v5, :cond_36

    invoke-virtual {v0, v7}, Landroidx/mediarouter/media/p;->d(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;

    move-result-object v0

    if-nez v0, :cond_32

    const-string v0, "onCreateSession: Couldn\'t create a dynamic controller"

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1, p2, v10}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_32
    const/4 v2, 0x7

    move-object v2, v0

    const/4 v5, 0x7

    goto :goto_59

    :cond_36
    invoke-virtual {v0, v7}, Landroidx/mediarouter/media/p;->e(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object v0

    if-nez v0, :cond_45

    const-string v0, "onCreateSession: Couldn\'t create a controller"

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1, p2, v10}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_45
    invoke-virtual {v9}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_50

    goto :goto_51

    :cond_50
    const/4 v2, 0x1

    :goto_51
    new-instance v5, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;

    invoke-direct {v5, v7, v0}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;-><init>(Ljava/lang/String;Landroidx/mediarouter/media/p$e;)V

    move-object v11, v5

    move v5, v2

    move-object v2, v11

    :goto_59
    invoke-virtual {v2}, Landroidx/mediarouter/media/p$e;->f()V

    new-instance v0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;

    const/4 v6, 0x0

    move-object v1, p0

    move-wide v3, p1

    invoke-direct/range {v0 .. v6}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;-><init>(Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;Landroidx/mediarouter/media/p$b;JILandroidx/mediarouter/media/MediaRouteProviderService$b$a;)V

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a(Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Landroid/media/RoutingSessionInfo$Builder;

    invoke-direct {v4, v3, p3}, Landroid/media/RoutingSessionInfo$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9}, Landroidx/mediarouter/media/n;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/media/RoutingSessionInfo$Builder;->setName(Ljava/lang/CharSequence;)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object v3

    invoke-virtual {v9}, Landroidx/mediarouter/media/n;->g()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/media/RoutingSessionInfo$Builder;->setVolumeHandling(I)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object v3

    invoke-virtual {v9}, Landroidx/mediarouter/media/n;->f()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/media/RoutingSessionInfo$Builder;->setVolume(I)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object v3

    invoke-virtual {v9}, Landroidx/mediarouter/media/n;->h()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/media/RoutingSessionInfo$Builder;->setVolumeMax(I)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object v3

    invoke-virtual {v9}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9b

    invoke-virtual {v3, v7}, Landroid/media/RoutingSessionInfo$Builder;->addSelectedRoute(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;

    goto :goto_b3

    :cond_9b
    invoke-virtual {v9}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_a3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/media/RoutingSessionInfo$Builder;->addSelectedRoute(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;

    goto :goto_a3

    :cond_b3
    :goto_b3
    invoke-virtual {v3}, Landroid/media/RoutingSessionInfo$Builder;->build()Landroid/media/RoutingSessionInfo;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->b(Landroid/media/RoutingSessionInfo;)V

    and-int/lit8 v4, v5, 0x6

    const/4 v5, 0x2

    if-ne v4, v5, :cond_c2

    invoke-virtual {v0, v7, v8, v3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->c(Ljava/lang/String;Landroid/media/RoutingSessionInfo;Landroid/media/RoutingSessionInfo;)V

    :cond_c2
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v3, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lj0/a;->d(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v3

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->f:Landroidx/mediarouter/media/s;

    invoke-virtual {v2, v3, v0}, Landroidx/mediarouter/media/p$b;->q(Ljava/util/concurrent/Executor;Landroidx/mediarouter/media/p$b$c;)V

    return-void
.end method

.method public final onDeselectRoute(JLjava/lang/String;Ljava/lang/String;)V
    .registers 8

    invoke-virtual {p0, p3}, Landroid/media/MediaRoute2ProviderService;->getSessionInfo(Ljava/lang/String;)Landroid/media/RoutingSessionInfo;

    move-result-object v0

    const-string v1, "MR2ProviderService"

    if-nez v0, :cond_12

    const-string p3, "onDeselectRoute: Couldn\'t find a session"

    invoke-static {v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p3, 0x4

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_12
    const-string v0, "onDeselectRoute"

    invoke-virtual {p0, p4, v0}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->d(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/n;

    move-result-object v0

    const/4 v2, 0x3

    if-nez v0, :cond_1f

    invoke-virtual {p0, p1, p2, v2}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_1f
    invoke-virtual {p0, p3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;

    move-result-object p3

    if-nez p3, :cond_2e

    const-string p3, "onDeselectRoute: Couldn\'t find a controller"

    invoke-static {v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1, p2, v2}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_2e
    invoke-virtual {p3, p4}, Landroidx/mediarouter/media/p$b;->o(Ljava/lang/String;)V

    return-void
.end method

.method public final onDiscoveryPreferenceChanged(Landroid/media/RouteDiscoveryPreference;)V
    .registers 5

    new-instance v0, Landroidx/mediarouter/media/v$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/media/RouteDiscoveryPreference;->getPreferredFeatures()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroidx/mediarouter/media/g;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v1, v2}, Lj$/util/stream/Stream;->map(Ljava/util/function/Function;)Lj$/util/stream/Stream;

    move-result-object v1

    invoke-static {}, Lj$/util/stream/Collectors;->toList()Lj$/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Lj$/util/stream/Stream;->collect(Lj$/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/v$a;->a(Ljava/util/Collection;)V

    invoke-virtual {v0}, Landroidx/mediarouter/media/v$a;->c()Landroidx/mediarouter/media/v;

    move-result-object v0

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    new-instance v2, Landroidx/mediarouter/media/o;

    invoke-virtual {p1}, Landroid/media/RouteDiscoveryPreference;->shouldPerformActiveScan()Z

    move-result p1

    invoke-direct {v2, v0, p1}, Landroidx/mediarouter/media/o;-><init>(Landroidx/mediarouter/media/v;Z)V

    iget-object p1, v1, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d:Landroidx/mediarouter/media/o;

    invoke-static {p1, v2}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3f

    iput-object v2, v1, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d:Landroidx/mediarouter/media/o;

    invoke-virtual {v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->g()Z

    :cond_3f
    return-void
.end method

.method public final onReleaseSession(JLjava/lang/String;)V
    .registers 6

    invoke-virtual {p0, p3}, Landroid/media/MediaRoute2ProviderService;->getSessionInfo(Ljava/lang/String;)Landroid/media/RoutingSessionInfo;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_a
    iget-object v1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c:Lv/a;

    invoke-virtual {v1, p3}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_26

    if-nez p3, :cond_21

    const-string p3, "MR2ProviderService"

    const-string v0, "onReleaseSession: Couldn\'t find a session"

    invoke-static {p3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p3, 0x4

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_21
    const/4 p1, 0x1

    invoke-virtual {p3, p1}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->a(Z)V

    return-void

    :catchall_26
    move-exception p1

    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p1
.end method

.method public final onSelectRoute(JLjava/lang/String;Ljava/lang/String;)V
    .registers 8

    invoke-virtual {p0, p3}, Landroid/media/MediaRoute2ProviderService;->getSessionInfo(Ljava/lang/String;)Landroid/media/RoutingSessionInfo;

    move-result-object v0

    const-string v1, "MR2ProviderService"

    if-nez v0, :cond_12

    const-string p3, "onSelectRoute: Couldn\'t find a session"

    invoke-static {v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p3, 0x4

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_12
    const-string v0, "onSelectRoute"

    invoke-virtual {p0, p4, v0}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->d(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/n;

    move-result-object v0

    const/4 v2, 0x3

    if-nez v0, :cond_1f

    invoke-virtual {p0, p1, p2, v2}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_1f
    invoke-virtual {p0, p3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;

    move-result-object p3

    if-nez p3, :cond_2e

    const-string p3, "onSelectRoute: Couldn\'t find a controller"

    invoke-static {v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1, p2, v2}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_2e
    invoke-virtual {p3, p4}, Landroidx/mediarouter/media/p$b;->n(Ljava/lang/String;)V

    return-void
.end method

.method public final onSetRouteVolume(JLjava/lang/String;I)V
    .registers 6

    invoke-virtual {p0, p3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object v0

    if-nez v0, :cond_1e

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "onSetRouteVolume: Couldn\'t find a controller for routeId="

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "MR2ProviderService"

    invoke-static {p4, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p3, 0x3

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_1e
    invoke-virtual {v0, p4}, Landroidx/mediarouter/media/p$e;->g(I)V

    return-void
.end method

.method public final onSetSessionVolume(JLjava/lang/String;I)V
    .registers 7

    invoke-virtual {p0, p3}, Landroid/media/MediaRoute2ProviderService;->getSessionInfo(Ljava/lang/String;)Landroid/media/RoutingSessionInfo;

    move-result-object v0

    const-string v1, "MR2ProviderService"

    if-nez v0, :cond_12

    const-string p3, "onSetSessionVolume: Couldn\'t find a session"

    invoke-static {v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p3, 0x4

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_12
    invoke-virtual {p0, p3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;

    move-result-object p3

    if-nez p3, :cond_22

    const-string p3, "onSetSessionVolume: Couldn\'t find a controller"

    invoke-static {v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p3, 0x3

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_22
    invoke-virtual {p3, p4}, Landroidx/mediarouter/media/p$e;->g(I)V

    return-void
.end method

.method public final onTransferToRoute(JLjava/lang/String;Ljava/lang/String;)V
    .registers 8

    invoke-virtual {p0, p3}, Landroid/media/MediaRoute2ProviderService;->getSessionInfo(Ljava/lang/String;)Landroid/media/RoutingSessionInfo;

    move-result-object v0

    const-string v1, "MR2ProviderService"

    if-nez v0, :cond_12

    const-string p3, "onTransferToRoute: Couldn\'t find a session"

    invoke-static {v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p3, 0x4

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_12
    const-string v0, "onTransferToRoute"

    invoke-virtual {p0, p4, v0}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->d(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/n;

    move-result-object v0

    const/4 v2, 0x3

    if-nez v0, :cond_1f

    invoke-virtual {p0, p1, p2, v2}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_1f
    invoke-virtual {p0, p3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;

    move-result-object p3

    if-nez p3, :cond_2e

    const-string p3, "onTransferToRoute: Couldn\'t find a controller"

    invoke-static {v1, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1, p2, v2}, Landroid/media/MediaRoute2ProviderService;->notifyRequestFailed(JI)V

    return-void

    :cond_2e
    invoke-static {p4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroidx/mediarouter/media/p$b;->p(Ljava/util/List;)V

    return-void
.end method

###### Class androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter.a (androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter$a)
.class public final Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;
.super Landroidx/mediarouter/media/w$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/content/Intent;

.field public final synthetic b:Landroid/os/Messenger;

.field public final synthetic c:I


# direct methods
.method public constructor <init>(ILandroid/content/Intent;Landroid/os/Messenger;Ljava/lang/String;)V
    .registers 5

    iput-object p2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->a:Landroid/content/Intent;

    iput-object p3, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->b:Landroid/os/Messenger;

    iput p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->c:I

    invoke-direct {p0}, Landroidx/mediarouter/media/w$c;-><init>()V

    return-void
.end method

.method public static c(Landroid/os/Messenger;IILandroid/os/Bundle;Landroid/os/Bundle;)V
    .registers 6

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput p1, v0, Landroid/os/Message;->what:I

    iput p2, v0, Landroid/os/Message;->arg1:I

    const/4 p1, 0x0

    iput p1, v0, Landroid/os/Message;->arg2:I

    iput-object p3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p4}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    :try_start_10
    invoke-virtual {p0, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_13
    .catch Landroid/os/DeadObjectException; {:try_start_10 .. :try_end_13} :catch_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_14

    return-void

    :catch_14
    move-exception p0

    const-string p1, "MR2ProviderService"

    const-string p2, "Could not send message to the client."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_1c
    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 8

    sget-boolean v0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->f:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->a:Landroid/content/Intent;

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->c:I

    const/4 v1, 0x4

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->b:Landroid/os/Messenger;

    if-eqz p2, :cond_21

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const-string v4, "error"

    invoke-virtual {v3, v4, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v1, v0, p1, v3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->c(Landroid/os/Messenger;IILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void

    :cond_21
    const/4 p2, 0x0

    invoke-static {v2, v1, v0, p1, p2}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->c(Landroid/os/Messenger;IILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void
.end method

.method public final b(Landroid/os/Bundle;)V
    .registers 6

    sget-boolean v0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->f:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->a:Landroid/content/Intent;

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->c:I

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->b:Landroid/os/Messenger;

    const/4 v3, 0x3

    invoke-static {v2, v3, v0, p1, v1}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$a;->c(Landroid/os/Messenger;IILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void
.end method

###### Class androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter.b (androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter$b)
.class public final Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;
.super Landroidx/mediarouter/media/p$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final f:Ljava/lang/String;

.field public final g:Landroidx/mediarouter/media/p$e;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroidx/mediarouter/media/p$e;)V
    .registers 3

    invoke-direct {p0}, Landroidx/mediarouter/media/p$b;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->f:Ljava/lang/String;

    iput-object p2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->g:Landroidx/mediarouter/media/p$e;

    return-void
.end method


# virtual methods
.method public final d(Landroid/content/Intent;Landroidx/mediarouter/media/w$c;)Z
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->g:Landroidx/mediarouter/media/p$e;

    invoke-virtual {v0, p1, p2}, Landroidx/mediarouter/media/p$e;->d(Landroid/content/Intent;Landroidx/mediarouter/media/w$c;)Z

    move-result p1

    return p1
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->g:Landroidx/mediarouter/media/p$e;

    invoke-virtual {v0}, Landroidx/mediarouter/media/p$e;->e()V

    return-void
.end method

.method public final f()V
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->g:Landroidx/mediarouter/media/p$e;

    invoke-virtual {v0}, Landroidx/mediarouter/media/p$e;->f()V

    return-void
.end method

.method public final g(I)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->g:Landroidx/mediarouter/media/p$e;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/p$e;->g(I)V

    return-void
.end method

.method public final i(I)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->g:Landroidx/mediarouter/media/p$e;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/p$e;->i(I)V

    return-void
.end method

.method public final j(I)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->g:Landroidx/mediarouter/media/p$e;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/p$e;->j(I)V

    return-void
.end method

.method public final n(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public final p(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

###### Class androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter.c (androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter$c)
.class public final Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$c;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;Ljava/lang/String;)V
    .registers 4

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$c;->a:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    iput-object p2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$c;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 11

    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    iget v1, p1, Landroid/os/Message;->what:I

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const/4 v4, 0x7

    const-string v5, "MR2ProviderService"

    const-string v6, "routeId"

    const-string v7, "volume"

    iget-object v8, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$c;->a:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    if-eq v1, v4, :cond_4d

    const/16 v4, 0x8

    if-eq v1, v4, :cond_2c

    const/16 p1, 0x9

    if-eq v1, p1, :cond_20

    goto :goto_6d

    :cond_20
    instance-of p1, v3, Landroid/content/Intent;

    if-eqz p1, :cond_6d

    iget-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$c;->b:Ljava/lang/String;

    check-cast v3, Landroid/content/Intent;

    invoke-virtual {v8, v2, v3, v0, p1}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->f(ILandroid/content/Intent;Landroid/os/Messenger;Ljava/lang/String;)V

    return-void

    :cond_2c
    const/4 v0, 0x0

    invoke-virtual {p1, v7, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v6}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_6d

    if-eqz p1, :cond_6d

    invoke-virtual {v8, p1}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object v1

    if-nez v1, :cond_49

    const-string v0, "updateRouteVolume: Couldn\'t find a controller for routeId="

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_49
    invoke-virtual {v1, v0}, Landroidx/mediarouter/media/p$e;->j(I)V

    return-void

    :cond_4d
    const/4 v0, -0x1

    invoke-virtual {p1, v7, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v6}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-ltz v0, :cond_6d

    if-eqz p1, :cond_6d

    invoke-virtual {v8, p1}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object v1

    if-nez v1, :cond_6a

    const-string v0, "setRouteVolume: Couldn\'t find a controller for routeId="

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_6a
    invoke-virtual {v1, v0}, Landroidx/mediarouter/media/p$e;->g(I)V

    :cond_6d
    :goto_6d
    return-void
.end method

###### Class androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter.d (androidx.mediarouter.media.MediaRoute2ProviderServiceAdapter$d)
.class public final Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public final a:Lv/a;

.field public final b:Landroidx/mediarouter/media/p$b;

.field public final c:J

.field public final d:I

.field public final e:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/mediarouter/media/MediaRouteProviderService$b$a;",
            ">;"
        }
    .end annotation
.end field

.field public f:Z

.field public g:Z

.field public h:Landroid/media/RoutingSessionInfo;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public final synthetic k:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;Landroidx/mediarouter/media/p$b;JILandroidx/mediarouter/media/MediaRouteProviderService$b$a;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->k:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    new-instance p1, Lv/a;

    invoke-direct {p1}, Lv/a;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->a:Lv/a;

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->f:Z

    iput-object p2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->b:Landroidx/mediarouter/media/p$b;

    iput-wide p3, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->c:J

    iput p5, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->d:I

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->e:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 11

    iget-boolean v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->g:Z

    if-nez v0, :cond_a4

    iget v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->d:I

    and-int/lit8 v1, v0, 0x3

    const/4 v2, 0x3

    if-ne v1, v2, :cond_11

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->h:Landroid/media/RoutingSessionInfo;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1, v2}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->c(Ljava/lang/String;Landroid/media/RoutingSessionInfo;Landroid/media/RoutingSessionInfo;)V

    :cond_11
    const/4 v1, 0x1

    if-eqz p1, :cond_9b

    const/4 p1, 0x2

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->b:Landroidx/mediarouter/media/p$b;

    invoke-virtual {v2, p1}, Landroidx/mediarouter/media/p$e;->i(I)V

    invoke-virtual {v2}, Landroidx/mediarouter/media/p$e;->e()V

    and-int/lit8 p1, v0, 0x1

    if-nez p1, :cond_9b

    iget-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;

    if-eqz p1, :cond_9b

    instance-of v0, v2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;

    if-eqz v0, :cond_33

    check-cast v2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;

    iget-object v2, v2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$b;->g:Landroidx/mediarouter/media/p$e;

    :cond_33
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->j:Ljava/lang/String;

    iget-object v3, p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_40

    const/4 v2, -0x1

    const/4 v6, -0x1

    goto :goto_45

    :cond_40
    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    move v6, v2

    :goto_45
    invoke-virtual {p1, v6}, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->f(I)Z

    iget v2, p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->b:I

    const/4 v3, 0x4

    if-lt v2, v3, :cond_6e

    if-gez v6, :cond_63

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "releaseControllerByProvider: Can\'t find the controller. route ID="

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MediaRouteProviderSrv"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9b

    :cond_63
    iget-object v3, p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v4, 0x8

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    goto :goto_9b

    :cond_6e
    iget-object v2, p1, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->j:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p1, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->i:Landroid/os/Handler;

    new-instance v3, Landroidx/mediarouter/media/t;

    const/4 v4, 0x0

    invoke-direct {v3, v4, p1, v0}, Landroidx/mediarouter/media/t;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const-wide/16 v4, 0x1388

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p1, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->k:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    iget-object v0, v0, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    if-eqz v0, :cond_9b

    iget-object v2, p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    invoke-virtual {p1, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->a(Landroidx/mediarouter/media/r;)Landroid/os/Bundle;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    :cond_9b
    :goto_9b
    iput-boolean v1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->g:Z

    iget-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->k:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->i:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/media/MediaRoute2ProviderService;->notifySessionReleased(Ljava/lang/String;)V

    :cond_a4
    return-void
.end method

.method public final b(Landroid/media/RoutingSessionInfo;)V
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->h:Landroid/media/RoutingSessionInfo;

    if-eqz v0, :cond_c

    const-string p1, "MR2ProviderService"

    const-string v0, "setSessionInfo: This shouldn\'t be called after sesionInfo is set"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    new-instance v0, Landroid/os/Messenger;

    new-instance v1, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$c;

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->k:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    iget-object v3, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->i:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$c;-><init>(Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    new-instance v1, Landroid/media/RoutingSessionInfo$Builder;

    invoke-direct {v1, p1}, Landroid/media/RoutingSessionInfo$Builder;-><init>(Landroid/media/RoutingSessionInfo;)V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "androidx.mediarouter.media.KEY_MESSENGER"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    invoke-virtual {p1}, Landroid/media/RoutingSessionInfo;->getName()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_38

    invoke-virtual {p1}, Landroid/media/RoutingSessionInfo;->getName()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_39

    :cond_38
    const/4 p1, 0x0

    :goto_39
    const-string v0, "androidx.mediarouter.media.KEY_SESSION_NAME"

    invoke-virtual {v2, v0, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/media/RoutingSessionInfo$Builder;->setControlHints(Landroid/os/Bundle;)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/RoutingSessionInfo$Builder;->build()Landroid/media/RoutingSessionInfo;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->h:Landroid/media/RoutingSessionInfo;

    return-void
.end method

.method public final c(Ljava/lang/String;Landroid/media/RoutingSessionInfo;Landroid/media/RoutingSessionInfo;)V
    .registers 9

    if-nez p2, :cond_5

    sget-object p2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_9

    :cond_5
    invoke-virtual {p2}, Landroid/media/RoutingSessionInfo;->getSelectedRoutes()Ljava/util/List;

    move-result-object p2

    :goto_9
    if-nez p3, :cond_e

    sget-object p3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_12

    :cond_e
    invoke-virtual {p3}, Landroid/media/RoutingSessionInfo;->getSelectedRoutes()Ljava/util/List;

    move-result-object p3

    :goto_12
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->a:Lv/a;

    if-eqz v1, :cond_71

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v3, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;

    if-eqz v3, :cond_37

    iget-object v3, v3, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->h:Lv/a;

    invoke-virtual {v3, v1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/p$e;

    goto :goto_3d

    :cond_37
    invoke-virtual {v2, v1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/p$e;

    :goto_3d
    if-nez v3, :cond_16

    invoke-virtual {v2, v1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/p$e;

    if-eqz v3, :cond_48

    goto :goto_6d

    :cond_48
    const/4 v3, 0x0

    iget-object v4, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->k:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    if-nez p1, :cond_5b

    iget-object v4, v4, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v4, v4, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    if-nez v4, :cond_54

    goto :goto_56

    :cond_54
    iget-object v3, v4, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    :goto_56
    invoke-virtual {v3, v1}, Landroidx/mediarouter/media/p;->e(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object v3

    goto :goto_68

    :cond_5b
    iget-object v4, v4, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->b:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v4, v4, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    if-nez v4, :cond_62

    goto :goto_64

    :cond_62
    iget-object v3, v4, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    :goto_64
    invoke-virtual {v3, v1, p1}, Landroidx/mediarouter/media/p;->f(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object v3

    :goto_68
    if-eqz v3, :cond_6d

    invoke-virtual {v2, v1, v3}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6d
    :goto_6d
    invoke-virtual {v3}, Landroidx/mediarouter/media/p$e;->f()V

    goto :goto_16

    :cond_71
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_75
    :goto_75
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_97

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p3, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75

    invoke-virtual {v2, p2}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/mediarouter/media/p$e;

    if-eqz p2, :cond_75

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroidx/mediarouter/media/p$e;->i(I)V

    invoke-virtual {p2}, Landroidx/mediarouter/media/p$e;->e()V

    goto :goto_75

    :cond_97
    return-void
.end method

.method public final d(Landroidx/mediarouter/media/n;Ljava/util/Collection;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/mediarouter/media/n;",
            "Ljava/util/Collection<",
            "Landroidx/mediarouter/media/p$b$b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->h:Landroid/media/RoutingSessionInfo;

    const-string v1, "MR2ProviderService"

    if-nez v0, :cond_c

    const-string p1, "updateSessionInfo: mSessionInfo is null. This shouldn\'t happen."

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    const/4 v2, 0x1

    iget-object v3, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->k:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    if-eqz p1, :cond_23

    iget-object v4, p1, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    const-string v5, "enabled"

    invoke-virtual {v4, v5, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_23

    const-wide/16 p1, 0x0

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->i:Ljava/lang/String;

    invoke-virtual {v3, p1, p2, v0}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->onReleaseSession(JLjava/lang/String;)V

    return-void

    :cond_23
    new-instance v4, Landroid/media/RoutingSessionInfo$Builder;

    invoke-direct {v4, v0}, Landroid/media/RoutingSessionInfo$Builder;-><init>(Landroid/media/RoutingSessionInfo;)V

    if-eqz p1, :cond_72

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->j:Ljava/lang/String;

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->e()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/media/RoutingSessionInfo$Builder;->setName(Ljava/lang/CharSequence;)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object v5

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->f()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/media/RoutingSessionInfo$Builder;->setVolume(I)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object v5

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->h()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/media/RoutingSessionInfo$Builder;->setVolumeMax(I)Landroid/media/RoutingSessionInfo$Builder;

    move-result-object v5

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->g()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/media/RoutingSessionInfo$Builder;->setVolumeHandling(I)Landroid/media/RoutingSessionInfo$Builder;

    invoke-virtual {v0}, Landroid/media/RoutingSessionInfo;->getControlHints()Landroid/os/Bundle;

    move-result-object v5

    if-nez v5, :cond_5f

    const-string v5, "updateSessionInfo: controlHints is null. This shouldn\'t happen."

    invoke-static {v1, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    :cond_5f
    const-string v6, "androidx.mediarouter.media.KEY_SESSION_NAME"

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->e()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "androidx.mediarouter.media.KEY_GROUP_ROUTE"

    iget-object v7, p1, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    invoke-virtual {v5, v6, v7}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {v4, v5}, Landroid/media/RoutingSessionInfo$Builder;->setControlHints(Landroid/os/Bundle;)Landroid/media/RoutingSessionInfo$Builder;

    :cond_72
    invoke-virtual {v4}, Landroid/media/RoutingSessionInfo$Builder;->build()Landroid/media/RoutingSessionInfo;

    move-result-object v5

    iput-object v5, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->h:Landroid/media/RoutingSessionInfo;

    if-eqz p2, :cond_cd

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_cd

    invoke-virtual {v4}, Landroid/media/RoutingSessionInfo$Builder;->clearSelectedRoutes()Landroid/media/RoutingSessionInfo$Builder;

    invoke-virtual {v4}, Landroid/media/RoutingSessionInfo$Builder;->clearSelectableRoutes()Landroid/media/RoutingSessionInfo$Builder;

    invoke-virtual {v4}, Landroid/media/RoutingSessionInfo$Builder;->clearDeselectableRoutes()Landroid/media/RoutingSessionInfo$Builder;

    invoke-virtual {v4}, Landroid/media/RoutingSessionInfo$Builder;->clearTransferableRoutes()Landroid/media/RoutingSessionInfo$Builder;

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v5, 0x0

    :cond_91
    :goto_91
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/mediarouter/media/p$b$b;

    iget-object v7, v6, Landroidx/mediarouter/media/p$b$b;->a:Landroidx/mediarouter/media/n;

    invoke-virtual {v7}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v7

    iget v8, v6, Landroidx/mediarouter/media/p$b$b;->b:I

    const/4 v9, 0x2

    if-eq v8, v9, :cond_ab

    const/4 v9, 0x3

    if-ne v8, v9, :cond_af

    :cond_ab
    invoke-virtual {v4, v7}, Landroid/media/RoutingSessionInfo$Builder;->addSelectedRoute(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;

    const/4 v5, 0x1

    :cond_af
    iget-boolean v8, v6, Landroidx/mediarouter/media/p$b$b;->d:Z

    if-eqz v8, :cond_b6

    invoke-virtual {v4, v7}, Landroid/media/RoutingSessionInfo$Builder;->addSelectableRoute(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;

    :cond_b6
    iget-boolean v8, v6, Landroidx/mediarouter/media/p$b$b;->c:Z

    if-eqz v8, :cond_bd

    invoke-virtual {v4, v7}, Landroid/media/RoutingSessionInfo$Builder;->addDeselectableRoute(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;

    :cond_bd
    iget-boolean v6, v6, Landroidx/mediarouter/media/p$b$b;->e:Z

    if-eqz v6, :cond_91

    invoke-virtual {v4, v7}, Landroid/media/RoutingSessionInfo$Builder;->addTransferableRoute(Ljava/lang/String;)Landroid/media/RoutingSessionInfo$Builder;

    goto :goto_91

    :cond_c5
    if-eqz v5, :cond_cd

    invoke-virtual {v4}, Landroid/media/RoutingSessionInfo$Builder;->build()Landroid/media/RoutingSessionInfo;

    move-result-object p2

    iput-object p2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->h:Landroid/media/RoutingSessionInfo;

    :cond_cd
    iget p2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->d:I

    const/4 v4, 0x5

    and-int/2addr p2, v4

    if-ne p2, v4, :cond_de

    if-eqz p1, :cond_de

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->h:Landroid/media/RoutingSessionInfo;

    invoke-virtual {p0, p1, v0, p2}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->c(Ljava/lang/String;Landroid/media/RoutingSessionInfo;Landroid/media/RoutingSessionInfo;)V

    :cond_de
    iget-boolean p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->f:Z

    if-nez p1, :cond_f4

    if-eqz p1, :cond_ea

    const-string p1, "notifySessionCreated: Routing session is already created."

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_ea
    iput-boolean v2, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->f:Z

    iget-wide p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->c:J

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->h:Landroid/media/RoutingSessionInfo;

    invoke-virtual {v3, p1, p2, v0}, Landroid/media/MediaRoute2ProviderService;->notifySessionCreated(JLandroid/media/RoutingSessionInfo;)V

    return-void

    :cond_f4
    iget-object p1, p0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->h:Landroid/media/RoutingSessionInfo;

    invoke-virtual {v3, p1}, Landroid/media/MediaRoute2ProviderService;->notifySessionUpdated(Landroid/media/RoutingSessionInfo;)V

    return-void
.end method
