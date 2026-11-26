###### Class com.huawei.openalliance.ad.ppskit.views.web.f (com.huawei.openalliance.ad.ppskit.views.web.f)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/f;
.super Landroid/webkit/WebViewClient;


# static fields
.field private static final a:Ljava/lang/String; = "f"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method public static synthetic b()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/f;->a:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/webkit/WebView;)V
    .registers 2

    return-void
.end method

.method public a(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .registers 4

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/views/web/f;->a:Ljava/lang/String;

    const-string p3, "handleSslError"

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/views/web/f$2;

    invoke-direct {p3, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/f$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/f;Landroid/webkit/WebView;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .registers 7

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/f;->a:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p3, v1, v2

    const-string v2, "onReceivedSslError %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p1, :cond_15

    if-eqz p2, :cond_44

    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    return-void

    :cond_15
    :try_start_15
    const-string v1, "WebView ssl check"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;

    invoke-direct {v2, p0, p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/f;Landroid/webkit/SslErrorHandler;Landroid/webkit/WebView;Landroid/net/http/SslError;)V

    invoke-static {p2, p3, v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/h;->a(Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;)V
    :try_end_2e
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_15 .. :try_end_2e} :catch_31
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p1

    goto :goto_32

    :catch_31
    move-exception p1

    :goto_32
    sget-object p3, Lcom/huawei/openalliance/ad/ppskit/views/web/f;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_44

    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    :cond_44
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .registers 3

    const/4 p1, 0x1

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.f.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.web.f$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/web/i$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/webkit/SslErrorHandler;

.field final synthetic b:Landroid/webkit/WebView;

.field final synthetic c:Landroid/net/http/SslError;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/views/web/f;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/f;Landroid/webkit/SslErrorHandler;Landroid/webkit/WebView;Landroid/net/http/SslError;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;->d:Lcom/huawei/openalliance/ad/ppskit/views/web/f;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;->a:Landroid/webkit/SslErrorHandler;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;->b:Landroid/webkit/WebView;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;->c:Landroid/net/http/SslError;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/views/web/f;->b()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "onProceed:%s"

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/views/web/f;->b()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "onCancel:%s"

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.f.AnonymousClass1.RunnableC01751 (com.huawei.openalliance.ad.ppskit.views.web.f$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;->a:Landroid/webkit/SslErrorHandler;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/webkit/SslErrorHandler;->proceed()V

    :cond_9
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.f.AnonymousClass1.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.web.f$1$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;->d:Lcom/huawei/openalliance/ad/ppskit/views/web/f;

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;->b:Landroid/webkit/WebView;

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;->a:Landroid/webkit/SslErrorHandler;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$1;->c:Landroid/net/http/SslError;

    invoke-virtual {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/f;->a(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.f.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.web.f$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/f$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/webkit/WebView;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/web/f;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/f;Landroid/webkit/WebView;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/f;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$2;->a:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/f;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/f$2;->a:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/f;->a(Landroid/webkit/WebView;)V

    return-void
.end method
