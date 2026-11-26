###### Class com.huawei.openalliance.ad.ppskit.wh (com.huawei.openalliance.ad.ppskit.wh)
.class public Lcom/huawei/openalliance/ad/ppskit/wh;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "RemoteLoader"


# instance fields
.field private final b:Landroid/content/Context;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Lcom/huawei/openalliance/ad/ppskit/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->b:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/wh;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->b:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wh$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/wh$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/wh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/n;Ljava/lang/String;)V
    .registers 11

    const-string v0, "RemoteLoader"

    const-string v1, "webViewClient is null ?  "

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/wg;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/e;

    move-result-object v2

    if-eqz v2, :cond_7f

    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_e
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string v6, "accessToken"

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->c:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "callingPackage"

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->d:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "landPageUrl"

    invoke-virtual {v5, v6, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p2

    invoke-interface {v2, p2, v5}, Lcom/huawei/openalliance/ad/ppskit/e;->a(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Landroid/os/Bundle;)Lcom/huawei/openalliance/ad/ppskit/f;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->e:Lcom/huawei/openalliance/ad/ppskit/f;

    if-nez p2, :cond_3a

    const-string p1, "delegate is null"

    :goto_34
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_38
    move-exception p1

    goto :goto_6e

    :cond_3a
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/f;->b()Z

    move-result p2

    if-nez p2, :cond_43

    const-string p1, "delegate shouldOverrideUrlLoading false"

    goto :goto_34

    :cond_43
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->e:Lcom/huawei/openalliance/ad/ppskit/f;

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/f;->a()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p2

    if-nez p2, :cond_4e

    const-string p1, "remoteWrapper is null"

    goto :goto_34

    :cond_4e
    invoke-static {p2}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/webkit/WebViewClient;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p2, :cond_5d

    const/4 v1, 0x1

    goto :goto_5e

    :cond_5d
    const/4 v1, 0x0

    :goto_5e
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_7f

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/n;->a(Landroid/webkit/WebViewClient;)V
    :try_end_6d
    .catchall {:try_start_e .. :try_end_6d} :catchall_38

    return-void

    :goto_6e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v4, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "create VmallWebView err: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7f
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->c:Ljava/lang/String;

    return-void
.end method

.method public b()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->e:Lcom/huawei/openalliance/ad/ppskit/f;

    if-eqz v0, :cond_1e

    :try_start_4
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/f;->c()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "RemoteLoader"

    const-string v2, "onResume err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1e
    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->d:Ljava/lang/String;

    return-void
.end method

.method public c()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->e:Lcom/huawei/openalliance/ad/ppskit/f;

    if-eqz v0, :cond_1e

    :try_start_4
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/f;->d()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "RemoteLoader"

    const-string v2, "onPause err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1e
    return-void
.end method

.method public d()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wh;->e:Lcom/huawei/openalliance/ad/ppskit/f;

    if-eqz v0, :cond_1e

    :try_start_4
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/f;->e()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "RemoteLoader"

    const-string v2, "onDestroy err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.wh.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.wh$1)
.class Lcom/huawei/openalliance/ad/ppskit/wh$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/wh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/wh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wh$1;->a:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wh$1;->a:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/wh;->a(Lcom/huawei/openalliance/ad/ppskit/wh;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/as;->a(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wh$1;->a:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/wh;->a(Lcom/huawei/openalliance/ad/ppskit/wh;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/wg;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/e;

    return-void
.end method
