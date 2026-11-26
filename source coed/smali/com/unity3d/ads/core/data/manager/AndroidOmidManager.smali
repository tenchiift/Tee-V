###### Class com.unity3d.ads.core.data.manager.AndroidOmidManager (com.unity3d.ads.core.data.manager.AndroidOmidManager)
.class public final Lcom/unity3d/ads/core/data/manager/AndroidOmidManager;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/ads/core/data/manager/OmidManager;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public activate(Landroid/content/Context;)V
    .registers 7

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "Application Context cannot be null"

    invoke-static {p1, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lna/a;->a:Lna/b;

    iget-boolean v1, v0, Lna/b;->a:Z

    if-nez v1, :cond_9d

    const/4 v1, 0x1

    iput-boolean v1, v0, Lna/b;->a:Z

    invoke-static {}, Lqa/h;->b()Lqa/h;

    move-result-object v0

    iget-object v2, v0, Lqa/h;->b:Ljd/a;

    new-instance v2, Landroidx/lifecycle/s;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    new-instance v4, Lpa/a;

    invoke-direct {v4, v3, p1, v2, v0}, Lpa/a;-><init>(Landroid/os/Handler;Landroid/content/Context;Landroidx/lifecycle/s;Lqa/h;)V

    iput-object v4, v0, Lqa/h;->c:Lpa/a;

    instance-of v0, p1, Landroid/app/Application;

    if-eqz v0, :cond_35

    move-object v2, p1

    check-cast v2, Landroid/app/Application;

    sget-object v3, Lqa/b;->d:Lqa/b;

    invoke-virtual {v2, v3}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_35
    const-string v2, "uimode"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/UiModeManager;

    sput-object v2, Lb5/i;->b:Landroid/app/UiModeManager;

    sget-object v2, Lta/a;->a:Landroid/view/WindowManager;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    sput v2, Lta/a;->c:F

    const-string v2, "window"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    sput-object v2, Lta/a;->a:Landroid/view/WindowManager;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.media.action.HDMI_AUDIO_PLUG"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v3, Lta/b;

    invoke-direct {v3}, Landroid/content/BroadcastReceiver;-><init>()V

    invoke-virtual {p1, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    sget-object v2, Lqa/f;->b:Lqa/f;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iput-object v3, v2, Lqa/f;->a:Landroid/content/Context;

    sget-object v2, Lqa/a;->f:Lqa/a;

    iget-object v3, v2, Lqa/a;->d:Lqa/d;

    iget-boolean v4, v2, Lqa/a;->c:Z

    if-nez v4, :cond_9d

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v0, :cond_80

    check-cast p1, Landroid/app/Application;

    invoke-virtual {p1, v3}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_80
    iput-object v2, v3, Lqa/d;->c:Lqa/d$a;

    iput-boolean v1, v3, Lqa/d;->a:Z

    new-instance p1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {p1}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    invoke-static {p1}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    iget p1, p1, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v0, 0x64

    if-ne p1, v0, :cond_94

    const/4 p1, 0x1

    goto :goto_95

    :cond_94
    const/4 p1, 0x0

    :goto_95
    iput-boolean p1, v3, Lqa/d;->b:Z

    iget-boolean p1, v3, Lqa/d;->b:Z

    iput-boolean p1, v2, Lqa/a;->e:Z

    iput-boolean v1, v2, Lqa/a;->c:Z

    :cond_9d
    return-void
.end method

.method public createAdEvents(Loa/b;)Loa/a;
    .registers 4

    move-object v0, p1

    check-cast v0, Loa/l;

    const-string v1, "AdSession is null"

    invoke-static {p1, v1}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v0, Loa/l;->e:Lsa/a;

    iget-object v1, p1, Lsa/a;->c:Loa/a;

    if-nez v1, :cond_22

    iget-boolean v1, v0, Loa/l;->g:Z

    if-nez v1, :cond_1a

    new-instance v1, Loa/a;

    invoke-direct {v1, v0}, Loa/a;-><init>(Loa/l;)V

    iput-object v1, p1, Lsa/a;->c:Loa/a;

    return-object v1

    :cond_1a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "AdSession is finished"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_22
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "AdEvents already exists for AdSession"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createAdSession(Loa/c;Loa/d;)Loa/b;
    .registers 4

    sget-object v0, Lna/a;->a:Lna/b;

    iget-boolean v0, v0, Lna/b;->a:Z

    if-eqz v0, :cond_16

    const-string v0, "AdSessionConfiguration is null"

    invoke-static {p1, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "AdSessionContext is null"

    invoke-static {p2, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Loa/l;

    invoke-direct {v0, p1, p2}, Loa/l;-><init>(Loa/c;Loa/d;)V

    return-object v0

    :cond_16
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Method called before OM SDK activation"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createAdSessionConfiguration(Loa/f;Loa/g;Loa/i;Loa/i;Z)Loa/c;
    .registers 14

    const-string v0, "CreativeType is null"

    invoke-static {p1, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ImpressionType is null"

    invoke-static {p2, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Impression owner is null"

    invoke-static {p3, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Loa/i;->d:Loa/i;

    if-eq p3, v0, :cond_3c

    sget-object v0, Loa/f;->b:Loa/f;

    const-string v1, "ImpressionType/CreativeType can only be defined as DEFINED_BY_JAVASCRIPT if Impression Owner is JavaScript"

    sget-object v2, Loa/i;->b:Loa/i;

    if-ne p1, v0, :cond_24

    if-eq p3, v2, :cond_1e

    goto :goto_24

    :cond_1e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_24
    :goto_24
    sget-object v0, Loa/g;->b:Loa/g;

    if-ne p2, v0, :cond_31

    if-eq p3, v2, :cond_2b

    goto :goto_31

    :cond_2b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    :goto_31
    new-instance v2, Loa/c;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-direct/range {v2 .. v7}, Loa/c;-><init>(Loa/f;Loa/g;Loa/i;Loa/i;Z)V

    return-object v2

    :cond_3c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Impression owner is none"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createHtmlAdSessionContext(Loa/j;Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)Loa/d;
    .registers 11

    const-string v0, "Partner is null"

    invoke-static {p1, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "WebView is null"

    invoke-static {p2, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p4, :cond_1d

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x100

    if-gt v0, v1, :cond_15

    goto :goto_1d

    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "CustomReferenceData is greater than 256 characters"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1d
    :goto_1d
    new-instance v0, Loa/d;

    sget-object v5, Loa/e;->b:Loa/e;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Loa/d;-><init>(Loa/j;Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Loa/e;)V

    return-object v0
.end method

.method public createJavaScriptAdSessionContext(Loa/j;Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)Loa/d;
    .registers 11

    const-string v0, "Partner is null"

    invoke-static {p1, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "WebView is null"

    invoke-static {p2, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p4, :cond_1d

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x100

    if-gt v0, v1, :cond_15

    goto :goto_1d

    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "CustomReferenceData is greater than 256 characters"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1d
    :goto_1d
    new-instance v0, Loa/d;

    sget-object v5, Loa/e;->c:Loa/e;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Loa/d;-><init>(Loa/j;Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Loa/e;)V

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 2

    const-string v0, "1.4.9-Unity3d"

    return-object v0
.end method

.method public isActive()Z
    .registers 2

    sget-object v0, Lna/a;->a:Lna/b;

    iget-boolean v0, v0, Lna/b;->a:Z

    return v0
.end method
