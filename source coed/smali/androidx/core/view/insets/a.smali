###### Class androidx.core.view.insets.a (androidx.core.view.insets.a)
.class public final synthetic Landroidx/core/view/insets/a;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/t;
.implements Lq/a;
.implements Lcom/google/android/gms/tasks/OnSuccessListener;
.implements Li2/g$b;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Landroidx/core/view/insets/a;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Lt0/x0;)Lt0/x0;
    .registers 9

    iget-object p1, p0, Landroidx/core/view/insets/a;->a:Ljava/lang/Object;

    check-cast p1, Landroidx/core/view/insets/SystemBarStateMonitor;

    iget-object v0, p1, Landroidx/core/view/insets/SystemBarStateMonitor;->b:Ljava/util/ArrayList;

    iget-object v1, p2, Lt0/x0;->a:Lt0/x0$o;

    const/16 v2, 0x207

    invoke-virtual {v1, v2}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v3

    const/16 v4, 0x40

    invoke-virtual {v1, v4}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v5

    invoke-static {v3, v5}, Ll0/b;->b(Ll0/b;Ll0/b;)Ll0/b;

    move-result-object v3

    invoke-virtual {v1, v2}, Lt0/x0$o;->g(I)Ll0/b;

    move-result-object v2

    invoke-virtual {v1, v4}, Lt0/x0$o;->g(I)Ll0/b;

    move-result-object v1

    invoke-static {v2, v1}, Ll0/b;->b(Ll0/b;Ll0/b;)Ll0/b;

    move-result-object v1

    iget-object v2, p1, Landroidx/core/view/insets/SystemBarStateMonitor;->c:Ll0/b;

    invoke-virtual {v3, v2}, Ll0/b;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34

    iget-object v2, p1, Landroidx/core/view/insets/SystemBarStateMonitor;->d:Ll0/b;

    invoke-virtual {v1, v2}, Ll0/b;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4c

    :cond_34
    iput-object v3, p1, Landroidx/core/view/insets/SystemBarStateMonitor;->c:Ll0/b;

    iput-object v1, p1, Landroidx/core/view/insets/SystemBarStateMonitor;->d:Ll0/b;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_3e
    if-ltz p1, :cond_4c

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/core/view/insets/SystemBarStateMonitor$b;

    invoke-interface {v2, v3, v1}, Landroidx/core/view/insets/SystemBarStateMonitor$b;->d(Ll0/b;Ll0/b;)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_3e

    :cond_4c
    return-object p2
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Landroidx/core/view/insets/a;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->s(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public b(Lv0/d;ILandroid/os/Bundle;)Z
    .registers 11

    iget-object v0, p0, Landroidx/core/view/insets/a;->a:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/AppCompatEditText;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x19

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lt v1, v2, :cond_39

    and-int/2addr p2, v4

    if-eqz p2, :cond_39

    :try_start_f
    iget-object p2, p1, Lv0/d;->a:Lv0/d$c;

    invoke-interface {p2}, Lv0/d$c;->c()V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_14} :catch_30

    iget-object p2, p1, Lv0/d;->a:Lv0/d$c;

    invoke-interface {p2}, Lv0/d$c;->a()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Parcelable;

    if-nez p3, :cond_24

    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    goto :goto_2a

    :cond_24
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2, p3}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    move-object p3, v2

    :goto_2a
    const-string v2, "androidx.core.view.extra.INPUT_CONTENT_INFO"

    invoke-virtual {p3, v2, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto :goto_39

    :catch_30
    move-exception p1

    const-string p2, "InputConnectionCompat"

    const-string p3, "Can\'t insert content from IME; requestPermission() failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v3

    :cond_39
    :goto_39
    new-instance p2, Landroid/content/ClipData;

    iget-object p1, p1, Lv0/d;->a:Lv0/d$c;

    invoke-interface {p1}, Lv0/d$c;->getDescription()Landroid/content/ClipDescription;

    move-result-object v2

    new-instance v5, Landroid/content/ClipData$Item;

    invoke-interface {p1}, Lv0/d$c;->b()Landroid/net/Uri;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/content/ClipData$Item;-><init>(Landroid/net/Uri;)V

    invoke-direct {p2, v2, v5}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    const/16 v2, 0x1f

    const/4 v5, 0x2

    if-lt v1, v2, :cond_58

    new-instance v1, Lt0/d$a;

    invoke-direct {v1, p2, v5}, Lt0/d$a;-><init>(Landroid/content/ClipData;I)V

    goto :goto_61

    :cond_58
    new-instance v1, Lt0/d$c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object p2, v1, Lt0/d$c;->a:Landroid/content/ClipData;

    iput v5, v1, Lt0/d$c;->b:I

    :goto_61
    invoke-interface {p1}, Lv0/d$c;->d()Landroid/net/Uri;

    move-result-object p1

    invoke-interface {v1, p1}, Lt0/d$b;->a(Landroid/net/Uri;)V

    invoke-interface {v1, p3}, Lt0/d$b;->setExtras(Landroid/os/Bundle;)V

    invoke-interface {v1}, Lt0/d$b;->build()Lt0/d;

    move-result-object p1

    invoke-static {v0, p1}, Lt0/i0;->m(Landroid/view/View;Lt0/d;)Lt0/d;

    move-result-object p1

    if-nez p1, :cond_76

    return v4

    :cond_76
    return v3
.end method

.method public onPostMessage(Landroid/webkit/WebView;Li2/d;Landroid/net/Uri;ZLi2/a;)V
    .registers 13

    iget-object v0, p0, Landroidx/core/view/insets/a;->a:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/unity3d/services/core/webview/bridge/WebViewBridgeInterface;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/unity3d/services/core/webview/bridge/WebViewBridgeInterface;->onHandleCallback(Landroid/webkit/WebView;Li2/d;Landroid/net/Uri;ZLi2/a;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Landroidx/core/view/insets/a;->a:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    invoke-static {v0, p1}, Lcom/unity3d/ads/core/data/datasource/AndroidAppSetIdDataSource;->a(Lpc/l;Ljava/lang/Object;)V

    return-void
.end method
