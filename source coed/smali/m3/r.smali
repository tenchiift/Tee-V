###### Class m3.r (m3.r)
.class public final Lm3/r;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ComponentCallbacks2;


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ly2/f;",
            ">;"
        }
    .end annotation
.end field

.field public b:Landroid/content/Context;

.field public c:Lg3/d;

.field public d:Z

.field public e:Z


# direct methods
.method public constructor <init>(Ly2/f;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lm3/r;->a:Ljava/lang/ref/WeakReference;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lm3/r;->e:Z

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lm3/r;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ly2/f;

    if-eqz v0, :cond_4b

    iget-object v1, p0, Lm3/r;->c:Lg3/d;

    if-nez v1, :cond_4e

    iget-object v1, v0, Ly2/f;->f:Lm3/o;

    iget-boolean v1, v1, Lm3/o;->b:Z

    if-eqz v1, :cond_3d

    iget-object v0, v0, Ly2/f;->a:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-static {v0, v1}, Lj0/a;->e(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    if-eqz v1, :cond_35

    const-string v2, "android.permission.ACCESS_NETWORK_STATE"

    invoke-static {v0, v2}, Lj0/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_3b

    if-nez v0, :cond_35

    :try_start_29
    new-instance v0, Lg3/f;

    invoke-direct {v0, v1, p0}, Lg3/f;-><init>(Landroid/net/ConnectivityManager;Lm3/r;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_2e} :catch_2f
    .catchall {:try_start_29 .. :try_end_2e} :catchall_3b

    goto :goto_42

    :catch_2f
    :try_start_2f
    new-instance v0, Lah/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    goto :goto_42

    :cond_35
    new-instance v0, Lah/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    goto :goto_42

    :catchall_3b
    move-exception v0

    goto :goto_50

    :cond_3d
    new-instance v0, Lah/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    :goto_42
    iput-object v0, p0, Lm3/r;->c:Lg3/d;

    invoke-interface {v0}, Lg3/d;->a()Z

    move-result v0

    iput-boolean v0, p0, Lm3/r;->e:Z

    goto :goto_4e

    :cond_4b
    invoke-virtual {p0}, Lm3/r;->b()V
    :try_end_4e
    .catchall {:try_start_2f .. :try_end_4e} :catchall_3b

    :cond_4e
    :goto_4e
    monitor-exit p0

    return-void

    :goto_50
    :try_start_50
    monitor-exit p0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_3b

    throw v0
.end method

.method public final declared-synchronized b()V
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lm3/r;->d:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_12

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x1

    :try_start_8
    iput-boolean v0, p0, Lm3/r;->d:Z

    iget-object v0, p0, Lm3/r;->b:Landroid/content/Context;

    if-eqz v0, :cond_14

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    goto :goto_14

    :catchall_12
    move-exception v0

    goto :goto_22

    :cond_14
    :goto_14
    iget-object v0, p0, Lm3/r;->c:Lg3/d;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Lg3/d;->shutdown()V

    :cond_1b
    iget-object v0, p0, Lm3/r;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_12

    monitor-exit p0

    return-void

    :goto_22
    :try_start_22
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_12

    throw v0
.end method

.method public final declared-synchronized onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object p1, p0, Lm3/r;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ly2/f;

    if-eqz p1, :cond_c

    goto :goto_f

    :cond_c
    invoke-virtual {p0}, Lm3/r;->b()V
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    :goto_f
    monitor-exit p0

    return-void

    :catchall_11
    move-exception p1

    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw p1
.end method

.method public final declared-synchronized onLowMemory()V
    .registers 2

    monitor-enter p0

    const/16 v0, 0x50

    :try_start_3
    invoke-virtual {p0, v0}, Lm3/r;->onTrimMemory(I)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-void

    :catchall_8
    move-exception v0

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw v0
.end method

.method public final declared-synchronized onTrimMemory(I)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lm3/r;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ly2/f;

    if-eqz v0, :cond_19

    iget-object v0, v0, Ly2/f;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcoil/memory/MemoryCache;

    if-eqz v0, :cond_1c

    invoke-interface {v0, p1}, Lcoil/memory/MemoryCache;->a(I)V

    goto :goto_1c

    :cond_19
    invoke-virtual {p0}, Lm3/r;->b()V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1e

    :cond_1c
    :goto_1c
    monitor-exit p0

    return-void

    :catchall_1e
    move-exception p1

    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method
