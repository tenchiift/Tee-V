###### Class j7.a (j7.a)
.class public final Lj7/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "CastButtonFactory"

    const-string v1, "The log tag cannot be null or empty."

    invoke-static {v0, v1}, Lt7/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lj7/a;->a:Ljava/util/ArrayList;

    return-void
.end method

.method public static a(Landroid/app/Activity;Landroidx/mediarouter/app/MediaRouteButton;)V
    .registers 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p1    # Landroidx/mediarouter/app/MediaRouteButton;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    if-eqz p1, :cond_46

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-static {p0}, Lj7/b;->d(Landroid/content/Context;)Lj7/b;

    move-result-object p0

    if-eqz p0, :cond_3c

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    :try_start_13
    iget-object p0, p0, Lj7/b;->b:Lj7/l0;

    invoke-interface {p0}, Lj7/l0;->h()Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p0}, Landroidx/mediarouter/media/v;->b(Landroid/os/Bundle;)Landroidx/mediarouter/media/v;

    move-result-object p0
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_1d} :catch_1e

    goto :goto_37

    :catch_1e
    sget-object p0, Lj7/b;->h:Lo7/b;

    const-class v0, Lj7/l0;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "getMergedSelectorAsBundle"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "Unable to call %s on %s."

    invoke-virtual {p0, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    :goto_37
    if-eqz p0, :cond_3c

    invoke-virtual {p1, p0}, Landroidx/mediarouter/app/MediaRouteButton;->setRouteSelector(Landroidx/mediarouter/media/v;)V

    :cond_3c
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sget-object p1, Lj7/a;->a:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_46
    sget-object p0, Lcom/google/android/gms/internal/cast/c2;->I:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {p0}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    return-void
.end method
