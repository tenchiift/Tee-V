###### Class com.huawei.hms.ads.jsb.PPSJsBridge (com.huawei.hms.ads.jsb.PPSJsBridge)
.class public Lcom/huawei/hms/ads/jsb/PPSJsBridge;
.super Lcom/huawei/hms/ads/jsbridge/a;


# static fields
.field private static a:Lcom/huawei/hms/ads/jsb/JsbConfig;


# instance fields
.field private b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation
.end field

.field private c:Lcom/huawei/hms/ads/jsb/IWebView;

.field private d:Z


# direct methods
.method public constructor <init>(Landroid/webkit/WebView;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/jsb/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0}, Lcom/huawei/hms/ads/jsbridge/a;-><init>()V

    if-eqz p1, :cond_11

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b(Landroid/webkit/WebView;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->a()V

    const-string v0, "_HwJSBridge"

    invoke-virtual {p1, p0, v0}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_11
    const-string p1, "webView object is null, cannot register it."

    invoke-static {p1}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/huawei/hms/ads/jsb/IWebView;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/jsb/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0}, Lcom/huawei/hms/ads/jsbridge/a;-><init>()V

    if-eqz p1, :cond_f

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b(Lcom/huawei/hms/ads/jsb/IWebView;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->a()V

    const-string v0, "_HwJSBridge"

    nop

    return-void

    :cond_f
    const-string p1, "webView object is null, cannot register it."

    invoke-static {p1}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->c()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->a:Lcom/huawei/hms/ads/jsb/JsbConfig;

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl;->initConfig(Landroid/content/Context;Lcom/huawei/hms/ads/jsb/JsbConfig;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/hms/ads/jsb/PPSJsBridge;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->a(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;-><init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/hms/ads/jsbridge/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V
    .registers 10

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_59

    if-eqz p4, :cond_23

    sget-object p4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string p4, "){"

    const-string p5, "("

    const-string v0, "if("

    invoke-static {v0, p1, p4, p1, p5}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, ")};"

    invoke-static {p4, p2, p5}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p3, :cond_56

    const-string p3, "delete window."

    invoke-static {p2, p3, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_56

    :cond_23
    if-nez p5, :cond_27

    const-string p5, ""

    :cond_27
    const-string p4, "var iframeEles=document.querySelectorAll(\'iframe\');if(iframeEles && iframeEles.length>0){for (let index = 0; index < iframeEles.length; index++) {var iframe = iframeEles[index];if (iframe &&iframe.contentWindow) {iframe.contentWindow.postMessage({ppsMsgType:1,data:"

    const-string v0, ",cb:\'"

    const-string v1, "\',complete:"

    invoke-static {p4, p2, v0, p1, v1}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",uuid:\'"

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\'},\'*\');}}};var myEvent = new CustomEvent(\"tmp\", {detail:{ppsMsgType:1,data:"

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4, p2, v0, p1, v1}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'}});window.dispatchEvent(myEvent);"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_56
    :goto_56
    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->a(Ljava/lang/String;)V

    :cond_59
    return-void
.end method

.method private b()Landroid/content/Context;
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->d:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->c:Lcom/huawei/hms/ads/jsb/IWebView;

    if-eqz v0, :cond_2b

    invoke-interface {v0}, Lcom/huawei/hms/ads/jsb/IWebView;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_13

    const-string v1, "custom webView context is null."

    invoke-static {v1}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    :cond_13
    return-object v0

    :cond_14
    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0

    :cond_2b
    const-string v0, "the webview context is null."

    invoke-static {v0}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static synthetic b(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Landroid/content/Context;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private b(Landroid/webkit/WebView;)V
    .registers 3

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private b(Lcom/huawei/hms/ads/jsb/IWebView;)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->d:Z

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->c:Lcom/huawei/hms/ads/jsb/IWebView;

    return-void
.end method

.method private c()Ljava/lang/String;
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->d:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->c:Lcom/huawei/hms/ads/jsb/IWebView;

    if-eqz v0, :cond_24

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/jsbridge/a;->a(Lcom/huawei/hms/ads/jsb/IWebView;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/jsbridge/a;->a(Landroid/webkit/WebView;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_24
    const/4 v0, 0x0

    return-object v0
.end method

.method public static synthetic c(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->d:Z

    return p0
.end method

.method public static synthetic d(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Lcom/huawei/hms/ads/jsb/IWebView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->c:Lcom/huawei/hms/ads/jsb/IWebView;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public static init(Lcom/huawei/hms/ads/jsb/JsbConfig;)V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/jsb/annotations/OuterVisible;
    .end annotation

    sput-object p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->a:Lcom/huawei/hms/ads/jsb/JsbConfig;

    return-void
.end method


# virtual methods
.method public destroy()V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/jsb/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->c:Lcom/huawei/hms/ads/jsb/IWebView;

    if-eqz v0, :cond_13

    const-string v1, "_HwJSBridge"

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/jsb/IWebView;->removeJavascriptInterface(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->c:Lcom/huawei/hms/ads/jsb/IWebView;

    :cond_13
    return-void
.end method

.method public invoke(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl;->invoke(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1b
    const-string p1, "this webView is destroyed"

    invoke-static {p1}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public invokeAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;

    move-object v1, p0

    move-object v3, p1

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;-><init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/hms/ads/jsbridge/a;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.jsb.PPSJsBridge.AnonymousClass1 (com.huawei.hms.ads.jsb.PPSJsBridge$1)
.class Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lorg/json/JSONObject;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/huawei/hms/ads/jsb/PPSJsBridge;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->e:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    iput-object p2, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->c:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->a:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    new-instance v3, Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->a:Ljava/lang/String;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "top"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v4, "uuid"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "url"

    iget-object v5, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->e:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    invoke-static {v5}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->a(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_26
    .catchall {:try_start_4 .. :try_end_26} :catchall_27

    goto :goto_2c

    :catchall_27
    const-string v3, "jsb response data error."

    invoke-static {v3}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    :goto_2c
    iget-object v3, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->e:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    invoke-static {v3}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->b(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Landroid/content/Context;

    move-result-object v3

    if-nez v3, :cond_39

    const-string v4, "invoke method param context is null."

    invoke-static {v4}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    :cond_39
    iget-object v4, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->b:Ljava/lang/String;

    new-instance v5, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;

    invoke-direct {v5, p0, v1, v2}, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;-><init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;ZLjava/lang/String;)V

    const-class v1, Ljava/lang/String;

    invoke-static {v3, v4, v0, v5, v1}, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl;->invoke(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.jsb.PPSJsBridge.AnonymousClass1.C01261 (com.huawei.hms.ads.jsb.PPSJsBridge$1$1)
.class Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;ZLjava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;->c:Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;

    iput-boolean p2, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;->a:Z

    iput-object p3, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "complete"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iget-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;->c:Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;

    iget-object p1, p1, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->c:Lorg/json/JSONObject;

    const-string v1, "code"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;->c:Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;

    iget-object p1, p1, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->c:Lorg/json/JSONObject;

    const-string v1, "data"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;->c:Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;

    iget-object p1, p1, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->c:Lorg/json/JSONObject;

    const-string v0, "msg"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;->c:Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;

    iget-object v2, p1, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->e:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    iget-object v3, p1, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->d:Ljava/lang/String;

    iget-object p1, p1, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1;->c:Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    iget-boolean v6, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;->a:Z

    iget-object v7, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$1$1;->b:Ljava/lang/String;

    invoke-static/range {v2 .. v7}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->a(Lcom/huawei/hms/ads/jsb/PPSJsBridge;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V
    :try_end_48
    .catchall {:try_start_0 .. :try_end_48} :catchall_49

    return-void

    :catchall_49
    const-string p1, "jsb response data error."

    invoke-static {p1}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.jsb.PPSJsBridge.AnonymousClass2 (com.huawei.hms.ads.jsb.PPSJsBridge$2)
.class Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/hms/ads/jsb/PPSJsBridge;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->b:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    iput-object p2, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->b:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    invoke-static {v0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->c(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Z

    move-result v0

    const-string v1, "please register a webView object to jsb."

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->b:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    invoke-static {v0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->d(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Lcom/huawei/hms/ads/jsb/IWebView;

    move-result-object v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->b:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    invoke-static {v0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->d(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Lcom/huawei/hms/ads/jsb/IWebView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->a:Ljava/lang/String;

    new-instance v2, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$1;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$1;-><init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;)V

    nop

    return-void

    :cond_21
    invoke-static {v1}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    return-void

    :cond_25
    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->b:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    invoke-static {v0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->e(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->b:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    invoke-static {v0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->e(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->b:Lcom/huawei/hms/ads/jsb/PPSJsBridge;

    invoke-static {v0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge;->e(Lcom/huawei/hms/ads/jsb/PPSJsBridge;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;->a:Ljava/lang/String;

    new-instance v2, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$2;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$2;-><init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    :cond_50
    invoke-static {v1}, Lcom/huawei/hms/ads/jsbridge/b;->b(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.jsb.PPSJsBridge.AnonymousClass2.AnonymousClass1 (com.huawei.hms.ads.jsb.PPSJsBridge$2$1)
.class Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$1;->a:Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public synthetic onReceiveValue(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$1;->a(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.jsb.PPSJsBridge.AnonymousClass2.C01272 (com.huawei.hms.ads.jsb.PPSJsBridge$2$2)
.class Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$2;->a:Lcom/huawei/hms/ads/jsb/PPSJsBridge$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public synthetic onReceiveValue(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/jsb/PPSJsBridge$2$2;->a(Ljava/lang/String;)V

    return-void
.end method
