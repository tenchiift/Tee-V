###### Class com.huawei.openalliance.ad.ppskit.views.web.c (com.huawei.openalliance.ad.ppskit.views.web.c)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/web/d$a;


# static fields
.field private static final a:Ljava/lang/String; = "PreloadWebView"

.field private static b:Lcom/huawei/openalliance/ad/ppskit/views/web/c; = null
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field

.field private static final c:[B

.field private static final i:I = 0x7d0

.field private static final j:I = 0x7d0


# instance fields
.field private d:Landroid/webkit/WebView;

.field private e:Lcom/huawei/openalliance/ad/ppskit/views/web/d;

.field private f:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/lang/String;

.field private h:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->c:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->f:Ljava/util/Map;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/d;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/d;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/d$a;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->e:Lcom/huawei/openalliance/ad/ppskit/views/web/d;

    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->d:Landroid/webkit/WebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dt;->a(Landroid/webkit/WebView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->d:Landroid/webkit/WebView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->d:Landroid/webkit/WebView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/web/c$a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/c$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;)V

    const-string v2, "HwPPS"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->n(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/views/web/c;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->c:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->g:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->b(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->f:Ljava/util/Map;

    return-object p0
.end method

.method private static b()V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->c:[B

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    monitor-exit v0

    return-void

    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    const-string v0, "webview_preload"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->J()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Landroid/content/Context;J)V

    const-wide/32 v1, 0x6400000

    invoke-virtual {v0, p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;J)V

    const/16 v1, 0x64

    invoke-virtual {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;I)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;

    invoke-direct {v1, p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;-><init>(Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ip;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->n(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->h:I

    return p0
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->d:Landroid/webkit/WebView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->d:Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->e:Lcom/huawei/openalliance/ad/ppskit/views/web/d;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->b()V

    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PreloadWebView"

    const-string v2, "preLoad: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->g:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->d:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->e:Lcom/huawei/openalliance/ad/ppskit/views/web/d;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->a()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->e:Lcom/huawei/openalliance/ad/ppskit/views/web/d;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/d;->b()V

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->h:I

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.c.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.web.c$1)
.class final Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/ip;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ip;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;->c:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    const-string v3, "webview_preload"

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    const/16 v3, 0x7d0

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(I)V

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(I)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;->b:Landroid/content/Context;

    invoke-direct {v3, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a()Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v0

    if-eqz v0, :cond_56

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_56

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;->c:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;->b:Landroid/content/Context;

    invoke-virtual {v3, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;->a:Ljava/lang/String;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v1

    aput-object v0, v4, v2

    const-string v0, "PreloadWebView"

    const-string v1, "download url is : %s , filePath is : %s"

    invoke-static {v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_56
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.c.a (com.huawei.openalliance.ad.ppskit.views.web.c$a)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/c$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/c$a;-><init>()V

    return-void
.end method


# virtual methods
.method public isPreload()Z
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "PreloadWebView"

    const-string v1, "isPreload:true"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.c.b (com.huawei.openalliance.ad.ppskit.views.web.c$b)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;
.super Lcom/huawei/openalliance/ad/ppskit/views/web/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/web/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/f;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 8

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PreloadWebView"

    const-string v4, "onLoadResource. url: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->b(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)Ljava/util/Map;

    move-result-object v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_25

    const/4 v2, 0x0

    goto :goto_3b

    :cond_25
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->b(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)Ljava/util/Map;

    move-result-object v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_3b
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dt;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_65

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->c(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)I

    move-result v4

    if-ge v2, v4, :cond_65

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->b(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)Ljava/util/Map;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/c$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/c;)Ljava/lang/String;

    move-result-object v3

    add-int/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_72

    :cond_65
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v3

    const-string v2, "don\'t download url: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_72
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
