###### Class g3.f (g3.f)
.class public final Lg3/f;
.super Ljava/lang/Object;

# interfaces
.implements Lg3/d;


# instance fields
.field public final a:Landroid/net/ConnectivityManager;

.field public final b:Lm3/r;

.field public final c:Lg3/e;


# direct methods
.method public constructor <init>(Landroid/net/ConnectivityManager;Lm3/r;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg3/f;->a:Landroid/net/ConnectivityManager;

    iput-object p2, p0, Lg3/f;->b:Lm3/r;

    new-instance p2, Lg3/e;

    invoke-direct {p2, p0}, Lg3/e;-><init>(Lg3/f;)V

    iput-object p2, p0, Lg3/f;->c:Lg3/e;

    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method public static final b(Lg3/f;Landroid/net/Network;Z)V
    .registers 10

    iget-object v0, p0, Lg3/f;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v1, :cond_30

    aget-object v4, v0, v3

    invoke-static {v4, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_16

    move v4, p2

    goto :goto_29

    :cond_16
    iget-object v5, p0, Lg3/f;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v5, v4}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v4

    if-eqz v4, :cond_28

    const/16 v5, 0xc

    invoke-virtual {v4, v5}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v4

    if-eqz v4, :cond_28

    const/4 v4, 0x1

    goto :goto_29

    :cond_28
    const/4 v4, 0x0

    :goto_29
    if-eqz v4, :cond_2d

    const/4 v2, 0x1

    goto :goto_30

    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_30
    :goto_30
    iget-object p0, p0, Lg3/f;->b:Lm3/r;

    monitor-enter p0

    :try_start_33
    iget-object p1, p0, Lm3/r;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ly2/f;

    if-eqz p1, :cond_42

    iput-boolean v2, p0, Lm3/r;->e:Z

    goto :goto_45

    :catchall_40
    move-exception p1

    goto :goto_47

    :cond_42
    invoke-virtual {p0}, Lm3/r;->b()V
    :try_end_45
    .catchall {:try_start_33 .. :try_end_45} :catchall_40

    :goto_45
    monitor-exit p0

    return-void

    :goto_47
    :try_start_47
    monitor-exit p0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_40

    throw p1
.end method


# virtual methods
.method public final a()Z
    .registers 8

    iget-object v0, p0, Lg3/f;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_9
    if-ge v4, v2, :cond_20

    aget-object v5, v1, v4

    invoke-virtual {v0, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    if-eqz v5, :cond_1d

    const/16 v6, 0xc

    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v5

    if-eqz v5, :cond_1d

    const/4 v0, 0x1

    return v0

    :cond_1d
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_20
    return v3
.end method

.method public final shutdown()V
    .registers 3

    iget-object v0, p0, Lg3/f;->a:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lg3/f;->c:Lg3/e;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method
