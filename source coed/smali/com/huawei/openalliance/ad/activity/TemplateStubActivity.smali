###### Class com.huawei.openalliance.ad.activity.TemplateStubActivity (com.huawei.openalliance.ad.activity.TemplateStubActivity)
.class public Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;
.super Lcom/huawei/openalliance/ad/activity/c;


# static fields
.field private static final Code:Ljava/lang/String; = "TemplateStubActivity"

.field private static I:Lcom/huawei/openalliance/ad/inter/data/AdContentData;


# instance fields
.field private B:Z

.field private V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

.field private Z:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/c;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->B:Z

    return-void
.end method

.method private B()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onDestroy()V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    return-void

    :catchall_8
    move-exception v0

    goto :goto_b

    :cond_a
    return-void

    :goto_b
    const-string v1, "TemplateStubActivity"

    const-string v2, "onDestroy failed: "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method private Code(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-eqz v0, :cond_22

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->sendCommand(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p1

    :catchall_9
    move-exception p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    const-string p1, "TemplateStubActivity"

    const-string p2, "%s failed: %s "

    invoke-static {p1, p2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_22
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic Code()Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->I:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object v0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V()V

    return-void
.end method

.method private static Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->I:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Z:Landroid/view/View;

    return-object p0
.end method

.method private I()V
    .registers 4

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/high16 v2, 0x8000000

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_4c

    :try_start_18
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v1, v0, :cond_4c

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-static {v0, v1}, La9/a;->g(Landroid/view/WindowManager$LayoutParams;I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_37
    .catchall {:try_start_18 .. :try_end_37} :catchall_38

    return-void

    :catchall_38
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "set CutoutMode error:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "TemplateStubActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4c
    return-void
.end method

.method private V()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    const/4 v0, 0x0

    sget v1, Lcom/huawei/hms/ads/base/R$anim;->hiad_anim_fade_out:I

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Z()V

    return-void
.end method

.method private Z()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->getView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Z:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return-void

    :catchall_14
    move-exception v0

    goto :goto_17

    :cond_16
    return-void

    :goto_17
    const-string v1, "TemplateStubActivity"

    const-string v2, "plugRemoteView "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/activity/c;->onBackPressed()V

    const/4 v0, 0x0

    sget v1, Lcom/huawei/hms/ads/base/R$anim;->hiad_anim_fade_out:I

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 11

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/activity/c;->onCreate(Landroid/os/Bundle;)V

    new-instance p1, Lcom/huawei/openalliance/ad/utils/SafeIntent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/utils/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string v0, "content"

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v1, v4, v3}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/bb;->V(Landroid/content/Context;)Z

    move-result v3

    const/4 v4, 0x1

    const-string v5, "TemplateStubActivity"

    if-eqz v3, :cond_42

    const-string v3, "screen locked"

    invoke-static {v5, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object v3

    sget-object v6, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->I:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v3, v6, v4}, Lcom/huawei/hms/ads/jk;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    :cond_42
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/hms/ads/g;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v3

    if-eqz v3, :cond_9a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->I()V

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v7, "filePath"

    invoke-virtual {p1, v7}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_60
    invoke-static {p0}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v0

    const-string v1, "viewType"

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {v3, v0, p1, v1}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newRemoteViewDelegate(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;Landroid/os/Bundle;)Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    invoke-interface {p1, v6}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onCreate(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    new-instance v0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$a;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$a;-><init>(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->setCallback(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V

    new-instance p1, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;-><init>(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V
    :try_end_86
    .catchall {:try_start_60 .. :try_end_86} :catchall_87

    goto :goto_99

    :catchall_87
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "create remoteViewDelegate err: %s"

    invoke-static {v5, p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_99
    return-void

    :cond_9a
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object p1

    sget-object v0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->I:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Lcom/huawei/hms/ads/jk;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    return-void
.end method

.method public onDestroy()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/activity/c;->onDestroy()V

    const-string v0, "TemplateStubActivity"

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->B()V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->I:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/jk;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public onPause()V
    .registers 4

    invoke-super {p0}, Lcom/huawei/openalliance/ad/activity/c;->onPause()V

    const-string v0, "onPause"

    const-string v1, "TemplateStubActivity"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->B:Z

    :try_start_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-eqz v0, :cond_17

    invoke-interface {v0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onPause()V
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_15

    return-void

    :catchall_15
    move-exception v0

    goto :goto_18

    :cond_17
    return-void

    :goto_18
    const-string v2, "onPause "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onRestart()V
    .registers 4

    invoke-super {p0}, Lcom/huawei/openalliance/ad/activity/c;->onRestart()V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->B:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "TemplateStubActivity"

    const-string v2, "onRestart, hasPause= %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->B:Z

    if-eqz v1, :cond_1d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    :cond_1d
    :try_start_1d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-eqz v1, :cond_27

    invoke-interface {v1}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onRestart()V
    :try_end_24
    .catchall {:try_start_1d .. :try_end_24} :catchall_25

    return-void

    :catchall_25
    move-exception v1

    goto :goto_28

    :cond_27
    return-void

    :goto_28
    const-string v2, "onRestart "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onResume()V
    .registers 4

    invoke-super {p0}, Lcom/huawei/openalliance/ad/activity/c;->onResume()V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->B:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "TemplateStubActivity"

    const-string v2, "onResume, hasPause= %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->B:Z

    if-eqz v1, :cond_1d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    :cond_1d
    :try_start_1d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-eqz v1, :cond_27

    invoke-interface {v1}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onResume()V
    :try_end_24
    .catchall {:try_start_1d .. :try_end_24} :catchall_25

    return-void

    :catchall_25
    move-exception v1

    goto :goto_28

    :cond_27
    return-void

    :goto_28
    const-string v2, "onResume "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStart()V
    .registers 4

    invoke-super {p0}, Lcom/huawei/openalliance/ad/activity/c;->onStart()V

    :try_start_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onStart()V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    return-void

    :catchall_b
    move-exception v0

    goto :goto_e

    :cond_d
    return-void

    :goto_e
    const-string v1, "TemplateStubActivity"

    const-string v2, "onStart "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onStop()V
    .registers 4

    invoke-super {p0}, Lcom/huawei/openalliance/ad/activity/c;->onStop()V

    const-string v0, "onStop"

    const-string v1, "TemplateStubActivity"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-eqz v0, :cond_18

    invoke-interface {v0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onStop()V
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_12

    goto :goto_18

    :catchall_12
    move-exception v0

    const-string v2, "onStop "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_18
    :goto_18
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.activity.TemplateStubActivity.AnonymousClass1 (com.huawei.openalliance.ad.activity.TemplateStubActivity$1)
.class Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->V(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;

    const-string v1, "start"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->I(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/view/View;Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/base/R$anim;->hiad_anim_fade_in:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->I(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.activity.TemplateStubActivity.a (com.huawei.openalliance.ad.activity.TemplateStubActivity$a)
.class Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$a;
.super Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private V:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$a;->V:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "TemplateStubActivity"

    const-string v4, "onCallResult method: %s"

    invoke-static {v3, v4, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity$a;->V:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, -0x1

    sparse-switch v3, :sswitch_data_f4

    :goto_20
    const/4 v0, -0x1

    goto :goto_61

    :sswitch_22
    const-string v0, "dismiss"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2b

    goto :goto_20

    :cond_2b
    const/4 v0, 0x5

    goto :goto_61

    :sswitch_2d
    const-string v0, "close"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_36

    goto :goto_20

    :cond_36
    const/4 v0, 0x4

    goto :goto_61

    :sswitch_38
    const-string v0, "click"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_41

    goto :goto_20

    :cond_41
    const/4 v0, 0x3

    goto :goto_61

    :sswitch_43
    const-string v0, "show"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4c

    goto :goto_20

    :cond_4c
    const/4 v0, 0x2

    goto :goto_61

    :sswitch_4e
    const-string v2, "fail"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_61

    goto :goto_20

    :sswitch_57
    const-string v0, "complete"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_60

    goto :goto_20

    :cond_60
    const/4 v0, 0x0

    :cond_61
    :goto_61
    packed-switch v0, :pswitch_data_10e

    goto/16 :goto_f3

    :pswitch_66
    if-eqz v1, :cond_f3

    invoke-static {v1}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jk;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void

    :pswitch_7b
    if-eqz v1, :cond_f3

    invoke-static {v1}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/huawei/hms/ads/jk;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Landroid/os/Bundle;)V

    return-void

    :pswitch_90
    if-eqz v1, :cond_f3

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v0, p2, v2}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Landroid/os/Bundle;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_f3

    invoke-static {v1}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V

    return-void

    :pswitch_b0
    if-eqz v1, :cond_f3

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/huawei/hms/ads/jk;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    return-void

    :pswitch_ca
    if-eqz v1, :cond_f3

    invoke-static {v1}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/huawei/hms/ads/jk;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Landroid/os/Bundle;)V

    return-void

    :pswitch_df
    if-eqz v1, :cond_f3

    invoke-static {v1}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code(Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;)V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/activity/TemplateStubActivity;->Code()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/huawei/hms/ads/jk;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Landroid/os/Bundle;)V

    :cond_f3
    :goto_f3
    return-void

    :sswitch_data_f4
    .sparse-switch
        -0x23bacec7 -> :sswitch_57
        0x2fd71e -> :sswitch_4e
        0x35dafd -> :sswitch_43
        0x5a5c588 -> :sswitch_38
        0x5a5ddf8 -> :sswitch_2d
        0x63a3b28a -> :sswitch_22
    .end sparse-switch

    :pswitch_data_10e
    .packed-switch 0x0
        :pswitch_df
        :pswitch_ca
        :pswitch_b0
        :pswitch_90
        :pswitch_7b
        :pswitch_66
    .end packed-switch
.end method
