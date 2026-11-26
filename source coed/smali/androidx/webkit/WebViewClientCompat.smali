###### Class androidx.webkit.WebViewClientCompat (androidx.webkit.WebViewClientCompat)
.class public Landroidx/webkit/WebViewClientCompat;
.super Landroid/webkit/WebViewClient;

# interfaces
.implements Lorg/chromium/support_lib_boundary/WebViewClientBoundaryInterface;


# static fields
.field private static final sSupportedFeatures:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const-string v0, "SHOULD_OVERRIDE_WITH_REDIRECTS"

    const-string v1, "SAFE_BROWSING_HIT"

    const-string v2, "VISUAL_STATE_CALLBACK"

    const-string v3, "RECEIVE_WEB_RESOURCE_ERROR"

    const-string v4, "RECEIVE_HTTP_ERROR"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/webkit/WebViewClientCompat;->sSupportedFeatures:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public final getSupportedFeatures()[Ljava/lang/String;
    .registers 2

    sget-object v0, Landroidx/webkit/WebViewClientCompat;->sSupportedFeatures:[Ljava/lang/String;

    return-object v0
.end method

.method public onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public final onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_7

    return-void

    :cond_7
    new-instance v0, Lj2/q;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p3, v0, Lj2/q;->a:Landroid/webkit/WebResourceError;

    invoke-virtual {p0, p1, p2, v0}, Landroidx/webkit/WebViewClientCompat;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Li2/f;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Li2/f;)V
    .registers 8

    const-string v0, "WEB_RESOURCE_ERROR_GET_CODE"

    invoke-static {v0}, Lag/w;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_bf

    const-string v0, "WEB_RESOURCE_ERROR_GET_DESCRIPTION"

    invoke-static {v0}, Lag/w;->h(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_bf

    :cond_12
    invoke-static {p2}, Lj2/b;->b(Landroid/webkit/WebResourceRequest;)Z

    move-result v0

    if-eqz v0, :cond_bf

    check-cast p3, Lj2/q;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lj2/r;->b:Lj2/a$b;

    invoke-virtual {v0}, Lj2/a$b;->b()Z

    move-result v1

    const-class v2, Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    if-eqz v1, :cond_40

    iget-object v0, p3, Lj2/q;->a:Landroid/webkit/WebResourceError;

    if-nez v0, :cond_39

    sget-object v0, Lj2/s$a;->a:Lj2/u;

    iget-object v1, p3, Lj2/q;->b:Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    invoke-static {v1}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lj2/u;->c(Ljava/lang/reflect/InvocationHandler;)Landroid/webkit/WebResourceError;

    move-result-object v0

    iput-object v0, p3, Lj2/q;->a:Landroid/webkit/WebResourceError;

    :cond_39
    iget-object v0, p3, Lj2/q;->a:Landroid/webkit/WebResourceError;

    invoke-static {v0}, Lj2/e;->f(Landroid/webkit/WebResourceError;)I

    move-result v0

    goto :goto_62

    :cond_40
    invoke-virtual {v0}, Lj2/a;->c()Z

    move-result v0

    if-eqz v0, :cond_ba

    iget-object v0, p3, Lj2/q;->b:Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    if-nez v0, :cond_5c

    sget-object v0, Lj2/s$a;->a:Lj2/u;

    iget-object v1, p3, Lj2/q;->a:Landroid/webkit/WebResourceError;

    iget-object v0, v0, Lj2/u;->a:Lorg/chromium/support_lib_boundary/WebkitToCompatConverterBoundaryInterface;

    invoke-interface {v0, v1}, Lorg/chromium/support_lib_boundary/WebkitToCompatConverterBoundaryInterface;->convertWebResourceError(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object v0

    invoke-static {v2, v0}, Lxd/a;->a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    iput-object v0, p3, Lj2/q;->b:Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    :cond_5c
    iget-object v0, p3, Lj2/q;->b:Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    invoke-interface {v0}, Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;->getErrorCode()I

    move-result v0

    :goto_62
    sget-object v1, Lj2/r;->a:Lj2/a$b;

    invoke-virtual {v1}, Lj2/a$b;->b()Z

    move-result v3

    if-eqz v3, :cond_83

    iget-object v1, p3, Lj2/q;->a:Landroid/webkit/WebResourceError;

    if-nez v1, :cond_7c

    sget-object v1, Lj2/s$a;->a:Lj2/u;

    iget-object v2, p3, Lj2/q;->b:Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    invoke-static {v2}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lj2/u;->c(Ljava/lang/reflect/InvocationHandler;)Landroid/webkit/WebResourceError;

    move-result-object v1

    iput-object v1, p3, Lj2/q;->a:Landroid/webkit/WebResourceError;

    :cond_7c
    iget-object p3, p3, Lj2/q;->a:Landroid/webkit/WebResourceError;

    invoke-static {p3}, Lj2/e;->e(Landroid/webkit/WebResourceError;)Ljava/lang/CharSequence;

    move-result-object p3

    goto :goto_a5

    :cond_83
    invoke-virtual {v1}, Lj2/a;->c()Z

    move-result v1

    if-eqz v1, :cond_b5

    iget-object v1, p3, Lj2/q;->b:Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    if-nez v1, :cond_9f

    sget-object v1, Lj2/s$a;->a:Lj2/u;

    iget-object v3, p3, Lj2/q;->a:Landroid/webkit/WebResourceError;

    iget-object v1, v1, Lj2/u;->a:Lorg/chromium/support_lib_boundary/WebkitToCompatConverterBoundaryInterface;

    invoke-interface {v1, v3}, Lorg/chromium/support_lib_boundary/WebkitToCompatConverterBoundaryInterface;->convertWebResourceError(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object v1

    invoke-static {v2, v1}, Lxd/a;->a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    iput-object v1, p3, Lj2/q;->b:Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    :cond_9f
    iget-object p3, p3, Lj2/q;->b:Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    invoke-interface {p3}, Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;->getDescription()Ljava/lang/CharSequence;

    move-result-object p3

    :goto_a5
    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2}, Lj2/b;->a(Landroid/webkit/WebResourceRequest;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p3, p2}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_b5
    invoke-static {}, Lj2/r;->a()Ljava/lang/UnsupportedOperationException;

    move-result-object p1

    throw p1

    :cond_ba
    invoke-static {}, Lj2/r;->a()Ljava/lang/UnsupportedOperationException;

    move-result-object p1

    throw p1

    :cond_bf
    :goto_bf
    return-void
.end method

.method public final onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Ljava/lang/reflect/InvocationHandler;)V
    .registers 6

    new-instance v0, Lj2/q;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-class v1, Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    invoke-static {v1, p3}, Lxd/a;->a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    iput-object p3, v0, Lj2/q;->b:Lorg/chromium/support_lib_boundary/WebResourceErrorBoundaryInterface;

    invoke-virtual {p0, p1, p2, v0}, Landroidx/webkit/WebViewClientCompat;->onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Li2/f;)V

    return-void
.end method

.method public onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V
    .registers 4

    return-void
.end method

.method public final onSafeBrowsingHit(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;ILandroid/webkit/SafeBrowsingResponse;)V
    .registers 6

    new-instance v0, Lj2/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p4, v0, Lj2/m;->a:Landroid/webkit/SafeBrowsingResponse;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroidx/webkit/WebViewClientCompat;->onSafeBrowsingHit(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;ILi2/b;)V

    return-void
.end method

.method public onSafeBrowsingHit(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;ILi2/b;)V
    .registers 5

    const-string p1, "SAFE_BROWSING_RESPONSE_SHOW_INTERSTITIAL"

    invoke-static {p1}, Lag/w;->h(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_57

    check-cast p4, Lj2/m;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lj2/r;->c:Lj2/a$f;

    invoke-virtual {p1}, Lj2/a$f;->b()Z

    move-result p2

    const/4 p3, 0x1

    if-eqz p2, :cond_2e

    iget-object p1, p4, Lj2/m;->a:Landroid/webkit/SafeBrowsingResponse;

    if-nez p1, :cond_28

    sget-object p1, Lj2/s$a;->a:Lj2/u;

    iget-object p2, p4, Lj2/m;->b:Lorg/chromium/support_lib_boundary/SafeBrowsingResponseBoundaryInterface;

    invoke-static {p2}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lj2/u;->a(Ljava/lang/reflect/InvocationHandler;)Landroid/webkit/SafeBrowsingResponse;

    move-result-object p1

    iput-object p1, p4, Lj2/m;->a:Landroid/webkit/SafeBrowsingResponse;

    :cond_28
    iget-object p1, p4, Lj2/m;->a:Landroid/webkit/SafeBrowsingResponse;

    invoke-static {p1, p3}, Lj2/g;->e(Landroid/webkit/SafeBrowsingResponse;Z)V

    return-void

    :cond_2e
    invoke-virtual {p1}, Lj2/a;->c()Z

    move-result p1

    if-eqz p1, :cond_52

    iget-object p1, p4, Lj2/m;->b:Lorg/chromium/support_lib_boundary/SafeBrowsingResponseBoundaryInterface;

    if-nez p1, :cond_4c

    sget-object p1, Lj2/s$a;->a:Lj2/u;

    iget-object p2, p4, Lj2/m;->a:Landroid/webkit/SafeBrowsingResponse;

    iget-object p1, p1, Lj2/u;->a:Lorg/chromium/support_lib_boundary/WebkitToCompatConverterBoundaryInterface;

    invoke-interface {p1, p2}, Lorg/chromium/support_lib_boundary/WebkitToCompatConverterBoundaryInterface;->convertSafeBrowsingResponse(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object p1

    const-class p2, Lorg/chromium/support_lib_boundary/SafeBrowsingResponseBoundaryInterface;

    invoke-static {p2, p1}, Lxd/a;->a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/chromium/support_lib_boundary/SafeBrowsingResponseBoundaryInterface;

    iput-object p1, p4, Lj2/m;->b:Lorg/chromium/support_lib_boundary/SafeBrowsingResponseBoundaryInterface;

    :cond_4c
    iget-object p1, p4, Lj2/m;->b:Lorg/chromium/support_lib_boundary/SafeBrowsingResponseBoundaryInterface;

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    return-void

    :cond_52
    invoke-static {}, Lj2/r;->a()Ljava/lang/UnsupportedOperationException;

    move-result-object p1

    throw p1

    :cond_57
    invoke-static {}, Lj2/r;->a()Ljava/lang/UnsupportedOperationException;

    move-result-object p1

    throw p1
.end method

.method public final onSafeBrowsingHit(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;ILjava/lang/reflect/InvocationHandler;)V
    .registers 7

    new-instance v0, Lj2/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-class v1, Lorg/chromium/support_lib_boundary/SafeBrowsingResponseBoundaryInterface;

    invoke-static {v1, p4}, Lxd/a;->a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lorg/chromium/support_lib_boundary/SafeBrowsingResponseBoundaryInterface;

    iput-object p4, v0, Lj2/m;->b:Lorg/chromium/support_lib_boundary/SafeBrowsingResponseBoundaryInterface;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroidx/webkit/WebViewClientCompat;->onSafeBrowsingHit(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;ILi2/b;)V

    return-void
.end method

.method public onWebAuthnIntent(Landroid/webkit/WebView;Landroid/app/PendingIntent;Ljava/lang/reflect/InvocationHandler;)Z
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 3

    invoke-static {p2}, Lj2/b;->a(Landroid/webkit/WebResourceRequest;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
