###### Class r2.e (r2.e)
.class public final Lr2/e;
.super Lr2/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr2/d<",
        "Lp2/b;",
        ">;"
    }
.end annotation


# static fields
.field public static final j:Ljava/lang/String;


# instance fields
.field public final g:Landroid/net/ConnectivityManager;

.field public final h:Lr2/e$b;

.field public final i:Lr2/e$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "NetworkStateTracker"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lr2/e;->j:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lw2/a;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lr2/d;-><init>(Landroid/content/Context;Lw2/a;)V

    iget-object p1, p0, Lr2/d;->b:Landroid/content/Context;

    const-string p2, "connectivity"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Lr2/e;->g:Landroid/net/ConnectivityManager;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x18

    if-lt p1, p2, :cond_1d

    new-instance p1, Lr2/e$b;

    invoke-direct {p1, p0}, Lr2/e$b;-><init>(Lr2/e;)V

    iput-object p1, p0, Lr2/e;->h:Lr2/e$b;

    return-void

    :cond_1d
    new-instance p1, Lr2/e$a;

    invoke-direct {p1, p0}, Lr2/e$a;-><init>(Lr2/e;)V

    iput-object p1, p0, Lr2/e;->i:Lr2/e$a;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lr2/e;->f()Lp2/b;

    move-result-object v0

    return-object v0
.end method

.method public final d()V
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2c

    :try_start_7
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Lr2/e;->g:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lr2/e;->h:Lr2/e$b;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_17} :catch_1a
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception v0

    goto :goto_1b

    :catch_1a
    move-exception v0

    :goto_1b
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Throwable;

    aput-object v0, v3, v2

    sget-object v0, Lr2/e;->j:Ljava/lang/String;

    const-string v2, "Received exception while registering network callback"

    invoke-virtual {v1, v0, v2, v3}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void

    :cond_2c
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lr2/d;->b:Landroid/content/Context;

    iget-object v2, p0, Lr2/e;->i:Lr2/e$a;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public final e()V
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2c

    :try_start_7
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Lr2/e;->g:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lr2/e;->h:Lr2/e$b;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_17} :catch_1a
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception v0

    goto :goto_1b

    :catch_1a
    move-exception v0

    :goto_1b
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Throwable;

    aput-object v0, v3, v2

    sget-object v0, Lr2/e;->j:Ljava/lang/String;

    const-string v2, "Received exception while unregistering network callback"

    invoke-virtual {v1, v0, v2, v3}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void

    :cond_2c
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Lr2/d;->b:Landroid/content/Context;

    iget-object v1, p0, Lr2/e;->i:Lr2/e$a;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public final f()Lp2/b;
    .registers 10

    iget-object v0, p0, Lr2/e;->g:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v4

    if-eqz v4, :cond_12

    const/4 v4, 0x1

    goto :goto_13

    :cond_12
    const/4 v4, 0x0

    :goto_13
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-ge v5, v6, :cond_1b

    :cond_19
    :goto_19
    const/4 v5, 0x0

    goto :goto_40

    :cond_1b
    :try_start_1b
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    if-eqz v5, :cond_19

    const/16 v6, 0x10

    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v5
    :try_end_2b
    .catch Ljava/lang/SecurityException; {:try_start_1b .. :try_end_2b} :catch_2f

    if-eqz v5, :cond_19

    const/4 v5, 0x1

    goto :goto_40

    :catch_2f
    move-exception v5

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Throwable;

    aput-object v5, v7, v2

    sget-object v5, Lr2/e;->j:Ljava/lang/String;

    const-string v8, "Unable to validate active network"

    invoke-virtual {v6, v5, v8, v7}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    goto :goto_19

    :goto_40
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result v0

    if-eqz v1, :cond_4d

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isRoaming()Z

    move-result v1

    if-nez v1, :cond_4d

    const/4 v2, 0x1

    :cond_4d
    new-instance v1, Lp2/b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-boolean v4, v1, Lp2/b;->a:Z

    iput-boolean v5, v1, Lp2/b;->b:Z

    iput-boolean v0, v1, Lp2/b;->c:Z

    iput-boolean v2, v1, Lp2/b;->d:Z

    return-object v1
.end method

###### Class r2.e.a (r2.e$a)
.class public final Lr2/e$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lr2/e;


# direct methods
.method public constructor <init>(Lr2/e;)V
    .registers 2

    iput-object p1, p0, Lr2/e$a;->a:Lr2/e;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    if-eqz p2, :cond_2a

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_9

    goto :goto_2a

    :cond_9
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    sget-object p2, Lr2/e;->j:Ljava/lang/String;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Throwable;

    invoke-virtual {p1, p2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object p1, p0, Lr2/e$a;->a:Lr2/e;

    invoke-virtual {p1}, Lr2/e;->f()Lp2/b;

    move-result-object p2

    invoke-virtual {p1, p2}, Lr2/d;->c(Ljava/lang/Object;)V

    :cond_2a
    :goto_2a
    return-void
.end method

###### Class r2.e.b (r2.e$b)
.class public final Lr2/e$b;
.super Landroid/net/ConnectivityManager$NetworkCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lr2/e;


# direct methods
.method public constructor <init>(Lr2/e;)V
    .registers 2

    iput-object p1, p0, Lr2/e$b;->a:Lr2/e;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 4

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    sget-object v0, Lr2/e;->j:Ljava/lang/String;

    invoke-static {p2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Throwable;

    invoke-virtual {p1, p2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object p1, p0, Lr2/e$b;->a:Lr2/e;

    invoke-virtual {p1}, Lr2/e;->f()Lp2/b;

    move-result-object p2

    invoke-virtual {p1, p2}, Lr2/d;->c(Ljava/lang/Object;)V

    return-void
.end method

.method public final onLost(Landroid/net/Network;)V
    .registers 3

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    sget-object v0, Lr2/e;->j:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Throwable;

    invoke-virtual {p1, v0}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object p1, p0, Lr2/e$b;->a:Lr2/e;

    invoke-virtual {p1}, Lr2/e;->f()Lp2/b;

    move-result-object v0

    invoke-virtual {p1, v0}, Lr2/d;->c(Ljava/lang/Object;)V

    return-void
.end method
