###### Class com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity (com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;


# static fields
.field private static final A:Ljava/lang/String; = "android.permission.WRITE_SECURE_SETTINGS"

.field private static final B:Ljava/lang/String; = "com.huawei.intent.action.CLICK_STATUSBAR"

.field public static final a:Ljava/lang/String; = "huawei.permission.CLICK_STATUSBAR_BROADCAST"

.field public static final b:Ljava/lang/String; = "com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE"

.field protected static final c:I = 0x24

.field protected static final d:I = 0x10

.field protected static final e:I = 0x2

.field private static final w:Ljava/lang/String; = "BaseDialogActivity"

.field private static final z:I = 0x28


# instance fields
.field private C:Z

.field protected f:I

.field protected g:I

.field protected h:I

.field protected i:I

.field protected j:[I

.field protected k:[I

.field protected l:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field protected m:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

.field protected n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

.field protected o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

.field protected p:Landroid/widget/ImageView;

.field protected q:Landroid/widget/ImageView;

.field protected r:Landroid/widget/ImageView;

.field protected s:Landroid/widget/RelativeLayout;

.field protected t:Landroid/view/View;

.field protected u:Landroid/view/View;

.field protected v:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->C:Z

    return-void
.end method

.method private a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->a(I)V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->r:Landroid/widget/ImageView;

    if-eqz v0, :cond_13

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->f:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->f:I

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g()V

    :cond_13
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->C:Z

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a(I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->C:Z

    return p0
.end method

.method private a([I)Z
    .registers 3

    if-eqz p1, :cond_9

    array-length p1, p1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_7

    goto :goto_9

    :cond_7
    const/4 p1, 0x0

    return p1

    :cond_9
    :goto_9
    const/4 p1, 0x1

    return p1
.end method

.method private i()V
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2b

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g:I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    :goto_28
    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->h:I

    goto :goto_42

    :cond_2b
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    iget v1, v0, Landroid/graphics/Point;->x:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    goto :goto_28

    :goto_42
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->h:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "BaseDialogActivity"

    const-string v1, "initDevicesInfo screenWidth: %s, screenHeight: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->i:I

    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->f:I

    return-void
.end method

.method private j()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a([I)Z

    move-result v0

    if-nez v0, :cond_ca

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a([I)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_ca

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    aget v2, v2, v1

    shr-int/2addr v2, v1

    add-int/2addr v0, v2

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->h:I

    shr-int/2addr v2, v1

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-gt v0, v2, :cond_86

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->m:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->p:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->q:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->q:Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->r:Landroid/widget/ImageView;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_50

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->i:I

    if-eq v1, v2, :cond_4e

    const/16 v3, 0x9

    if-ne v3, v2, :cond_50

    :cond_4e
    const/4 v2, 0x1

    goto :goto_51

    :cond_50
    const/4 v2, 0x0

    :goto_51
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_5e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_5e

    goto :goto_5f

    :cond_5e
    const/4 v1, 0x0

    :goto_5f
    if-nez v0, :cond_67

    if-nez v2, :cond_67

    if-eqz v1, :cond_66

    goto :goto_67

    :cond_66
    return-void

    :cond_67
    :goto_67
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->M(Landroid/content/Context;)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v4, v4, v4, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_86
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->p:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->q:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->m:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->p:Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->r:Landroid/widget/ImageView;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    invoke-interface {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_b9

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->s:Landroid/widget/RelativeLayout;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Landroid/view/View;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_b9
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v1, v4, v0, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_ca
    :goto_ca
    const-string v0, "BaseDialogActivity"

    const-string v1, "mAnchorViewLoc or mAnchorViewSize is unavailable"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private k()V
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->s:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setForceDarkAllowed(Z)V

    :cond_c
    return-void
.end method

.method private l()V
    .registers 5

    :try_start_0
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$1;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->v:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->v:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;

    const-string v3, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {p0, v2, v0, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "com.huawei.intent.action.CLICK_STATUSBAR"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_2d

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->v:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;

    const-string v3, "huawei.permission.CLICK_STATUSBAR_BROADCAST"

    invoke-virtual {p0, v2, v0, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    goto :goto_2d

    :catchall_2b
    move-exception v0

    goto :goto_33

    :cond_2d
    :goto_2d
    const-string v0, "feedback_receive"

    invoke-static {p0, v0, p0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_2b

    return-void

    :goto_33
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "BaseDialogActivity"

    const-string v2, "registerReceiver error: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private m()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->v:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;

    if-eqz v0, :cond_a

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto :goto_a

    :catchall_8
    move-exception v0

    goto :goto_10

    :cond_a
    :goto_a
    const-string v0, "feedback_receive"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_8

    return-void

    :goto_10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "BaseDialogActivity"

    const-string v2, "unRegisterFeedbackReceiver: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private p()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a([I)Z

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a([I)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_4a

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->t:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2e

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    aget v4, v1, v3

    iput v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    aget v1, v1, v2

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->t:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->u:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_49

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    aget v3, v1, v3

    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    aget v1, v1, v2

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->u:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_49
    return-void

    :cond_4a
    :goto_4a
    const-string v0, "BaseDialogActivity"

    const-string v1, "mAnchorViewLoc or mAnchorViewSize is unavailable"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private q()V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x13
    .end annotation

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x500

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 1

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "BaseDialogActivity"

    if-nez v0, :cond_3d

    if-nez p2, :cond_b

    goto :goto_3d

    :cond_b
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "onMessageNotify msgName:%s"

    invoke-static {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_16
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FeedbackEventReceiver action = %s"

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    invoke-static {v1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p2, "com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_36

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V
    :try_end_33
    .catchall {:try_start_16 .. :try_end_33} :catchall_34

    return-void

    :catchall_34
    move-exception p1

    goto :goto_37

    :cond_36
    return-void

    :goto_37
    const-string p2, "error: "

    invoke-static {p2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_3d
    :goto_3d
    const-string p1, "msgName or msgData is empty!"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "BaseDialogActivity"

    return-object v0
.end method

.method public d()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public d_()V
    .registers 1

    return-void
.end method

.method public e()V
    .registers 1

    return-void
.end method

.method public e_()Z
    .registers 8

    const-string v0, "BaseDialogActivity"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string v4, "anchor_location"

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v4

    iput-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    const-string v4, "anchor_size"

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v3

    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a([I)Z

    move-result v3

    if-nez v3, :cond_81

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a([I)Z

    move-result v3

    if-eqz v3, :cond_2e

    goto :goto_81

    :cond_2e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v3

    if-eqz v3, :cond_5d

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g:I

    aget v5, v3, v2

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    aget v5, v5, v2

    sub-int/2addr v4, v5

    aput v4, v3, v2

    const-string v3, "rtl mAnchorViewLoc[x,y]= %d, %d"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    aget v5, v5, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v2

    aput-object v5, v6, v1

    invoke-static {v0, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5d

    :catchall_5b
    move-exception v3

    goto :goto_87

    :cond_5d
    :goto_5d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Landroid/app/Activity;)Z

    move-result v3

    if-eqz v3, :cond_80

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->L(Landroid/content/Context;)I

    move-result v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    aget v5, v4, v1

    sub-int/2addr v5, v3

    aput v5, v4, v1

    const-string v4, "windowing mode is freeform"

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "initDevicesInfo dragBarHeight: %s"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v3, v5, v2

    invoke-static {v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_80
    return v1

    :cond_81
    :goto_81
    const-string v3, "mAnchorViewLoc or mAnchorViewSize is unavailable"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_86
    .catchall {:try_start_4 .. :try_end_86} :catchall_5b

    return v2

    :goto_87
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v2

    const-string v3, "getIntentExtra error: %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public finish()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    const-string v0, "BaseDialogActivity"

    const-string v1, "finish"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->s:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_16

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_16
    return-void
.end method

.method public g()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a([I)Z

    move-result v0

    if-nez v0, :cond_49

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a([I)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_49

    :cond_11
    const/high16 v0, 0x42100000    # 36.0f

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->f:I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g:I

    sub-int/2addr v2, v1

    sub-int/2addr v2, v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    aget v4, v5, v4

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    shr-int/lit8 v0, v0, 0x1

    sub-int/2addr v3, v0

    if-ge v3, v1, :cond_2f

    goto :goto_30

    :cond_2f
    move v1, v3

    :goto_30
    if-le v1, v2, :cond_33

    goto :goto_34

    :cond_33
    move v2, v1

    :goto_34
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->r:Landroid/widget/ImageView;

    neg-int v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    return-void

    :cond_42
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->r:Landroid/widget/ImageView;

    int-to-float v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    return-void

    :cond_49
    :goto_49
    const-string v0, "BaseDialogActivity"

    const-string v1, "mAnchorViewLoc or mAnchorViewSize is unavailable"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public h()V
    .registers 20

    move-object/from16 v0, p0

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->i:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "BaseDialogActivity"

    const-string v5, "getRealOrientation orientation %s"

    invoke-static {v1, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->r:Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/view/View;->getX()F

    move-result v5

    float-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    const/high16 v6, 0x42100000    # 36.0f

    invoke-static {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v6

    shr-int/lit8 v7, v6, 0x1

    add-int/2addr v7, v5

    iget v8, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g:I

    int-to-float v8, v8

    iget-object v9, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->getViewWidthPercent()F

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    sub-float/2addr v10, v9

    mul-float v10, v10, v8

    float-to-double v8, v10

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    mul-double v8, v8, v10

    const/high16 v12, 0x41800000    # 16.0f

    invoke-static {v0, v12}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v13

    int-to-double v13, v13

    add-double/2addr v8, v13

    int-to-double v13, v6

    mul-double v13, v13, v10

    add-double/2addr v8, v13

    double-to-int v8, v8

    iget v9, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g:I

    move/from16 v16, v5

    const/4 v15, 0x0

    int-to-double v4, v9

    iget-object v9, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->getViewWidthPercent()F

    move-result v9

    move-wide/from16 v17, v10

    float-to-double v10, v9

    mul-double v10, v10, v17

    add-double v10, v10, v17

    mul-double v10, v10, v4

    invoke-static {v0, v12}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v4

    int-to-double v4, v4

    sub-double/2addr v10, v4

    sub-double/2addr v10, v13

    double-to-int v4, v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x2

    new-array v11, v10, [Ljava/lang/Object;

    aput-object v5, v11, v15

    aput-object v9, v11, v2

    const-string v5, "locationX: %s, locationX2: %s"

    invoke-static {v1, v5, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v13, 0x3

    new-array v14, v13, [Ljava/lang/Object;

    aput-object v5, v14, v15

    aput-object v9, v14, v2

    aput-object v11, v14, v10

    const-string v5, "curImgX: %s, curImgWidth: %s, curImgCenter: %s"

    invoke-static {v1, v5, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v5, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->i:I

    const/16 v9, 0xe

    if-eq v2, v5, :cond_da

    const/16 v11, 0x9

    if-ne v11, v5, :cond_a7

    goto :goto_da

    :cond_a7
    invoke-virtual {v3, v9}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g:I

    div-int/lit8 v3, v1, 0x3

    if-ge v7, v3, :cond_b6

    goto :goto_e9

    :cond_b6
    mul-int/lit8 v1, v1, 0x2

    div-int/2addr v1, v13

    if-ge v7, v1, :cond_c5

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->getViewWith()I

    move-result v1

    shr-int/2addr v1, v2

    sub-int v5, v7, v1

    goto :goto_d4

    :cond_c5
    add-int v5, v16, v6

    invoke-static {v0, v12}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v1, v5

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->getViewWith()I

    move-result v2

    sub-int v5, v1, v2

    :goto_d4
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setPaddingStart(I)V

    goto :goto_120

    :cond_da
    :goto_da
    if-ge v7, v8, :cond_f0

    const-string v2, "curImgCenter < locationX"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_e9
    invoke-static {v0, v12}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v1

    sub-int v5, v16, v1

    goto :goto_d4

    :cond_f0
    if-le v7, v4, :cond_113

    const-string v2, "curImgCenter > locationX2"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    add-int v5, v16, v6

    invoke-static {v0, v12}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v1, v5

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->getViewWith()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setPaddingStart(I)V

    goto :goto_120

    :cond_113
    const-string v2, "locationX =< curImgCenter =< locationX2"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_120
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$c;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$c;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;)V

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/app/Activity;Lcom/huawei/openalliance/ad/ppskit/views/n;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    const-string v0, "BaseDialogActivity"

    const-string v1, "onConfigurationChanged"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 5

    const-string v0, "BaseDialogActivity"

    const/4 v1, 0x1

    :try_start_3
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->d()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->i()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->e_()Z

    move-result p1

    if-nez p1, :cond_24

    const-string p1, "getIntentExtra return false"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->finish()V

    return-void

    :catchall_22
    move-exception p1

    goto :goto_46

    :cond_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->q()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v2, 0x8000000

    invoke-virtual {p1, v2}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->d_()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->l()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->p()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->e()V
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_22

    return-void

    :goto_46
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "onCreate ex: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onDestroy()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->m()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity.a (com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity$a)
.class Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    const-string p1, "BaseDialogActivity"

    if-nez p2, :cond_a

    const-string p2, "intent is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string v1, "FeedbackEventReceiver action = %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_33

    const-string p1, "com.huawei.intent.action.CLICK_STATUSBAR"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_33

    const-string p1, "com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    goto :goto_33

    :cond_32
    return-void

    :cond_33
    :goto_33
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity.b (com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity$b)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final c:[I


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/content/Context;[I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;->a:Ljava/lang/ref/WeakReference;

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;->b:Ljava/lang/ref/WeakReference;

    if-nez p3, :cond_15

    const/4 p1, 0x0

    goto :goto_1a

    :cond_15
    array-length p1, p3

    invoke-static {p3, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    :goto_1a
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;->c:[I

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 13

    const-string v0, "feedback_receive"

    const-string v1, ","

    const-string v2, "BaseDialogActivity"

    const-string v3, "anchorView location change newLoc[x,y] = "

    :try_start_8
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/Context;

    if-eqz v4, :cond_9e

    if-eqz v5, :cond_9e

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;->c:[I

    if-nez v6, :cond_22

    goto/16 :goto_9e

    :cond_22
    const/4 v6, 0x2

    new-array v6, v6, [I

    invoke-virtual {v4, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v7, 0x0

    aget v8, v6, v7

    const/4 v9, 0x1

    if-nez v8, :cond_41

    aget v10, v6, v9

    if-nez v10, :cond_41

    const-string v0, "anchorView onGlobalLayout newLoc[x,y] =0,0"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void

    :catchall_3f
    move-exception v0

    goto :goto_9f

    :cond_41
    iget-object v10, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;->c:[I

    aget v11, v10, v7

    if-ne v11, v8, :cond_4d

    aget v8, v10, v9

    aget v10, v6, v9

    if-eq v8, v10, :cond_9e

    :cond_4d
    invoke-virtual {v4}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v4

    invoke-virtual {v4, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v3, v6, v7

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, v6, v9

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "--oldLoc[x,y] = "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;->c:[I

    aget v3, v3, v7

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;->c:[I

    aget v1, v1, v9

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    const-string v3, "com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_94

    invoke-virtual {v5, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void

    :cond_94
    invoke-virtual {v1, v0, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V
    :try_end_9e
    .catchall {:try_start_8 .. :try_end_9e} :catchall_3f

    :cond_9e
    :goto_9e
    return-void

    :goto_9f
    const-string v1, "onGlobalLayout error:"

    invoke-static {v1, v2, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity.c (com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity$c)
.class Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$c;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$c;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;

    if-eqz v0, :cond_25

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_25

    :cond_11
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "BaseDialogActivity"

    const-string v3, "got safePadding: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;I)V

    :cond_25
    :goto_25
    return-void
.end method
