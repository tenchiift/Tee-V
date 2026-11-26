###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;
.super Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/huawei/openalliance/ad/ppskit/nj;
.implements Lcom/huawei/openalliance/ad/ppskit/nl;
.implements Lcom/huawei/openalliance/ad/ppskit/nn;
.implements Lcom/huawei/openalliance/ad/ppskit/nu$a;
.implements Lcom/huawei/openalliance/ad/ppskit/nz;
.implements Lcom/huawei/openalliance/ad/ppskit/pp;
.implements Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;


# static fields
.field private static final a:Ljava/lang/String; = "PPSInterstitialView"

.field private static final ae:D = 0.5

.field private static final b:Ljava/lang/String; = "interstitial_imp_monitor_"

.field private static final d:I = -0x1

.field private static final e:I = -0x1


# instance fields
.field private A:Lcom/huawei/openalliance/ad/ppskit/rz;

.field private B:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

.field private C:Landroid/widget/TextView;

.field private D:Z

.field private E:Landroid/app/Dialog;

.field private F:Landroid/widget/ProgressBar;

.field private G:Z

.field private H:I

.field private I:Z

.field private J:J

.field private K:I

.field private L:J

.field private M:Z

.field private N:Z

.field private O:Z

.field private P:I

.field private Q:I

.field private R:J

.field private S:Z

.field private T:Z

.field private U:I

.field private V:Landroid/content/Context;

.field private W:Z

.field private aa:Z

.field private ab:Lcom/huawei/openalliance/ad/ppskit/nu;

.field private ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

.field private final ad:Ljava/lang/String;

.field private af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

.field private ag:Landroid/widget/TextView;

.field private ah:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDownLoadWithAnimationView;

.field private ai:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

.field private aj:Z

.field private ak:Z

.field private c:Lcom/huawei/openalliance/ad/ppskit/qe;

.field private f:I

.field private g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

.field private l:Landroid/widget/ImageView;

.field private m:I

.field private n:Landroid/view/View;

.field private o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

.field private p:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

.field private q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

.field private r:Landroid/widget/ImageView;

.field private s:Landroid/widget/ImageView;

.field private t:Landroid/os/CountDownTimer;

.field private u:Landroid/view/ViewGroup;

.field private v:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

.field private w:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

.field private x:Landroid/widget/TextView;

.field private y:Z

