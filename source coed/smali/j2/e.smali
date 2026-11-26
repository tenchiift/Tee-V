###### Class j2.e (j2.e)
.class public final Lj2/e;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/webkit/WebMessagePort;)V
    .registers 1

    invoke-virtual {p0}, Landroid/webkit/WebMessagePort;->close()V

    return-void
.end method

.method public static b(Li2/d;)Landroid/webkit/WebMessage;
    .registers 8

    invoke-static {}, Lj2/d;->a()V

    iget-object v0, p0, Li2/d;->b:Ljava/lang/String;

    iget-object p0, p0, Li2/d;->a:[Li2/e;

    if-nez p0, :cond_b

    const/4 p0, 0x0

    goto :goto_2f

    :cond_b
    array-length v1, p0

    new-array v2, v1, [Landroid/webkit/WebMessagePort;

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v1, :cond_2e

    aget-object v4, p0, v3

    check-cast v4, Lj2/p;

    iget-object v5, v4, Lj2/p;->a:Landroid/webkit/WebMessagePort;

    if-nez v5, :cond_27

    sget-object v5, Lj2/s$a;->a:Lj2/u;

    iget-object v6, v4, Lj2/p;->b:Lorg/chromium/support_lib_boundary/WebMessagePortBoundaryInterface;

    invoke-static {v6}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object v6

    invoke-virtual {v5, v6}, Lj2/u;->b(Ljava/lang/reflect/InvocationHandler;)Landroid/webkit/WebMessagePort;

    move-result-object v5

    iput-object v5, v4, Lj2/p;->a:Landroid/webkit/WebMessagePort;

    :cond_27
    iget-object v4, v4, Lj2/p;->a:Landroid/webkit/WebMessagePort;

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_2e
    move-object p0, v2

    :goto_2f
    invoke-static {v0, p0}, Lj2/c;->a(Ljava/lang/String;[Landroid/webkit/WebMessagePort;)Landroid/webkit/WebMessage;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/webkit/WebView;)[Landroid/webkit/WebMessagePort;
    .registers 1

    invoke-virtual {p0}, Landroid/webkit/WebView;->createWebMessageChannel()[Landroid/webkit/WebMessagePort;

    move-result-object p0

    return-object p0
.end method

.method public static d(Landroid/webkit/WebMessage;)Li2/d;
    .registers 7

    new-instance v0, Li2/d;

    invoke-virtual {p0}, Landroid/webkit/WebMessage;->getData()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/webkit/WebMessage;->getPorts()[Landroid/webkit/WebMessagePort;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    goto :goto_24

    :cond_e
    array-length v2, p0

    new-array v2, v2, [Li2/e;

    const/4 v3, 0x0

    :goto_12
    array-length v4, p0

    if-ge v3, v4, :cond_23

    new-instance v4, Lj2/p;

    aget-object v5, p0, v3

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v5, v4, Lj2/p;->a:Landroid/webkit/WebMessagePort;

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_23
    move-object p0, v2

    :goto_24
    invoke-direct {v0, v1, p0}, Li2/d;-><init>(Ljava/lang/String;[Li2/e;)V

    return-object v0
.end method

.method public static e(Landroid/webkit/WebResourceError;)Ljava/lang/CharSequence;
    .registers 1

    invoke-virtual {p0}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static f(Landroid/webkit/WebResourceError;)I
    .registers 1

    invoke-virtual {p0}, Landroid/webkit/WebResourceError;->getErrorCode()I

    move-result p0

    return p0
.end method

.method public static g(Landroid/webkit/WebSettings;)Z
    .registers 1

    invoke-virtual {p0}, Landroid/webkit/WebSettings;->getOffscreenPreRaster()Z

    move-result p0

    return p0
.end method

.method public static h(Landroid/webkit/WebMessagePort;Landroid/webkit/WebMessage;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/webkit/WebMessagePort;->postMessage(Landroid/webkit/WebMessage;)V

    return-void
.end method

.method public static i(Landroid/webkit/WebView;JLi2/g$a;)V
    .registers 4

    new-instance p3, Lj2/e$c;

    invoke-direct {p3}, Landroid/webkit/WebView$VisualStateCallback;-><init>()V

    invoke-virtual {p0, p1, p2, p3}, Landroid/webkit/WebView;->postVisualStateCallback(JLandroid/webkit/WebView$VisualStateCallback;)V

    return-void
.end method

.method public static j(Landroid/webkit/WebView;Landroid/webkit/WebMessage;Landroid/net/Uri;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Landroid/webkit/WebView;->postWebMessage(Landroid/webkit/WebMessage;Landroid/net/Uri;)V

    return-void
.end method

.method public static k(Landroid/webkit/WebSettings;Z)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/webkit/WebSettings;->setOffscreenPreRaster(Z)V

    return-void
.end method

.method public static l(Landroid/webkit/WebMessagePort;Li2/e$a;)V
    .registers 2

    new-instance p1, Lj2/e$a;

    invoke-direct {p1}, Landroid/webkit/WebMessagePort$WebMessageCallback;-><init>()V

    invoke-virtual {p0, p1}, Landroid/webkit/WebMessagePort;->setWebMessageCallback(Landroid/webkit/WebMessagePort$WebMessageCallback;)V

    return-void
.end method

.method public static m(Landroid/webkit/WebMessagePort;Li2/e$a;Landroid/os/Handler;)V
    .registers 3

    new-instance p1, Lj2/e$b;

    invoke-direct {p1}, Landroid/webkit/WebMessagePort$WebMessageCallback;-><init>()V

    invoke-virtual {p0, p1, p2}, Landroid/webkit/WebMessagePort;->setWebMessageCallback(Landroid/webkit/WebMessagePort$WebMessageCallback;Landroid/os/Handler;)V

    return-void
.end method

###### Class j2.e.a (j2.e$a)
.class public final Lj2/e$a;
.super Landroid/webkit/WebMessagePort$WebMessageCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final onMessage(Landroid/webkit/WebMessagePort;Landroid/webkit/WebMessage;)V
    .registers 3

    invoke-static {p2}, Lj2/e;->d(Landroid/webkit/WebMessage;)Li2/d;

    const/4 p1, 0x0

    throw p1
.end method

###### Class j2.e.b (j2.e$b)
.class public final Lj2/e$b;
.super Landroid/webkit/WebMessagePort$WebMessageCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final onMessage(Landroid/webkit/WebMessagePort;Landroid/webkit/WebMessage;)V
    .registers 3

    invoke-static {p2}, Lj2/e;->d(Landroid/webkit/WebMessage;)Li2/d;

    const/4 p1, 0x0

    throw p1
.end method

###### Class j2.e.c (j2.e$c)
.class public final Lj2/e$c;
.super Landroid/webkit/WebView$VisualStateCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final onComplete(J)V
    .registers 3

    const/4 p1, 0x0

    throw p1
.end method
