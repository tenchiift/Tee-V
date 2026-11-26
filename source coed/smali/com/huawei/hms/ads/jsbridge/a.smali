###### Class com.huawei.hms.ads.jsbridge.a (com.huawei.hms.ads.jsbridge.a)
.class public Lcom/huawei/hms/ads/jsbridge/a;
.super Ljava/lang/Object;


# instance fields
.field private volatile a:Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/util/concurrent/FutureTask;)Ljava/util/concurrent/Future;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/FutureTask;",
            ")",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    invoke-virtual {p0}, Ljava/util/concurrent/FutureTask;->run()V

    return-object p0

    :cond_e
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object p0
.end method

.method public static a(Ljava/lang/Runnable;)V
    .registers 3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_e
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static b(Landroid/webkit/WebView;)Ljava/lang/String;
    .registers 4
    .param p0    # Landroid/webkit/WebView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/huawei/hms/ads/jsbridge/a$a;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/jsbridge/a$a;-><init>(Landroid/webkit/WebView;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    invoke-static {v0}, Lcom/huawei/hms/ads/jsbridge/a;->a(Ljava/util/concurrent/FutureTask;)Ljava/util/concurrent/Future;

    move-result-object p0

    :try_start_e
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-interface {p0, v1, v2, v0}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_18
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_e .. :try_end_18} :catch_19
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_18} :catch_19
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_e .. :try_end_18} :catch_19

    return-object p0

    :catch_19
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception will waiting: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    const-string p0, "exception or timeout while waiting for url"

    invoke-static {p0}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static b(Lcom/huawei/hms/ads/jsb/IWebView;)Ljava/lang/String;
    .registers 4
    .param p0    # Lcom/huawei/hms/ads/jsb/IWebView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/huawei/hms/ads/jsbridge/a$a;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/jsbridge/a$a;-><init>(Lcom/huawei/hms/ads/jsb/IWebView;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    invoke-static {v0}, Lcom/huawei/hms/ads/jsbridge/a;->a(Ljava/util/concurrent/FutureTask;)Ljava/util/concurrent/Future;

    move-result-object p0

    :try_start_e
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-interface {p0, v1, v2, v0}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_18
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_e .. :try_end_18} :catch_19
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_18} :catch_19
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_e .. :try_end_18} :catch_19

    return-object p0

    :catch_19
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception will waiting: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    const-string p0, "exception or timeout while waiting for url"

    invoke-static {p0}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public a(Landroid/webkit/WebView;)Ljava/lang/String;
    .registers 3
    .param p1    # Landroid/webkit/WebView;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    iget-object v0, p0, Lcom/huawei/hms/ads/jsbridge/a;->a:Ljava/lang/String;

    if-eqz v0, :cond_9

    return-object v0

    :cond_9
    const-string v0, "securityExtSetFrameUrl is null ,get url from native"

    invoke-static {v0}, Lcom/huawei/hms/ads/jsbridge/b;->a(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/hms/ads/jsbridge/a;->b(Landroid/webkit/WebView;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/huawei/hms/ads/jsb/IWebView;)Ljava/lang/String;
    .registers 3
    .param p1    # Lcom/huawei/hms/ads/jsb/IWebView;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    iget-object v0, p0, Lcom/huawei/hms/ads/jsbridge/a;->a:Ljava/lang/String;

    if-eqz v0, :cond_9

    return-object v0

    :cond_9
    invoke-static {p1}, Lcom/huawei/hms/ads/jsbridge/a;->b(Lcom/huawei/hms/ads/jsb/IWebView;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.hms.ads.jsbridge.a.CallableC0129a (com.huawei.hms.ads.jsbridge.a$a)
.class Lcom/huawei/hms/ads/jsbridge/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Lcom/huawei/hms/ads/jsb/IWebView;

.field private b:Landroid/webkit/WebView;

.field private c:Z


# direct methods
.method public constructor <init>(Landroid/webkit/WebView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/jsbridge/a$a;->b:Landroid/webkit/WebView;

    return-void
.end method

.method public constructor <init>(Lcom/huawei/hms/ads/jsb/IWebView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/jsbridge/a$a;->c:Z

    iput-object p1, p0, Lcom/huawei/hms/ads/jsbridge/a$a;->a:Lcom/huawei/hms/ads/jsb/IWebView;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/jsbridge/a$a;->c:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/jsbridge/a$a;->a:Lcom/huawei/hms/ads/jsb/IWebView;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/huawei/hms/ads/jsb/IWebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    iget-object v0, p0, Lcom/huawei/hms/ads/jsbridge/a$a;->b:Landroid/webkit/WebView;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_16
    const/4 v0, 0x0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/jsbridge/a$a;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
