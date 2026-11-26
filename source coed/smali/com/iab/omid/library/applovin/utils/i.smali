###### Class com.iab.omid.library.applovin.utils.i (com.iab.omid.library.applovin.utils.i)
.class public Lcom/iab/omid/library/applovin/utils/i;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4

    sget v0, Li2/g;->a:I

    sget-object v0, Lj2/r;->e:Lj2/a$d;

    invoke-virtual {v0}, Lj2/a;->c()Z

    move-result v0

    if-eqz v0, :cond_14

    sget-object v0, Lj2/s$b;->a:Lj2/t;

    invoke-interface {v0, p1}, Lj2/t;->createWebView(Landroid/webkit/WebView;)Lorg/chromium/support_lib_boundary/WebViewProviderBoundaryInterface;

    move-result-object p1

    invoke-interface {p1, p2}, Lorg/chromium/support_lib_boundary/WebViewProviderBoundaryInterface;->removeWebMessageListener(Ljava/lang/String;)V

    return-void

    :cond_14
    invoke-static {}, Lj2/r;->a()Ljava/lang/UnsupportedOperationException;

    move-result-object p1

    throw p1
.end method

.method public a(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;Li2/g$b;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Li2/g$b;",
            ")V"
        }
    .end annotation

    invoke-static {p1, p2, p3, p4}, Li2/g;->a(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;Li2/g$b;)V

    return-void
.end method
