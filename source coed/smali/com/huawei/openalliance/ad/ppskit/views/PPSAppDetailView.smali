###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;
.super Landroid/widget/RelativeLayout;


# static fields
.field private static final A:D = 0.25

.field private static final E:I = 0x3e9

.field private static final d:Ljava/lang/String; = "PPSAppDetailView"

.field private static final y:D = 0.3

.field private static final z:D = 0.25


# instance fields
.field private B:Lcom/huawei/openalliance/ad/ppskit/yc;

.field private C:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

.field private D:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

.field private F:I

.field private G:Landroid/os/Handler;

.field private H:Z

.field private I:I

.field private J:Landroid/view/View$OnTouchListener;

.field private K:Landroid/view/View$OnClickListener;

.field protected a:Landroid/content/Context;

.field protected b:I

.field protected c:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

.field private e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

.field private f:Landroid/widget/ImageView;

.field private g:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

.field private h:Z

.field private i:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private j:Lcom/huawei/openalliance/ad/ppskit/kl;

.field private k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private l:Landroid/view/View;

.field private m:Lcom/huawei/openalliance/ad/ppskit/aw;

.field private n:I

.field private o:I

.field private p:I

.field private q:Z

.field private r:Z

.field private s:Lcom/huawei/openalliance/ad/ppskit/ya;

.field private t:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

.field private u:Z

.field private v:Ljava/lang/String;

.field private w:Ljava/lang/String;