.field private z:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->J:J

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->K:I

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->L:J

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->M:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->N:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->O:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->S:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->T:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aa:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "interstitial_imp_monitor_"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ad:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aj:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ak:Z

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 8

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->J:J

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->K:I

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->L:J

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->M:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->N:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->O:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->S:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->T:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aa:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "interstitial_imp_monitor_"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ad:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aj:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ak:Z

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {p3}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->J:J

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->K:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->L:J

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->M:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->N:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->O:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->S:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->T:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aa:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "interstitial_imp_monitor_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ad:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aj:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ak:Z

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 8

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {p3}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G:Z

    const/4 p4, -0x1

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->J:J

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->K:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->L:J

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->M:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->N:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->O:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->S:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->T:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aa:Z

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v1, "interstitial_imp_monitor_"

    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ad:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aj:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ak:Z

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static synthetic A(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ProgressBar;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->F:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method private A()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->G()I

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->b(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_f

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aa:Z

    :cond_f
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_26

    :cond_1c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x1

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    :goto_27
    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    const/4 v4, 0x4

    const/4 v5, 0x5

    if-eq v3, v4, :cond_32

    if-ne v3, v5, :cond_30

    goto :goto_32

    :cond_30
    const/4 v3, 0x0

    goto :goto_33

    :cond_32
    :goto_32
    const/4 v3, 0x1

    :goto_33
    if-eqz v0, :cond_3c

    if-eqz v3, :cond_3c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ah:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDownLoadWithAnimationView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    goto :goto_75

    :cond_3c
    const v0, 0x7f0a0ace

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->p:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    const v0, 0x7f0a0ad0

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D()Z

    move-result v0

    if-nez v0, :cond_62

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aa:Z

    if-eqz v0, :cond_5d

    goto :goto_62

    :cond_5d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->p:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    :goto_5f
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    goto :goto_65

    :cond_62
    :goto_62
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    goto :goto_5f

    :goto_65
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0600b7

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_75
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->G()I

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->c(I)Z

    move-result v0

    if-nez v0, :cond_cc

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->K()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v3, 0x8

    if-eqz v0, :cond_a6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_be

    :cond_a6
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;-><init>()V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->K()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->m(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAppRelated(Z)V

    :goto_be
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->G()I

    move-result v0

    if-nez v0, :cond_d1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d1

    :cond_cc
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(Z)V

    :cond_d1
    :goto_d1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$5;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAppDetailClickListener(Lcom/huawei/openalliance/ad/ppskit/ya;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setNeedPerBeforDownload(Z)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    if-eq v0, v1, :cond_e9

    const/4 v3, 0x3

    if-eq v0, v3, :cond_e9

    if-ne v0, v5, :cond_ee

    :cond_e9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setLoadAppIconSelf(Z)V

    :cond_ee
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAdLandingData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    if-eqz v0, :cond_120

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->i:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setCallerPackageName(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->j:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSdkVersion(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->C()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(ZLjava/util/Map;)V

    :cond_120
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ImageView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s:Landroid/widget/ImageView;

    return-object p0
.end method

.method private B()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D()Z

    move-result v0

    if-nez v0, :cond_a

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aa:Z

    if-eqz v0, :cond_18

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    if-eqz v0, :cond_18

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_18

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_18
    return-void
.end method

.method private C()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    if-eqz v1, :cond_31

    const-string v2, "appId"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->x()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->y()Ljava/lang/String;

    move-result-object v1

    const-string v2, "thirdId"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2a

    const-string v1, "1"

    goto :goto_2c

    :cond_2a
    const-string v1, "0"

    :goto_2c
    const-string v2, "is_allow_gp_action"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_31
    return-object v0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->F()V

    return-void
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    return-object p0
.end method

.method private D()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->d(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_18

    :cond_16
    const/4 v0, 0x0

    return v0

    :cond_18
    :goto_18
    const/4 v0, 0x1

    return v0
.end method

.method public static synthetic E(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ImageView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->r:Landroid/widget/ImageView;

    return-object p0
.end method

.method private E()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nj;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nn;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/b;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l:Landroid/widget/ImageView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    if-eqz v0, :cond_62

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->d()Z

    move-result v1

    if-nez v1, :cond_58

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l:Landroid/widget/ImageView;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_58
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->Q:I

    if-gtz v1, :cond_62

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->Q:I

    :cond_62
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->Q:I

    if-gtz v0, :cond_6f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->N()J

    move-result-wide v0

    long-to-int v1, v0

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->Q:I

    :cond_6f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n:Landroid/view/View;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$8;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    return p0
.end method

.method private F()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    if-eqz v0, :cond_14

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ad:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->v()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    :cond_14
    return-void
.end method

.method public static synthetic G(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f:I

    return p0
.end method

.method private G()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a()V

    return-void
.end method

.method public static synthetic H(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->S:Z

    return p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y()Z

    move-result p0

    return p0
.end method

.method public static synthetic J(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x()Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->R:J

    return-wide p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Landroid/app/Dialog;)Landroid/app/Dialog;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->E:Landroid/app/Dialog;

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Lcom/huawei/openalliance/ad/ppskit/inter/data/b;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    return-object p1
.end method

.method private a(IZ)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-eqz p2, :cond_14

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->e(I)I

    move-result p1

    if-nez p1, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_14
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->b(IZ)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_ce

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    const/4 v1, 0x1

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    const/4 v1, 0x3

    const/16 v2, 0x8

    if-ne v0, v1, :cond_3b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    const/16 v5, 0xe

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->a(Landroid/content/Context;I)F

    move-result p1

    float-to-int p1, p1

    sub-int/2addr v4, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_3b
    const/4 v1, 0x4

    if-ne v0, v1, :cond_75

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->a(Landroid/content/Context;I)F

    move-result p1

    float-to-int p1, p1

    sub-int/2addr v3, p1

    iget p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    iget v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v2, p1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v3, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_75
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    const/4 v5, 0x2

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->a(Landroid/content/Context;I)F

    move-result v5

    float-to-int v5, v5

    add-int/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ah:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDownLoadWithAnimationView;

    if-eqz v0, :cond_ce

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const/16 v3, 0xc

    invoke-static {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->a(Landroid/content/Context;I)F

    move-result p1

    float-to-int p1, p1

    add-int/2addr v2, p1

    iget p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ah:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDownLoadWithAnimationView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_ce
    return-void
.end method

.method private a(Landroid/content/Context;III)V
    .registers 5

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->u:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 9

    const/4 v0, 0x1

    if-eqz p2, :cond_2a

    sget-object v1, Lga/d;->h:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    if-eqz p2, :cond_2a

    const/4 v1, 0x0

    :try_start_c
    invoke-virtual {p2, v1, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    const-string v3, "PPSInterstitialView"

    const-string v4, "mFullScreen %s"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v5, v0, [Ljava/lang/Object;

    aput-object v2, v5, v1

    invoke-static {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_21
    .catchall {:try_start_c .. :try_end_21} :catchall_25

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_2a

    :catchall_25
    move-exception p1

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    throw p1

    :cond_2a
    :goto_2a
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/rz;

    invoke-direct {p2, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/rz;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/nu;

    invoke-direct {p1, p0, p0}, Lcom/huawei/openalliance/ad/ppskit/nu;-><init>(Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/nu$a;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->W:Z

    return-void
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 14

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSInterstitialView"

    const-string v4, "insreTemplate %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    const v2, 0x7f0600cc

    const v4, 0x7f0a0acb

    if-ne v0, v1, :cond_2f

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2f

    const v0, 0x7f0d00c0

    invoke-direct {p0, p1, v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;III)V

    goto/16 :goto_a6

    :cond_2f
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    const v5, 0x7f0d00c2

    if-eqz v0, :cond_54

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    const v6, 0x7f0600f3

    if-eq v0, v1, :cond_a3

    const/4 v7, 0x2

    if-eq v0, v7, :cond_54

    const/4 v7, 0x3

    const v8, 0x7f0a0ac7

    const v9, 0x7f0a0ac8

    if-eq v0, v7, :cond_89

    const/4 v7, 0x4

    const v10, 0x7f0a0ac9

    if-eq v0, v7, :cond_7a

    const/4 v7, 0x5

    if-eq v0, v7, :cond_58

    :cond_54
    invoke-direct {p0, p1, v5, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;III)V

    goto :goto_a6

    :cond_58
    const v0, 0x7f0d00c5

    invoke-direct {p0, p1, v0, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;III)V

    invoke-virtual {p0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setLoadAppIconSelf(Z)V

    :goto_69
    invoke-virtual {p0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    invoke-virtual {p0, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDownLoadWithAnimationView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ah:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDownLoadWithAnimationView;

    goto :goto_a6

    :cond_7a
    const v0, 0x7f0d00c4

    invoke-direct {p0, p1, v0, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;III)V

    invoke-virtual {p0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    goto :goto_69

    :cond_89
    const v0, 0x7f0d00c3

    invoke-direct {p0, p1, v0, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;III)V

    invoke-virtual {p0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setLoadAppIconSelf(Z)V

    invoke-virtual {p0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    goto :goto_a6

    :cond_a3
    invoke-direct {p0, p1, v5, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;III)V

    :goto_a6
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bh(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f:I

    const v0, 0x7f0a0ad6

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0a12f5

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n:Landroid/view/View;

    const v0, 0x7f0a0ad2

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->B:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D:Z

    if-eqz v0, :cond_e9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->B:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_e9
    const v0, 0x7f0a0606

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D:Z

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bl()Z

    move-result v2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bk()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(ZZLjava/lang/String;)Z

    move-result v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-virtual {v2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->a(Landroid/content/Context;Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-virtual {v2, p0, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->a(Lcom/huawei/openalliance/ad/ppskit/nz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->getAdLabel()Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->getAdSource()Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->C:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    if-eq p1, v1, :cond_139

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D:Z

    if-nez p1, :cond_12d

    goto :goto_139

    :cond_12d
    const p1, 0x7f0a0ad3

    :goto_130
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l:Landroid/widget/ImageView;

    goto :goto_13d

    :cond_139
    :goto_139
    const p1, 0x7f0a0ad4

    goto :goto_130

    :goto_13d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(IZ)I

    move-result p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    const p1, 0x7f0a0aca

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->r:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0a0ace

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->p:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    const p1, 0x7f0a0ad0

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    const p1, 0x7f0a0ad1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0a0ad5

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->F:Landroid/widget/ProgressBar;

    const p1, 0x7f0a0ac5

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->i()V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0600cc

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->setVideoBackgroundColor(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->setVideoScaleMode(I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_51

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    if-eq p1, v1, :cond_4b

    const/4 v2, 0x2

    if-eq p1, v2, :cond_4b

    const/4 v2, 0x3

    if-eq p1, v2, :cond_40

    const/4 v2, 0x4

    if-eq p1, v2, :cond_40

    const/4 v2, 0x5

    if-eq p1, v2, :cond_40

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    return-void

    :cond_40
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->setUnUseDefault(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    return-void

    :cond_4b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    return-void

    :cond_51
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 5

    if-eqz p1, :cond_35

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIconUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_35

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_35

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_20

    const/4 v1, 0x3

    if-eq v0, v1, :cond_20

    const/4 v1, 0x5

    if-ne v0, v1, :cond_35

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIconUrl()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    invoke-virtual {v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Landroid/widget/ImageView;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    :cond_35
    :goto_35
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/qe;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    if-eqz v0, :cond_10

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/qe;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s:Landroid/widget/ImageView;

    if-eqz v0, :cond_21

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_21

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qu;->h()V

    :cond_21
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(IZ)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Lcom/huawei/openalliance/ad/ppskit/xz;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/xz;)V
    .registers 9

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->a()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->b()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->c()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    aput-object v3, v5, v0

    const/4 v0, 0x2

    aput-object v4, v5, v0

    const-string v0, "PPSInterstitialView"

    const-string v2, "onClick, isAppRelated: %s, isHandled: %s, destination:%s"

    invoke-static {v0, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

    if-eqz v0, :cond_32

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;->i()V

    :cond_32
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->b()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Ljava/lang/Integer;)V

    return-void

    :cond_3f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->d()Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->b(Ljava/lang/Integer;)Z

    return-void
.end method

.method private a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    const/4 v1, 0x1

    if-eqz v0, :cond_4b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;Ljava/lang/Integer;)Z

    move-result v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->O()Z

    move-result v2

    if-eqz v2, :cond_20

    if-eqz v0, :cond_5b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->a()Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_5b

    :cond_20
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz v2, :cond_2f

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v2, v3, v4, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/rz;->a(JILjava/lang/Integer;)V

    :cond_2f
    if-eqz v0, :cond_36

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->a(Z)V

    :cond_36
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->O()Z

    move-result p1

    if-eqz p1, :cond_3f

    goto :goto_5b

    :cond_3f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->f(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    if-eqz p1, :cond_4b

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qu;->g()V

    :cond_4b
    if-eqz p3, :cond_5b

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_5b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz p1, :cond_5b

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/rz;->a(Z)V

    :cond_5b
    :goto_5b
    return-void
.end method

.method private a(Z)V
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(IZ)I

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l:Landroid/widget/ImageView;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    :cond_12
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aj:Z

    return p1
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)I
    .registers 7

    const/4 v0, 0x2

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    if-eqz v1, :cond_12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->E()I

    move-result v1

    goto :goto_13

    :cond_12
    const/4 v1, 0x2

    :goto_13
    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_21

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_21

    return v0

    :cond_21
    if-lt v1, v3, :cond_6a

    const/4 v2, 0x5

    if-le v1, v2, :cond_27

    goto :goto_6a

    :cond_27
    if-eq v1, v3, :cond_2b

    if-ne v1, v2, :cond_42

    :cond_2b
    if-eqz p1, :cond_6a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    if-eqz v2, :cond_6a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIconUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_42

    goto :goto_6a

    :cond_42
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    if-ne v0, v2, :cond_51

    if-eq v1, v3, :cond_51

    return v0

    :cond_51
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result v2

    if-eqz v2, :cond_5f

    const/16 v4, 0x8

    if-ne v4, v2, :cond_62

    :cond_5f
    if-eq v1, v3, :cond_62

    return v0

    :cond_62
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-nez p1, :cond_69

    return v0

    :cond_69
    return v1

    :cond_6a
    :goto_6a
    return v0
.end method

.method private b(IZ)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_18

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v0

    const v0, 0x7f110007

    invoke-virtual {p2, v0, p1, v1}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_18
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v0

    const v0, 0x7f110003

    invoke-virtual {p2, v0, p1, v1}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->i:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f(I)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G:Z

    return p1
.end method

.method private b(Ljava/lang/Integer;)Z
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->C()Ljava/util/Map;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/uriaction/p;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Z)Lcom/huawei/openalliance/ad/ppskit/xe;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->a()Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

    if-eqz v1, :cond_1c

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;->g()V

    :cond_1c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz v1, :cond_28

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ai:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    invoke-virtual {v1, v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/rz;->a(Lcom/huawei/openalliance/ad/ppskit/xe;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ai:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    :cond_28
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Ljava/lang/Integer;)V

    return v3

    :cond_30
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/nu;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    return-object p0
.end method

.method private c(I)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    if-eqz v0, :cond_f

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    if-ltz v0, :cond_f

    sub-int/2addr p1, v0

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->J:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    :cond_f
    const/4 p1, -0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    return-void
.end method

.method private c(JI)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    if-eqz v0, :cond_27

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->M:Z

    if-nez v1, :cond_27

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->v()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-lez v2, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->w()I

    move-result v0

    if-lt p3, v0, :cond_27

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->M:Z

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_27
    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Z)V

    return-void
.end method

.method private c(Ljava/lang/Integer;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_20

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/nu;->d()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/nu;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_20
    return-void
.end method

.method private c(Z)V
    .registers 6

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSInterstitialView"

    const-string v3, "resume %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_1e

    :cond_18
    if-eqz p1, :cond_1f

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ak:Z

    if-eqz p1, :cond_1f

    :goto_1e
    return-void

    :cond_1f
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ak:Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    if-eqz p1, :cond_3a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->p()V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    if-eqz p1, :cond_35

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->g()V

    goto :goto_3a

    :cond_35
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->h()V

    :cond_3a
    :goto_3a
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Z)V

    return-void
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x()I

    move-result p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->a(I)Z

    move-result p1

    return p1
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    return-object p0
.end method

.method private d(I)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_e
    :try_start_e
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    const-string v2, "insre"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;I)V

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_31} :catch_32

    return-void

    :catch_32
    const-string p1, "PPSInterstitialView"

    const-string v0, "Glide load Exception"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->T:Z

    return p1
.end method

.method private e(I)I
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->Q:I

    div-int/lit16 v0, v0, 0x3e8

    sub-int/2addr v0, p1

    if-gez v0, :cond_9

    const/4 p1, 0x0

    return p1

    :cond_9
    return v0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/rz;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->S:Z

    return p1
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    return-object p0
.end method

.method private f(I)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    :cond_d
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$2;

    int-to-long v3, p1

    const-wide/16 v5, 0x1f4

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;JJ)V

    iput-object v1, v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t:Landroid/os/CountDownTimer;

    invoke-virtual {v1}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A()V

    return-void
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k()V

    return-void
.end method

.method private i()V
    .registers 7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;I)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    int-to-double v2, v0

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double v2, v2, v4

    double-to-int v0, v2

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    return-void
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->j()V

    return-void
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    return-object p0
.end method

.method private j()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->i:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bk(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_28

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->U:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_28

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->u:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    if-eqz v0, :cond_28

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    :cond_28
    return-void
.end method

.method private k()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_64

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    const/4 v1, 0x3

    const/4 v2, 0x4

    if-eq v0, v1, :cond_14

    if-eq v0, v2, :cond_14

    const/4 v1, 0x5

    if-eq v0, v1, :cond_14

    goto :goto_64

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    if-eqz v0, :cond_64

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    if-nez v1, :cond_1d

    goto :goto_64

    :cond_1d
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAdLandingData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    if-eqz v0, :cond_57

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->A()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_57

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->A()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppDesc()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_57

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->A()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppDesc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5c

    :cond_57
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ag:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_5c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->B()V

    :cond_64
    :goto_64
    return-void
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s()Z

    move-result p0

    return p0
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->E()V

    return-void
.end method

.method private m()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;->i()V

    :cond_7
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Ljava/lang/Integer;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->b(Ljava/lang/Integer;)Z

    return-void
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D:Z

    return p0
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->C:Landroid/widget/TextView;

    return-object p0
.end method

.method private n()V
    .registers 3

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->z:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$b;

    if-eqz v1, :cond_c

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$b;->f_()V

    :cond_c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/rz;->b()V

    :cond_13
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Ljava/lang/Integer;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

    if-eqz v0, :cond_20

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;->l()V

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t:Landroid/os/CountDownTimer;

    :cond_2a
    return-void
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->B:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    return-object p0
.end method

.method private o()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->r:Landroid/widget/ImageView;

    if-eqz v0, :cond_11

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

    if-eqz v0, :cond_18

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;->j()V

    :cond_18
    return-void
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/app/Dialog;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->E:Landroid/app/Dialog;

    return-object p0
.end method

.method private p()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->q()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v()V

    return-void

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f130281

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_28
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G:Z

    if-eqz v0, :cond_30

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->z()V

    return-void

    :cond_30
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v()V

    return-void
.end method

.method public static synthetic q(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n()V

    return-void
.end method

.method private q()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t()Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "PPSInterstitialView"

    const-string v1, "in play"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->r()Z

    move-result v0

    return v0
.end method

.method public static synthetic r(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    return-object p0
.end method

.method private r()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1a

    :cond_19
    return v1

    :cond_1a
    :goto_1a
    const/4 v0, 0x1

    return v0
.end method

.method public static synthetic s(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->af:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    return-object p0
.end method

.method private s()Z
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    const-string v3, "insre"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v2

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_32

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_30

    goto :goto_32

    :cond_30
    const/4 v0, 0x0

    goto :goto_33

    :cond_32
    :goto_32
    const/4 v0, 0x1

    :goto_33
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    aput-object v2, v3, v1

    const-string v1, "PPSInterstitialView"

    const-string v2, "cache %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private setAdInfoWrapper(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setTryResumeVideoView(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ak:Z

    return-void
.end method

.method public static synthetic t(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/view/ViewGroup;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->u:Landroid/view/ViewGroup;

    return-object p0
.end method

.method private t()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->b()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    return v1
.end method

.method public static synthetic u(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    return p0
.end method

.method private u()V
    .registers 3

    const-string v0, "PPSInterstitialView"

    const-string v1, "loop"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->r()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v()V

    return-void

    :cond_11
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a()V

    :cond_1c
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n:Landroid/view/View;

    if-eqz v0, :cond_27

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_27
    return-void
.end method

.method private v()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "PPSInterstitialView"

    const-string v1, "played"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n:Landroid/view/View;

    if-eqz v0, :cond_17

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    if-eqz v0, :cond_1f

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Z)V

    :cond_1f
    return-void
.end method

.method public static synthetic v(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    return p0
.end method

.method public static synthetic w(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    return-object p0
.end method

.method private w()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic x(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->p()V

    return-void
.end method

.method private x()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->i()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method private y()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->i()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic y(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->T:Z

    return p0
.end method

.method public static synthetic z(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->K:I

    return p0
.end method

.method private z()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Z)V

    return-void
.end method

.method public a(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSInterstitialView"

    const-string v2, "onDurationReady %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-lez p1, :cond_15

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->Q:I

    :cond_15
    return-void
.end method

.method public a(JI)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ad:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->S:Z

    if-eqz v0, :cond_24

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x()Z

    move-result v0

    if-eqz v0, :cond_24

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_24

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->R:J

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nu;->d()J

    move-result-wide v3

    sub-long/2addr v1, v3

    sub-long/2addr p1, v1

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(JI)V

    :cond_24
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;ILjava/lang/String;)V
    .registers 8

    const-string v0, "refresh ui error"

    const-string v1, "PPSInterstitialView"

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->i:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->j:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->P:I

    :try_start_c
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-direct {p0, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz p3, :cond_1a

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->u:Landroid/view/ViewGroup;

    invoke-virtual {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/rz;->a(Landroid/view/ViewGroup;)V

    :cond_1a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->setAdInfoWrapper(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p4

    invoke-interface {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bh(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f:I

    const/4 p2, 0x1

    if-eqz p3, :cond_53

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ah()Ljava/util/List;

    move-result-object p4

    if-eqz p4, :cond_53

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-interface {p4, v2, p3, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/qe;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/pp;Z)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 p4, 0x0

    invoke-interface {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/qe;->a(Z)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/qp;->b()V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-direct {p0, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/qe;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_53
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->i:Ljava/lang/String;

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/kl;->bj(Ljava/lang/String;)I

    move-result p1

    if-ne p1, p2, :cond_7e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s:Landroid/widget/ImageView;

    if-eqz p1, :cond_7e

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    const/4 p3, 0x3

    if-eq p2, p3, :cond_7e

    const/4 p3, 0x4

    if-eq p2, p3, :cond_7e

    const/4 p3, 0x5

    if-eq p2, p3, :cond_7e

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 p2, -0x1

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/ViewGroup;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->l()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->m()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;Ljava/lang/String;)V
    :try_end_98
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_98} :catch_99
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_98} :catch_99

    return-void

    :catch_99
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    if-eqz v0, :cond_27

    if-eqz p1, :cond_27

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_20

    const/4 v0, 0x3

    if-eq p1, v0, :cond_11

    goto :goto_27

    :cond_11
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->O:Z

    if-nez p1, :cond_27

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qz;->l()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qe;->a()V

    return-void

    :cond_20
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ra;->a:Lcom/huawei/openalliance/ad/ppskit/ra;

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/qz;->a(Lcom/huawei/openalliance/ad/ppskit/ra;)V

    :cond_27
    :goto_27
    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_d

    const-string p1, "PPSInterstitialView"

    const-string v0, "video start"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->W:Z

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    const/4 v0, 0x0

    if-eqz p1, :cond_19

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_19
    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->W:Z

    :cond_1b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->F:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_24

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_24
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    if-nez p1, :cond_2f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

    if-eqz p1, :cond_2f

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;->m()V

    :cond_2f
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    return-void
.end method

.method public a(Ljava/lang/String;II)V
    .registers 15

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    const/4 v0, 0x1

    if-nez p2, :cond_e

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    if-gez v1, :cond_e

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    goto :goto_34

    :cond_e
    if-eqz p2, :cond_34

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    if-ltz p2, :cond_34

    sub-int p2, p3, p2

    int-to-long v1, p2

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->J:J

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz p2, :cond_27

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->L:J

    add-long/2addr v3, v1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/nu;->c()I

    move-result p2

    invoke-direct {p0, v3, v4, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(JI)V

    :cond_27
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz v5, :cond_34

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    int-to-long v7, p3

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->Q:I

    int-to-long v9, p2

    invoke-virtual/range {v5 .. v10}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Landroid/content/Context;JJ)V

    :cond_34
    :goto_34
    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->Q:I

    if-le p3, p2, :cond_3b

    if-lez p2, :cond_3b

    move p3, p2

    :cond_3b
    div-int/lit16 v1, p3, 0x3e8

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f:I

    mul-int/lit16 v2, v2, 0x3e8

    if-lt v2, p2, :cond_47

    div-int/lit16 p2, p2, 0x3e8

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f:I

    :cond_47
    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f:I

    sub-int/2addr p2, v1

    const/4 v2, 0x0

    if-lez p2, :cond_51

    invoke-direct {p0, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(IZ)V

    goto :goto_5b

    :cond_51
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->r:Landroid/widget/ImageView;

    if-eqz p2, :cond_58

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_58
    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(IZ)V

    :goto_5b
    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->Q:I

    if-lt p3, p2, :cond_83

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->L:J

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    sub-int p2, p3, p2

    int-to-long v2, p2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->L:J

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    if-eqz p2, :cond_70

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->c(I)V

    :cond_70
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    if-eqz p2, :cond_79

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_79
    const-string p2, "PPSInterstitialView"

    const-string v0, "check end"

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Ljava/lang/String;I)V

    :cond_83
    return-void
.end method

.method public a(Ljava/lang/String;III)V
    .registers 7

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x:Landroid/widget/TextView;

    if-eqz p1, :cond_9

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->r:Landroid/widget/ImageView;

    const/4 v0, 0x0

    if-eqz p1, :cond_11

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_11
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2d

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f130281

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_2d
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

    if-eqz p1, :cond_37

    invoke-interface {p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;->a(II)V

    :cond_37
    return-void
.end method

.method public b()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y:Z

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Z)V

    return-void
.end method

.method public b(I)V
    .registers 2

    return-void
.end method

.method public b(JI)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ad:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->N:Z

    if-nez v0, :cond_13

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->N:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz v0, :cond_13

    invoke-virtual {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/rz;->a(JI)V

    :cond_13
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g()V

    return-void
.end method

.method public b(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(I)V

    return-void
.end method

.method public b(Z)V
    .registers 3

    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G:Z

    if-nez p1, :cond_18

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t()Z

    move-result p1

    if-eqz p1, :cond_18

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s()Z

    move-result p1

    if-nez p1, :cond_18

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->z()V

    :cond_18
    return-void
.end method

.method public c()V
    .registers 3

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->L:J

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->S:Z

    if-eqz v0, :cond_11

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->F()V

    :cond_11
    return-void
.end method

.method public c(Ljava/lang/String;I)V
    .registers 3

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->O:Z

    if-nez p1, :cond_7

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(I)V

    :cond_7
    return-void
.end method

.method public d()V
    .registers 6

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->M:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->N:Z

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    if-eqz v4, :cond_19

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->f(Z)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->a(Z)V

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz v0, :cond_25

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/rz;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(J)V

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    if-eqz v0, :cond_31

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a(J)V

    :cond_31
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz v0, :cond_38

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/rz;->c()V

    :cond_38
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f()V

    return-void
.end method

.method public d(Ljava/lang/String;I)V
    .registers 9

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->O:Z

    if-nez p1, :cond_18

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->O:Z

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A:Lcom/huawei/openalliance/ad/ppskit/rz;

    if-eqz v0, :cond_18

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->V:Landroid/content/Context;

    int-to-long v2, p2

    move-wide v4, v2

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Landroid/content/Context;JJ)V

    :cond_18
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->u()V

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

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ai:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    goto :goto_10

    :catchall_e
    move-exception v1

    goto :goto_19

    :cond_10
    :goto_10
    if-ne v0, v1, :cond_2d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ai:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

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

    const-string v1, "PPSInterstitialView"

    const-string v2, "dispatchTouchEvent exception : %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2d
    :goto_2d
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public e()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ac:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/c;

    return-void
.end method

.method public f()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Z)V

    return-void
.end method

.method public g()V
    .registers 3

    const-string v0, "PPSInterstitialView"

    const-string v1, "pauseView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->setTryResumeVideoView(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->d()V

    :cond_12
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w()Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n:Landroid/view/View;

    if-eqz v1, :cond_1f

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->a()V

    :cond_26
    return-void
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public getmInsreTemplate()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m:I

    return v0
.end method

.method public h()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ad:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nu;->b()V

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    if-eqz v0, :cond_24

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->setTryResumeVideoView(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->f()V

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->e()V

    :cond_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t:Landroid/os/CountDownTimer;

    :cond_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qe;->a()V

    return-void
.end method

.method public l()V
    .registers 1

    return-void
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const-string v0, "PPSInterstitialView"

    const-string v1, "onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nw;->e()V

    :cond_11
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aj:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->aj:Z

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/an;->b()V

    const v0, 0x7f0a0aca

    if-ne p1, v0, :cond_18

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n()V

    goto :goto_33

    :cond_18
    const v0, 0x7f0a0ad6

    if-eq p1, v0, :cond_30

    const v0, 0x7f0a0ad1

    if-eq p1, v0, :cond_30

    const v0, 0x7f0a0acb

    if-ne p1, v0, :cond_28

    goto :goto_30

    :cond_28
    const-string p1, "PPSInterstitialView"

    const-string v0, "un handle action"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_33

    :cond_30
    :goto_30
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m()V

    :goto_33
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$3;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    const-wide/16 v0, 0x1f4

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSInterstitialView"

    const-string v1, "onDetechedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nw;->f()V

    :cond_11
    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->ab:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nw;->g()V

    :cond_a
    return-void
.end method

.method public setOnCloseListener(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->z:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$b;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    if-nez v0, :cond_a

    goto/16 :goto_133

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Lcom/huawei/openalliance/ad/ppskit/inter/data/b;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/nu;

    move-result-object v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/nu;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->v()J

    move-result-wide v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->w()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nu;->b(JI)V

    :cond_3f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/rz;

    move-result-object v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/rz;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/rz;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/b;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_5c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->g()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_79

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_79
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->g(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v4

    invoke-interface {v0, v3, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->l(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    const v2, 0x7f0801dc

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->k()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z

    move-result v2

    if-eqz v2, :cond_d9

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_d9

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e2

    :cond_d9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->n(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_e2
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->m(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z

    move-result v0

    if-nez v0, :cond_133

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->s()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ab()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->s()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_125

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;->a()V

    goto :goto_125

    :cond_11c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;->setAdChoiceIcon(Ljava/lang/String;)V

    :cond_125
    :goto_125
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->o(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_133
    :goto_133
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass1.ViewOnClickListenerC01701 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v0

    if-eqz v0, :cond_55

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->s()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v0

    if-nez v0, :cond_19

    goto :goto_55

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->s()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->az()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ab()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->aa()Ljava/lang/String;

    :cond_3c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Z

    return-void

    :cond_48
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->a(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Z)V

    return-void

    :cond_55
    :goto_55
    const-string p1, "PPSInterstitialView"

    const-string v0, "AdInfo is null or contentData is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$10)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->H(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z

    move-result v1

    if-eqz v1, :cond_42

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->I(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->J(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z

    move-result v1

    if-eqz v1, :cond_42

    :cond_1e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/nu;

    move-result-object v1

    if-eqz v1, :cond_42

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->v()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/nu;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/nu;->c()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_42
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$2;
.super Landroid/os/CountDownTimer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;JJ)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->E(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public onTick(J)V
    .registers 7

    const-wide/16 v0, 0x3e8

    div-long v0, p1, v0

    long-to-int v1, v0

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    add-int/lit8 v2, v1, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;IZ)V

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const/4 p1, 0x1

    aput-object p2, v0, p1

    const-string p1, "PPSInterstitialView"

    const-string p2, "count down time: %d seconds: %d"

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->p(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->p(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->p(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1d
    const-string v0, "PPSInterstitialView"

    const-string v1, "pop up dialog"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f13023a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v1, 0x7f1302a9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const v1, 0x7f1302a8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4$1;

    invoke-direct {v7, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;)V

    const-string v3, ""

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ai;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;)Landroid/app/Dialog;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Landroid/app/Dialog;)Landroid/app/Dialog;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->p(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass4.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$4$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)V

    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->q(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$5)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ya;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/xz;)V
    .registers 7

    const-string v0, "PPSInterstitialView"

    if-eqz p1, :cond_27

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->e()Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_b

    goto :goto_27

    :cond_b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->e()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "action: %d"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v2, :cond_21

    return-void

    :cond_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Lcom/huawei/openalliance/ad/ppskit/xz;)V

    return-void

    :cond_27
    :goto_27
    const-string p1, "invalid click"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$6)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "PPSInterstitialView"

    const-string v1, "get icon failed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    if-eqz p2, :cond_18

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/content/Context;

    move-result-object p1

    const/high16 v0, 0x40a00000    # 5.0f

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;FF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_18
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass6.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$6$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;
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

.field final synthetic b:Landroid/graphics/drawable/Drawable;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->a:Landroid/graphics/drawable/Drawable;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->b:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->r(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAppIconImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->s(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAppIconImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->a:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Lcom/huawei/openalliance/ad/ppskit/jk;

    if-nez v0, :cond_6a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->b:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->u(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->d(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/view/ViewGroup;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :cond_6a
    const-string v0, "PPSInterstitialView"

    const-string v1, "get icon suucess"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$7)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z

    move-result p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->h()V

    goto :goto_1b

    :cond_12
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->w(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;->g()V

    :goto_1b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/rz;

    move-result-object p1

    if-eqz p1, :cond_34

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Lcom/huawei/openalliance/ad/ppskit/rz;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->v(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/rz;->b(Z)V

    :cond_34
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$8)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$8;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->x(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$9)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "PPSInterstitialView"

    const-string v1, "loadImage fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass9.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$9$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->F(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_33

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->t(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {v2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0600b3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_33
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->a:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Lcom/huawei/openalliance/ad/ppskit/jk;

    if-nez v0, :cond_6d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->B(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;J)J

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->C(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    goto :goto_8b

    :cond_6d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->B(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->a:Landroid/graphics/drawable/Drawable;

    move-object v1, v0

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/jk;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v3, v3, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jm;)V

    :goto_8b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->G(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.AnonymousClass9.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$9$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->E(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->B(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;

    iget v1, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$9;->a:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.a (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$a)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/jm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

.field private b:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->b:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->y(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->z(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)I

    move-result v1

    if-eq v0, v1, :cond_51

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->z(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)I

    move-result v1

    if-eq v0, v1, :cond_51

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->A(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->B(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;J)J

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->C(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    :cond_51
    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->D(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;->E(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public c()V
    .registers 1

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.b (com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView$b)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract f_()V
.end method
