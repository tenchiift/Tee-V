###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView (com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;
.super Landroid/widget/RelativeLayout;


# static fields
.field private static final a:Ljava/lang/String; = "PPSRewardPopUpView"


# instance fields
.field private b:Landroid/content/Context;

.field private c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private e:Ljava/lang/String;

.field private f:Landroid/view/View;

.field private g:Landroid/widget/TextView;

.field private h:Landroid/widget/ImageView;

.field private i:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

.field private j:Landroid/widget/TextView;

.field private k:Lcom/huawei/openalliance/ad/ppskit/yu;

.field private l:Landroid/app/AlertDialog;

.field private m:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a(Landroid/content/Context;I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Lcom/huawei/openalliance/ad/ppskit/yu;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->k:Lcom/huawei/openalliance/ad/ppskit/yu;

    return-object p0
.end method

.method private a(Landroid/content/Context;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b:Landroid/content/Context;

    const p2, 0x7f0d00e8

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->f:Landroid/view/View;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->f:Landroid/view/View;

    const p2, 0x7f0a0eb0

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->h:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->f:Landroid/view/View;

    const p2, 0x7f0a0eb1

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->i:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->f:Landroid/view/View;

    const p2, 0x7f0a0eaf

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->g:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->f:Landroid/view/View;

    const p2, 0x7f0a000e

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->j:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->e()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "report Type is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSRewardPopUpView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 5

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_28

    if-nez p1, :cond_9

    goto :goto_28

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "load app icon:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSRewardPopUpView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    :cond_28
    :goto_28
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Landroid/app/AlertDialog;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    return-object p0
.end method

.method private c()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    const/4 v2, 0x0

    const-string v3, "PPSRewardPopUpView"

    if-nez v1, :cond_f

    const-string v0, "context not activity"

    :goto_b
    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_f
    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_20

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 v0, 0x1

    return v0

    :cond_20
    :goto_20
    const-string v0, "can\'t show dialog due to activity status!"

    goto :goto_b
.end method

.method private d()V
    .registers 4

    const-string v0, "PPSRewardPopUpView"

    const-string v1, "refresh UI"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->i:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->g:Landroid/widget/TextView;

    const/4 v1, 0x1

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->j:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIconUrl()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->e:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->g:Landroid/widget/TextView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->j:Landroid/widget/TextView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ai;->a(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->f:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x3e4ccccd    # 0.2f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->c()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_20

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->h:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->e:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a(Landroid/widget/ImageView;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->f:Landroid/view/View;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->i:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a()V

    :cond_20
    :goto_20
    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->f:Landroid/view/View;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1f

    const-string v0, "PPSRewardPopUpView"

    const-string v1, "Dialog has been dismissed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1c
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    :cond_1f
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/MotionEvent;)I

    move-result v1

    if-nez v1, :cond_10

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->m:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    goto :goto_10

    :catchall_e
    move-exception v1

    goto :goto_19

    :cond_10
    :goto_10
    if-ne v0, v1, :cond_2d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->m:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_e

    goto :goto_2d

    :goto_19
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "PPSRewardPopUpView"

    const-string v2, "dispatchTouchEvent exception : %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2d
    :goto_2d
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->m:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    return-object v0
.end method

.method public getDialog()Landroid/app/AlertDialog;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->l:Landroid/app/AlertDialog;

    return-object v0
.end method

.method public setAdPopupData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    const-string v0, "PPSRewardPopUpView"

    if-nez p1, :cond_5

    goto :goto_2d

    :cond_5
    :try_start_5
    const-string v1, "set popup data"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->d()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$a;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V

    invoke-virtual {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_23} :catch_2a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_23} :catch_24

    return-void

    :catch_24
    const-string p1, "setAdPopupData error."

    :goto_26
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    :catch_2a
    const-string p1, "setAdPopupData RuntimeException."

    goto :goto_26

    :goto_2d
    return-void
.end method

.method public setPopUpClickListener(Lcom/huawei/openalliance/ad/ppskit/yu;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->k:Lcom/huawei/openalliance/ad/ppskit/yu;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Lcom/huawei/openalliance/ad/ppskit/yu;

    move-result-object p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Lcom/huawei/openalliance/ad/ppskit/yu;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/yu;->c()V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Lcom/huawei/openalliance/ad/ppskit/yu;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/yu;->a()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Lcom/huawei/openalliance/ad/ppskit/yu;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/yu;->b()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;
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

.field final synthetic b:Landroid/widget/ImageView;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;->b:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    const-string v1, "icon"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a()Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v0

    if-eqz v0, :cond_64

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_64

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Landroid/content/Context;

    move-result-object v1

    const-string v2, "normal"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_64

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Landroid/content/Context;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;)V

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    :cond_64
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.AnonymousClass4.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView$4$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 1

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    if-eqz p2, :cond_a

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.AnonymousClass4.AnonymousClass1.RunnableC01731 (com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView$4$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/graphics/drawable/Drawable;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4;->b:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$4$1$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView.a (com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView$a)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "PopupStatusListener"


# instance fields
.field private b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$a;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_25

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView$a;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    if-eqz v0, :cond_25

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Landroid/app/AlertDialog;

    move-result-object v1

    if-eqz v1, :cond_25

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->getStatus()I

    move-result p1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1b

    goto :goto_25

    :cond_1b
    const-string p1, "PopupStatusListener"

    const-string v1, "download start, dismissView"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b()V

    :cond_25
    :goto_25
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    return-void
.end method