.field private x:Lcom/huawei/openalliance/ad/ppskit/aj;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->h:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->o:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->p:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->q:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->r:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->u:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b:I

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;

    invoke-direct {v4, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    invoke-direct {v2, v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->G:Landroid/os/Handler;

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->H:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->I:I

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->J:Landroid/view/View$OnTouchListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->K:Landroid/view/View$OnClickListener;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 8

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->h:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->o:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->p:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->q:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->r:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->u:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b:I

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;

    invoke-direct {v4, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    invoke-direct {v2, v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->G:Landroid/os/Handler;

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->H:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->I:I

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->J:Landroid/view/View$OnTouchListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->K:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->h:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->o:I

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->p:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->q:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->r:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->u:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b:I

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    invoke-direct {v1, v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->G:Landroid/os/Handler;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->H:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->I:I

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    invoke-direct {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->J:Landroid/view/View$OnTouchListener;

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;

    invoke-direct {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->K:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->o:I

    return p1
.end method

.method private a(Landroid/view/View;I)V
    .registers 3

    if-eqz p1, :cond_5

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    return-void
.end method

.method private a(Landroid/view/View;Z)V
    .registers 3

    if-eqz p1, :cond_5

    invoke-virtual {p1, p2}, Landroid/view/View;->setClickable(Z)V

    :cond_5
    return-void
.end method

.method private a(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_d
    const/16 p2, 0x8

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Landroid/view/View;I)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tt;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tt;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tt;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setCancelDownloadButtonVisibility(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Z)V

    return-void
.end method

.method private a(Z)V
    .registers 6

    const/16 v0, 0x1c

    const/4 v1, 0x0

    if-eqz p1, :cond_42

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->h()Z

    move-result p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    return-void

    :cond_17
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->s:Lcom/huawei/openalliance/ad/ppskit/ya;

    if-eqz p1, :cond_5a

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/xz;

    const-string v2, "web"

    const/4 v3, 0x1

    invoke-direct {p1, v3, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->i()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_2d
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/xz;->a(Ljava/lang/Integer;)V

    goto :goto_3c

    :cond_31
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2d

    :cond_3c
    :goto_3c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->s:Lcom/huawei/openalliance/ad/ppskit/ya;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ya;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    return-void

    :cond_42
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->s:Lcom/huawei/openalliance/ad/ppskit/ya;

    if-eqz p1, :cond_5a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g()Z

    move-result p1

    if-nez p1, :cond_5a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->s:Lcom/huawei/openalliance/ad/ppskit/ya;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/xz;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getClickDestination()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v1, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;I)V

    invoke-interface {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/ya;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    :cond_5a
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->m()Z

    move-result p0

    return p0
.end method

.method private b(Landroid/content/Context;)I
    .registers 4

    const v0, 0x7f0d00cd

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Landroid/content/Context;)I

    move-result v1

    if-ne v0, v1, :cond_1a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->z(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/16 v0, 0x10e

    goto :goto_14

    :cond_12
    const/16 v0, 0x1e0

    :goto_14
    int-to-float v0, v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result p1

    return p1

    :cond_1a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->p:I

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    return-object p0
.end method

.method private b(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 9

    const-string v0, "PPSAppDetailView"

    :try_start_2
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->x:Lcom/huawei/openalliance/ad/ppskit/aj;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->j:Lcom/huawei/openalliance/ad/ppskit/kl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->m:Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->n:I

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Landroid/content/Context;)I

    move-result p2

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->l:Landroid/view/View;

    const p2, 0x7f0a09c0

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->C:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    const p2, 0x7f0a09bf

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->D:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    const p2, 0x7f0a015e

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->f:Landroid/widget/ImageView;

    const p2, 0x7f0a0159

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    const p2, 0x7f0a09c1

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    if-eqz p2, :cond_6c

    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_6c
    const p2, 0x7f0a015b

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz p2, :cond_7e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->K:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setClickListenerInner(Landroid/view/View$OnClickListener;)V

    :cond_7e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getButtonRadius()I

    move-result p2

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->C:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_9c

    if-lez p2, :cond_9c

    const-string v1, "got button radius: %s"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    aput-object v4, v5, v2

    invoke-static {v0, v1, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->C:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;->setRadius(I)V

    :cond_9c
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Landroid/content/Context;)I

    move-result p1

    const-string p2, "screenWidth is %d"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v2

    invoke-static {v0, p2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    if-eqz p2, :cond_d2

    const-string p2, "zh"

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_d2

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    int-to-double v1, p1

    const-wide/high16 v3, 0x3fd0000000000000L    # 0.25

    mul-double v1, v1, v3

    double-to-int p1, v1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setMaxWidth(I)V
    :try_end_c8
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_c8} :catch_cf
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c8} :catch_c9

    return-void

    :catch_c9
    const-string p1, "init error"

    :goto_cb
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_d2

    :catch_cf
    const-string p1, "init RuntimeException"

    goto :goto_cb

    :cond_d2
    :goto_d2
    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->q:Z

    return p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->s:Lcom/huawei/openalliance/ad/ppskit/ya;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->o:I

    return p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->p:I

    return p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->n:I

    return p0
.end method

.method private g()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->m(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->o(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->I:I

    if-ne v0, v2, :cond_21

    goto :goto_22

    :cond_21
    return v1

    :cond_22
    :goto_22
    return v2

    :cond_23
    return v1
.end method

.method private getButtonRadius()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getRoundRadius()I

    move-result v0

    return v0
.end method

.method private getClickDestination()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->F:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_9

    const-string v0, "harmonyService"

    return-object v0

    :cond_9
    const-string v0, "web"

    return-object v0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private h()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->n(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/aw;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->m:Lcom/huawei/openalliance/ad/ppskit/aw;

    return-object p0
.end method

.method private i()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->o(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->I:I

    if-nez v0, :cond_15

    const/4 v0, 0x1

    return v0

    :cond_15
    return v1
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getClickDestination()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private j()V
    .registers 5

    const-string v0, "zh"

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_5d

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_12

    goto :goto_5d

    :cond_12
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->h:Z

    if-nez v1, :cond_17

    goto :goto_5d

    :cond_17
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_5d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->I()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->b(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;

    move-result-object v0

    if-eqz v0, :cond_5d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    if-eqz v1, :cond_5d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/16 v2, 0x8

    const-string v3, "PPSAppDetailView"

    if-eqz v1, :cond_4e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4e

    const-string v0, "loadDspInfo error"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_4e
    const-string v1, "loading dsp info"

    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->setTextForAppDetailView(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;)V

    :cond_5d
    :goto_5d
    return-void
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Landroid/widget/ImageView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->f:Landroid/widget/ImageView;

    return-object p0
.end method

.method private k()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->x:Lcom/huawei/openalliance/ad/ppskit/aj;

    if-eqz v0, :cond_2b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-nez v1, :cond_9

    goto :goto_2b

    :cond_9
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/d;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/d;-><init>(Landroid/content/Context;)V

    :goto_18
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/ppskit/views/a;)V

    goto :goto_26

    :cond_1c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/c;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/c;-><init>(Landroid/content/Context;)V

    goto :goto_18

    :goto_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    :cond_2b
    :goto_2b
    return-void
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->w:Ljava/lang/String;

    return-object p0
.end method

.method private l()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->w(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->C:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/View;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->D:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/View;Z)Z

    return-void

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->x(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->D:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->C:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/View;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->D:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/View;Z)Z

    return-void

    :cond_36
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->C:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/View;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->D:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/View;Z)Z

    return-void
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->t:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    return-object p0
.end method

.method private m()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->p()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->v(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->v:Ljava/lang/String;

    return-object p0
.end method

.method private n()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->p()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->x(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/kl;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->j:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-object p0
.end method

.method private o()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->p()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->w(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method private p()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    if-nez v0, :cond_a

    goto :goto_1f

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-nez v0, :cond_f

    return v1

    :cond_f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-eq v0, v2, :cond_1d

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne v0, v2, :cond_1c

    goto :goto_1d

    :cond_1c
    return v1

    :cond_1d
    :goto_1d
    const/4 v0, 0x1

    return v0

    :cond_1f
    :goto_1f
    return v1
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->H:Z

    return p0
.end method

.method private setCancelDownloadButtonVisibility(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne p1, v0, :cond_15

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p1

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->u()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    :cond_15
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)I
    .registers 3

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_9

    const p1, 0x7f0d00c7

    return p1

    :cond_9
    const p1, 0x7f0d00c6

    return p1
.end method

.method public a()V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->j()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_11
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->r:Z

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->f:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->i:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIconUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    invoke-virtual {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Landroid/widget/ImageView;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->l:Landroid/view/View;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->J:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->l()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_c4

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setContentRecord(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->u:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setNeedShowPermision(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->w(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/tf;->x(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "PPSAppDetailView"

    const-string v1, "enable btn scan: %s, particle: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->o()Z

    move-result v1

    if-eqz v1, :cond_88

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    if-eqz v1, :cond_88

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/yc;->c()Z

    move-result v1

    if-nez v1, :cond_88

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/m;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/m;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/ppskit/views/a;)V

    goto :goto_a0

    :cond_88
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->n()Z

    move-result v1

    if-eqz v1, :cond_9d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    if-eqz v1, :cond_9d

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/yc;->c()Z

    move-result v1

    if-nez v1, :cond_9d

    const-string v1, "show btn particle animation"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k()V

    :goto_a0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$5;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setOnDownloadStatusChangedListener(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$6;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setButtonTextWatcher(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSource(I)V

    :cond_c4
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->G:Landroid/os/Handler;

    const/16 v1, 0x3e9

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_d8

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setCancelDownloadButtonVisibility(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    :cond_d8
    return-void
.end method

.method public a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 10

    if-eqz p2, :cond_4e

    sget-object v0, Lga/d;->h:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "PPSAppDetailView"

    const/4 v3, 0x0

    if-eqz v0, :cond_2a

    :try_start_e
    invoke-virtual {v0, v3, v3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b:I

    const-string v5, "FullScreen %s"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v4, v6, v3

    invoke-static {v2, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_21
    .catchall {:try_start_e .. :try_end_21} :catchall_25

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_2a

    :catchall_25
    move-exception p1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    throw p1

    :cond_2a
    :goto_2a
    sget-object v0, Lga/d;->d:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-eqz p1, :cond_4e

    :try_start_32
    invoke-virtual {p1, v3, v3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->I:I

    const-string v0, "detailViewType %d"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, v3

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_45
    .catchall {:try_start_32 .. :try_end_45} :catchall_49

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_49
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2

    :cond_4e
    return-void
.end method

.method public a(Landroid/widget/ImageView;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V
    .registers 5

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_28

    if-nez p1, :cond_9

    goto :goto_28

    :cond_9
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "load app icon:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPSAppDetailView"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;

    invoke-direct {p1, p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    :cond_28
    :goto_28
    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    :cond_8
    return-void
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Landroid/view/View;I)V

    :cond_9
    return-void
.end method

.method public d()V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    if-eqz v0, :cond_3f

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/yc;->c()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_3f

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/yc;->setAutoRepeat(Z)V

    const-string v0, "start animation."

    const-string v2, "PPSAppDetailView"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0a015c

    :try_start_1e
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/yc;->a(Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    :try_end_2b
    .catchall {:try_start_1e .. :try_end_2b} :catchall_2c

    return-void

    :catchall_2c
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v1, v3

    const-string v0, "start animation error: %s"

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/MotionEvent;)I

    move-result v1

    if-nez v1, :cond_15

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->b(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v3, :cond_15

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    goto :goto_15

    :catchall_13
    move-exception v1

    goto :goto_62

    :cond_15
    :goto_15
    if-ne v0, v1, :cond_76

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->b(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v2, :cond_76

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v2

    if-eqz v2, :cond_76

    if-eqz v1, :cond_41

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->e()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->b(Ljava/lang/Integer;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->f()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->c(Ljava/lang/Integer;)V

    :cond_41
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v1

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->kG:Ljava/lang/Integer;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a(Ljava/lang/Integer;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a(Ljava/lang/Float;)V
    :try_end_61
    .catchall {:try_start_1 .. :try_end_61} :catchall_13

    goto :goto_76

    :goto_62
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "PPSAppDetailView"

    const-string v2, "dispatchTouchEvent exception : %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_76
    :goto_76
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/yc;->c()Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "PPSAppDetailView"

    const-string v1, "stop animation."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->B:Lcom/huawei/openalliance/ad/ppskit/yc;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/yc;->b()V

    :cond_16
    return-void
.end method

.method public f()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->r:Z

    return v0
.end method

.method public getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    return-object v0
.end method

.method public getAppInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->i:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    return-object v0
.end method

.method public getDetailStyle()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public setAdLandingData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    const-string v0, "PPSAppDetailView"

    if-nez p1, :cond_5

    goto :goto_4c

    :cond_5
    :try_start_5
    const-string v1, "set ad landing data"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->i:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->v:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->i:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v1, :cond_29

    const-string v1, "appInfo is null, hide appDetailView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->l:Landroid/view/View;

    const/16 v2, 0x8

    invoke-direct {p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Landroid/view/View;I)V

    goto :goto_2c

    :cond_29
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a()V

    :goto_2c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    if-eqz v1, :cond_3c

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->w:Ljava/lang/String;

    :cond_3c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aF()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->H:Z
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_42} :catch_49
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_42} :catch_43

    return-void

    :catch_43
    const-string p1, "setAdLandingPageData error"

    :goto_45
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4c

    :catch_49
    const-string p1, "setAdLandingPageData RuntimeException"

    goto :goto_45

    :goto_4c
    return-void
.end method

.method public setAppDetailClickListener(Lcom/huawei/openalliance/ad/ppskit/ya;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->s:Lcom/huawei/openalliance/ad/ppskit/ya;

    return-void
.end method

.method public setAppIconImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->f:Landroid/widget/ImageView;

    if-eqz v0, :cond_10

    if-nez p1, :cond_7

    goto :goto_10

    :cond_7
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->f:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_10
    :goto_10
    return-void
.end method

.method public setAppRelated(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->q:Z

    return-void
.end method

.method public setDetailViewType(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->I:I

    return-void
.end method

.method public setInterType(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->F:I

    return-void
.end method

.method public setLoadAppIconSelf(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->r:Z

    return-void
.end method

.method public setNeedPerBeforDownload(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->u:Z

    return-void
.end method

.method public setNeedShowDspInfo(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->h:Z

    return-void
.end method

.method public setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->t:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_a

    return v0

    :cond_a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d()V

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 9

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "action:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPSAppDetailView"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object p1

    const/4 v1, 0x1

    if-eqz p1, :cond_aa

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_96

    if-eq p1, v1, :cond_2a

    goto/16 :goto_aa

    :cond_2a
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result v2

    if-eqz v2, :cond_4a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v2

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;)V

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setClickActionListener(Lcom/huawei/openalliance/ad/ppskit/yr;)V

    :cond_4a
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)I

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)I

    move-result v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->g(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)I

    move-result v4

    invoke-static {v2, v3, p1, p2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(IIIII)Z

    move-result v2

    if-nez v2, :cond_aa

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_86

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    aput-object v3, v4, v1

    const-string v2, "touch up download area x=%d, y=%d"

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_86
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/aw;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    invoke-virtual {v0, p1, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(IILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_aa

    :cond_96
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;I)I

    :cond_aa
    :goto_aa
    return v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$2$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/yr;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object v0

    if-eqz v0, :cond_30

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object p1

    if-ne v0, p1, :cond_15

    const-string p1, "app"

    goto :goto_17

    :cond_15
    const-string p1, ""

    :goto_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/xz;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ya;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    :cond_30
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object v0

    if-eqz v0, :cond_30

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object p1

    if-ne v0, p1, :cond_15

    const-string p1, "app"

    goto :goto_17

    :cond_15
    const-string p1, ""

    :goto_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/xz;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ya;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    :cond_30
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result p1

    if-eqz p1, :cond_43

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object p1

    if-eqz p1, :cond_38

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    if-ne p1, v0, :cond_21

    const-string p1, "app"

    goto :goto_23

    :cond_21
    const-string p1, ""

    :goto_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/xz;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ya;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    :cond_38
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->onClick(Landroid/view/View;)V

    return-void

    :cond_43
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object p1

    if-eqz p1, :cond_61

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/ya;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xz;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;)V

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ya;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    return-void

    :cond_61
    const-string p1, "PPSAppDetailView"

    const-string v0, "onButtonClick, appDetailClickListener is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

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

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass4.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$4$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$4$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$5)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "PPSAppDetailView"

    const-string v2, "onStatusChanged: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_18
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-eq p1, v0, :cond_20

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne p1, v0, :cond_2e

    :cond_20
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result p1

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d()V

    return-void

    :cond_2e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$6)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/CharSequence;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Ljava/lang/CharSequence;
    .registers 4

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result p2

    if-nez p2, :cond_1d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->l(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    const v0, 0x7f130261

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/o;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1d
    return-object p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$7)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;J)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->m(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->m(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;J)Z

    move-result p1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    if-nez p1, :cond_3c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->o(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->n(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->z(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->p(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result p1

    if-nez p1, :cond_32

    goto :goto_3c

    :cond_32
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g()V

    return v1

    :cond_3c
    :goto_3c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAllowedNonWifiNetwork(Z)V

    return p2
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView$8)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/ch;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ch;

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

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Z

    move-result v1

    if-nez v1, :cond_32

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->o(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->n(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->c(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(I)V

    :cond_32
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a()Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v0

    if-eqz v0, :cond_74

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_74

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    const-string v2, "normal"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_74

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView$8;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ch;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    :cond_74
    return-void
.end method
