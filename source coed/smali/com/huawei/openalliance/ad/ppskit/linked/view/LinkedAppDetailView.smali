###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView (com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView)
.class public Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;
.super Landroid/widget/RelativeLayout;


# static fields
.field private static final a:Ljava/lang/String; = "LinkedPPSAppDetailView"


# instance fields
.field private b:Landroid/content/Context;

.field private c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

.field private d:Landroid/widget/TextView;

.field private e:Landroid/widget/ImageView;

.field private f:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private g:Lcom/huawei/openalliance/ad/ppskit/kl;

.field private h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private i:Landroid/view/View;

.field private j:Lcom/huawei/openalliance/ad/ppskit/aw;

.field private k:I

.field private l:Z

.field private m:Lcom/huawei/openalliance/ad/ppskit/ya;

.field private n:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

.field private o:Z

.field private p:Ljava/lang/String;

.field private q:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->l:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->o:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->l:Z

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->o:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->l:Z

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->o:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->m:Lcom/huawei/openalliance/ad/ppskit/ya;

    return-object p0
.end method

.method private a(Landroid/content/Context;)V
    .registers 5

    const-string v0, "LinkedPPSAppDetailView"

    :try_start_2
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->g:Lcom/huawei/openalliance/ad/ppskit/kl;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->j:Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->k:I

    const v1, 0x7f0d00d5

    invoke-static {p1, v1, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->i:Landroid/view/View;

    const v1, 0x7f0a0b97

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->d:Landroid/widget/TextView;

    const v1, 0x7f0a0b96

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->e:Landroid/widget/ImageView;

    const v1, 0x7f0a0b95

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_5d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->d:Landroid/widget/TextView;

    const/4 v1, 0x1

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V
    :try_end_53
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_53} :catch_5a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_53} :catch_54

    return-void

    :catch_54
    const-string p1, "init error"

    :goto_56
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5d

    :catch_5a
    const-string p1, "init RuntimeException"

    goto :goto_56

    :cond_5d
    :goto_5d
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

    const-string v1, "LinkedPPSAppDetailView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    :cond_28
    :goto_28
    return-void
.end method

.method private a(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 4

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    :goto_a
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_e
    const/16 p2, 0x8

    goto :goto_a
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->setCancelDownloadButtonVisibility(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->l:Z

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/aw;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->j:Lcom/huawei/openalliance/ad/ppskit/aw;

    return-object p0
.end method

.method private d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSource(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->q:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setLinkedCoverClickListener(Landroid/view/View$OnClickListener;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->l:Z

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setClickActionListener(Lcom/huawei/openalliance/ad/ppskit/yr;)V

    :cond_1c
    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b:Landroid/content/Context;

    return-object p0
.end method

.method private e()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "LinkedPPSAppDetailView"

    const-string v3, "appName is %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->d:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->e:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIconUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Landroid/widget/ImageView;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setContentRecord(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->d()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->o:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setNeedShowPermision(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/d;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/d;-><init>(Landroid/content/Context;)V

    :goto_49
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/ppskit/views/a;)V

    goto :goto_57

    :cond_4d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/c;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/c;-><init>(Landroid/content/Context;)V

    goto :goto_49

    :goto_57
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setOnDownloadStatusChangedListener(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setButtonTextWatcher(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSource(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->setCancelDownloadButtonVisibility(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->p:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/kl;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->g:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-object p0
.end method

.method private setCancelDownloadButtonVisibility(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 2

    return-void
.end method


# virtual methods
.method public a()V
    .registers 1

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d(Ljava/lang/String;)V

    :cond_e
    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    :cond_8
    return-void
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setVisibility(I)V

    :cond_9
    return-void
.end method

.method public getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    return-object v0
.end method

.method public setAdLandingData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    const-string v0, "LinkedPPSAppDetailView"

    if-nez p1, :cond_5

    goto :goto_3b

    :cond_5
    :try_start_5
    const-string v1, "set ad landing data"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->p:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setCallerPackageName(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez p1, :cond_2e

    const-string p1, "appInfo is null, hide appDetailView"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->i:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_2e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->e()V
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_31} :catch_38
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_31} :catch_32

    return-void

    :catch_32
    const-string p1, "setAdLandingPageData error"

    :goto_34
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3b

    :catch_38
    const-string p1, "setAdLandingPageData RuntimeException"

    goto :goto_34

    :goto_3b
    return-void
.end method

.method public setAppDetailClickListener(Lcom/huawei/openalliance/ad/ppskit/ya;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->m:Lcom/huawei/openalliance/ad/ppskit/ya;

    return-void
.end method

.method public setAppRelated(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->l:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b()V

    return-void
.end method

.method public setNeedPerBeforDownload(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->o:Z

    return-void
.end method

.method public setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    return-void
.end method

.method public setVideoCoverClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->q:Landroid/view/View$OnClickListener;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView$1)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/yr;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object v0

    if-eqz v0, :cond_2a

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object p1

    if-ne v0, p1, :cond_13

    const-string p1, "app"

    goto :goto_15

    :cond_13
    const-string p1, ""

    :goto_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/xz;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Z

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ya;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    :cond_2a
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object v0

    if-eqz v0, :cond_3a

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object p1

    if-ne v0, p1, :cond_13

    const-string p1, "app"

    goto :goto_15

    :cond_13
    const-string p1, ""

    :goto_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/aw;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(IILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/xz;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Z

    move-result v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ya;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    :cond_3a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView$2)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView$3)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/CharSequence;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Ljava/lang/CharSequence;
    .registers 3

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Z

    move-result p2

    if-nez p2, :cond_15

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f130261

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_15
    return-object p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView$4)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;J)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->f(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->f(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;J)Z

    move-result p1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->g(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAllowedNonWifiNetwork(Z)V

    return p2

    :cond_22
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->g(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g()V

    return v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView$5)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;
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

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->b:Landroid/widget/ImageView;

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

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Z

    move-result v1

    if-nez v1, :cond_32

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->i(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->h(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->c(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(I)V

    :cond_32
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a()Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v0

    if-eqz v0, :cond_7f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Landroid/content/Context;

    move-result-object v1

    const-string v2, "normal"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7f

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)Landroid/content/Context;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;)V

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    :cond_7f
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.AnonymousClass5.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView$5$1)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;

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

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView.AnonymousClass5.AnonymousClass1.RunnableC01571 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedAppDetailView$5$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->b:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5;->b:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView$5$1$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
