###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView (com.huawei.openalliance.ad.ppskit.views.PPSRewardView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;
.super Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;
.implements Lcom/huawei/openalliance/ad/ppskit/nn;
.implements Lcom/huawei/openalliance/ad/ppskit/nu$a;
.implements Lcom/huawei/openalliance/ad/ppskit/pp;
.implements Lcom/huawei/openalliance/ad/ppskit/yf;
.implements Lcom/huawei/openalliance/ad/ppskit/ym;
.implements Lcom/huawei/openalliance/ad/ppskit/yp;


# static fields
.field private static final a:Ljava/lang/String; = "PPSRewardView"

.field private static final aq:I = 0x20

.field private static final ar:I = 0x10

.field private static final as:I = 0x1c

.field private static final at:I = 0xe

.field private static final au:I = 0xc

.field private static final av:I = 0x0

.field private static final b:D = 0.5


# instance fields
.field private A:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

.field private B:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

.field private C:Landroid/widget/ProgressBar;

.field private D:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

.field private E:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

.field private F:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

.field private G:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

.field private H:Landroid/widget/TextView;

.field private I:Z

.field private J:Z

.field private K:Z

.field private L:Z

.field private M:Z

.field private N:Z

.field private O:Z

.field private P:Z

.field private Q:Z

.field private R:Z

.field private S:Z

.field private T:Z

.field private U:Z

.field private V:Z

.field private W:Z

.field private aA:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;

.field private final aB:Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

.field private aC:Lcom/huawei/openalliance/ad/ppskit/constant/dw;

.field private aD:Landroid/view/View$OnClickListener;

.field private aa:Z

.field private ab:Z

.field private ac:Z

.field private ad:Z

.field private ae:I

.field private af:I

.field private ag:I

.field private ah:I

.field private ai:I

.field private aj:J

.field private ak:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

.field private al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

.field private am:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

.field private an:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

.field private ao:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field private ap:Ljava/lang/String;

.field private aw:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

.field private ax:Z

.field private ay:Z

.field private az:Lcom/huawei/openalliance/ad/ppskit/nl;

.field private c:Landroid/content/Context;

.field private d:Lcom/huawei/openalliance/ad/ppskit/sr;

.field private e:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;

.field private f:Lcom/huawei/openalliance/ad/ppskit/nu;

.field private g:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

.field private h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

.field private j:Landroid/widget/TextView;

.field private k:Landroid/widget/ImageView;

.field private l:Landroid/widget/ImageView;

.field private m:Landroid/view/ViewGroup;

.field private n:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

.field private o:Landroid/widget/TextView;

.field private p:Landroid/widget/RelativeLayout;

.field private q:Landroid/widget/LinearLayout;

.field private r:Landroid/app/AlertDialog;

.field private s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

.field private t:Landroid/app/Dialog;

.field private u:Landroid/app/Dialog;

.field private v:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

.field private w:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

.field private x:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

.field private y:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

.field private z:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->r:Landroid/app/AlertDialog;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->I:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->J:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->L:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->M:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->N:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->R:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->S:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->V:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aa:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ab:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ac:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->af:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ai:I

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aj:J

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ax:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ay:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zl;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/zl;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->az:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zi;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/zi;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aA:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zn;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/zn;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aB:Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zo;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/zo;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aC:Lcom/huawei/openalliance/ad/ppskit/constant/dw;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zm;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/zm;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aD:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->r:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->I:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->J:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->L:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->M:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->N:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->R:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->S:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->V:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aa:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ab:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ac:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->af:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ai:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aj:J

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ax:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ay:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zl;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zl;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->az:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zi;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zi;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aA:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zn;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zn;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aB:Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zo;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zo;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aC:Lcom/huawei/openalliance/ad/ppskit/constant/dw;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zm;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zm;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aD:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->r:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->I:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->J:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->L:Z

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->M:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->N:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->R:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->S:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->V:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aa:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ab:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ac:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->af:I

    const/4 p3, -0x1

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ai:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aj:J

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ax:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ay:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zl;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zl;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->az:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zi;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zi;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aA:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zn;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zn;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aB:Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zo;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zo;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aC:Lcom/huawei/openalliance/ad/ppskit/constant/dw;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zm;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zm;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aD:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->r:Landroid/app/AlertDialog;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->I:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->J:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->L:Z

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->M:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->N:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->R:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->S:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->V:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aa:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ab:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ac:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->af:I

    const/4 p3, -0x1

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ai:I

    const-wide/16 p3, -0x1

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aj:J

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ax:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ay:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zl;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zl;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->az:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zi;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zi;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aA:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zn;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zn;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aB:Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zo;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zo;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aC:Lcom/huawei/openalliance/ad/ppskit/constant/dw;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zm;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zm;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aD:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;)V

    return-void
.end method

.method private D()V
    .registers 7

    const-string v0, "PPSRewardView"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_49

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->af:I

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(I)Z

    move-result v1

    if-eqz v1, :cond_49

    const v1, 0x7f0a0f68

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setRewardView(Landroid/view/ViewGroup;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;)I

    move-result v1

    const-string v2, "top:%s"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardView()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2, v5, v1, v5, v5}, Landroid/view/View;->setPadding(IIII)V
    :try_end_46
    .catchall {:try_start_2 .. :try_end_46} :catchall_47

    return-void

    :catchall_47
    move-exception v1

    goto :goto_4a

    :cond_49
    return-void

    :goto_4a
    const-string v2, "adaptStatusBar error:"

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private E()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->I()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_18
    return-void
.end method

.method private F()V
    .registers 5

    const-string v0, "PPSRewardView"

    const-string v1, "initTemplateView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x4

    if-eq v0, v1, :cond_27

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    if-eq v0, v2, :cond_27

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_27

    goto :goto_89

    :cond_27
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    if-eqz v0, :cond_89

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    if-nez v0, :cond_32

    goto :goto_89

    :cond_32
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAdLandingData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-eqz v0, :cond_7c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->y()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_7c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->y()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppDesc()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->y()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppDesc()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_81

    :cond_7c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_81
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->E()V

    :cond_89
    :goto_89
    return-void
.end method

.method private G()Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->c(I)Z

    move-result v0

    return v0
.end method

.method private H()Z
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->G()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    if-nez v0, :cond_f

    return v1

    :cond_f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    if-nez v0, :cond_1a

    return v1

    :cond_1a
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    if-ne v2, v0, :cond_24

    const/4 v0, 0x1

    return v0

    :cond_24
    return v1
.end method

.method private I()Z
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->G()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->d(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_1a

    :cond_18
    const/4 v0, 0x0

    return v0

    :cond_1a
    :goto_1a
    const/4 v0, 0x1

    return v0
.end method

.method private J()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ao:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    const-string v3, "insre"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v2

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_28

    goto :goto_2a

    :cond_28
    const/4 v2, 0x0

    goto :goto_2b

    :cond_2a
    :goto_2a
    const/4 v2, 0x1

    :goto_2b
    if-nez v2, :cond_47

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_47

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    aput-object v2, v3, v1

    const-string v1, "PPSRewardView"

    const-string v2, "online video, isCached: %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_47
    return v2
.end method

.method private K()V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f130281

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1, v2, v2}, Landroid/widget/Toast;->setGravity(III)V

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private L()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$12;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$12;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zh;->c()V

    return-void
.end method

.method private M()V
    .registers 11

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getCloseDialog()Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_5e

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/yv;->b()I

    move-result v1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/yv;->b()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const v2, 0x7f110006

    invoke-virtual {v0, v2, v1, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1302a9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1302a8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    new-instance v9, Lcom/huawei/openalliance/ad/ppskit/za;

    invoke-direct {v9, p0}, Lcom/huawei/openalliance/ad/ppskit/za;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    const/4 v5, 0x0

    invoke-static/range {v4 .. v9}, Lcom/huawei/openalliance/ad/ppskit/utils/ai;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setCloseDialog(Landroid/app/Dialog;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getCloseDialog()Landroid/app/Dialog;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/zb;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/zb;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :cond_5e
    return-void
.end method

.method private N()V
    .registers 7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;I)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    int-to-double v2, v0

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double v2, v2, v4

    double-to-int v0, v2

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    return-void
.end method

.method private O()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getVideoCountDownTime()I

    move-result v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardCountDownTime()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(II)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1f
    return-void
.end method

.method private P()V
    .registers 2

    const-string v0, "1"

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Ljava/lang/String;)V

    return-void
.end method

.method private Q()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad()Z

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_20

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setBottomViewVisibility(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->a()V

    :cond_1a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->R()V

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O:Z

    return v1

    :cond_20
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Z)V

    return v1

    :cond_2a
    const/4 v0, 0x0

    return v0
.end method

.method private R()V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ac:Z

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_3c

    :cond_13
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->F:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p:Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_2b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->F:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-virtual {v1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->q:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_32

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    :cond_32
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->F:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/zd;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/zd;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3c
    :goto_3c
    return-void
.end method

.method private S()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    const/4 v1, 0x4

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    if-eq v0, v1, :cond_30

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_36

    :cond_30
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;->setExtraViewVisibility(I)V

    :cond_36
    return-void
.end method

.method private T()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_31

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_38

    :cond_31
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;->setExtraViewVisibility(I)V

    :cond_38
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->E()V

    return-void
.end method

.method private U()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method private V()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    if-nez v0, :cond_d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q()Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    const/16 v1, 0x8

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O()V

    goto :goto_24

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_24
    :goto_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_31

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_31
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    if-eqz v0, :cond_3e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->i()V

    :cond_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    if-eqz v0, :cond_4d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->B()Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;->c()V

    :cond_4d
    return-void
.end method

.method private W()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->l:Landroid/widget/ImageView;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "PPSRewardView"

    const-string v1, "showCloseBtn"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->l:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_17
    return-void
.end method

.method private X()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->l:Landroid/widget/ImageView;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_9
    return-void
.end method

.method private Y()V
    .registers 3

    const v0, 0x7f0a0f62

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/zg;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/zg;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    :cond_21
    return-void
.end method

.method private Z()V
    .registers 5

    const-string v0, "init pop-up"

    const-string v1, "PPSRewardView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->d()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bz(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->G()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/tf;->q(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2d

    const-string v0, "switch is off, skip init popup."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->e(I)Z

    move-result v2

    if-nez v2, :cond_6f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->y()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    if-nez v2, :cond_46

    goto :goto_6f

    :cond_46
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getOrientation()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setPopUpView(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->setAdPopupData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/zf;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/zf;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Z)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->setPopUpClickListener(Lcom/huawei/openalliance/ad/ppskit/yu;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Y()V

    return-void

    :cond_6f
    :goto_6f
    const-string v0, "appInfo is null or web, skip init popup"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ao:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    return-object p1
.end method

.method private a(II)Ljava/lang/String;
    .registers 11

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->C()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, " | "

    const v5, 0x7f110007

    if-eqz v1, :cond_51

    const p2, 0x7f1302a7

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    if-eqz v1, :cond_3b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->I()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->I()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3b
    if-lez p1, :cond_50

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v2

    invoke-virtual {v0, v5, p1, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v4, p2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_50
    return-object p2

    :cond_51
    const v1, 0x7f110005

    if-lez p1, :cond_75

    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v6, v7, v2

    invoke-virtual {v0, v5, p1, v7}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v5, v3, v2

    invoke-virtual {v0, v1, p2, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v4, p2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_75
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    invoke-virtual {v0, v1, p2, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ap:Ljava/lang/String;

    return-object p1
.end method

.method private a(I)V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/yv;->d()I

    move-result v0

    if-nez v0, :cond_d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W()V

    :cond_d
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ai:I

    if-le p1, v0, :cond_1c

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ai:I

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/yv;->g()V

    :cond_1c
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 3

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-direct {v0, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/sg;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/yf;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/nu;

    invoke-direct {p1, p0, p0}, Lcom/huawei/openalliance/ad/ppskit/nu;-><init>(Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/nu$a;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-void

    :catchall_15
    const-string p1, "PPSRewardView"

    const-string v0, "init error"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;III)V
    .registers 5

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setRewardView(Landroid/view/ViewGroup;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 8

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.huawei.hms.pps.action.OPEN_IN_ADREWARD"

    invoke-virtual {v0, v1, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const v0, 0x7f0a0f62

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p:Landroid/widget/RelativeLayout;

    const v0, 0x7f0a0f61

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->q:Landroid/widget/LinearLayout;

    const v0, 0x7f0a0f63

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    const v0, 0x7f0a0f69

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setMuteIcon(Landroid/widget/ImageView;)V

    const v0, 0x7f0a0f60

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->l:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-eqz v0, :cond_58

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->C()Z

    move-result v0

    if-nez v0, :cond_5b

    :cond_58
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->X()V

    :cond_5b
    const v0, 0x7f0a0f6b

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setRewardVideoView(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    const v0, 0x7f0a0f64

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->w:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    const v0, 0x7f0a0f67

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    const v0, 0x7f0a0606

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->D:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U:Z

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bl()Z

    move-result v1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bk()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(ZZLjava/lang/String;)Z

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->D:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-virtual {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->a(Landroid/content/Context;Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->D:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-virtual {v1, p0, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->a(Lcom/huawei/openalliance/ad/ppskit/nz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->D:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->getAdSource()Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->z:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->D:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->getAdLabel()Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->A:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    const v0, 0x7f0a0f6d

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->B:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U:Z

    const/16 v2, 0x8

    if-eqz v1, :cond_cc

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_cc
    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;->setUseRatioInMatchParentMode(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v1

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(IZ)I

    move-result v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object v1

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aD:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->l:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aD:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0a0f6c

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    const v1, 0x7f0a0f6a

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->C:Landroid/widget/ProgressBar;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->N()V

    const v1, 0x7f0a127a

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v1

    const v4, 0x7f0600cc

    if-eqz v1, :cond_141

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->setWebViewBackgroundColor(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->a()V

    goto :goto_146

    :cond_141
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_146
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    invoke-interface {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p2

    if-eqz p2, :cond_160

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->setWebViewBackgroundColor(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->a()V

    :cond_160
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_179

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p2, v3, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    const/high16 v0, 0x41e00000    # 28.0f

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setHeight(I)V

    goto :goto_1a2

    :cond_179
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p2, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setHeight(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2, v2, v0, p1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    const p2, 0x7f0801fd

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_1a2
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/zp;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/zp;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->D()V

    return-void
.end method

.method private static a(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_11
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/String;ZIZ)V
    .registers 19

    const-string v0, "PPSRewardView"

    const-string v1, "registerWrapper"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;

    move-object v3, p0

    move-object v4, p1

    move-object v8, p2

    move-object v5, p3

    move-object v9, p4

    move/from16 v10, p5

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v2 .. v10}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;IZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Z)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setVideoScaleMode(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0600cc

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setVideoBackgroundColor(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_56

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result p1

    const/4 v2, 0x3

    if-eq p1, v2, :cond_47

    const/4 v2, 0x4

    if-eq p1, v2, :cond_47

    const/4 v2, 0x5

    if-eq p1, v2, :cond_47

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    return-void

    :cond_47
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setUnUseDefault(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    return-void

    :cond_56
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 5

    if-eqz p1, :cond_45

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIconUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_45

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_45

    :cond_2c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    new-instance v1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIconUrl()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/yy;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/yy;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->a(Landroid/widget/ImageView;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    :cond_45
    :goto_45
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_66

    :cond_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->J()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "PPSRewardView"

    if-nez v0, :cond_43

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_17

    goto :goto_43

    :cond_17
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_25

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K()V

    return-void

    :cond_25
    const-string v0, "video not cached, stop"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setCanPlay(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    if-eqz v0, :cond_3a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->b()V

    :cond_3a
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void

    :cond_43
    :goto_43
    const-string p1, "video is cached or is wifi network"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    if-eqz p1, :cond_66

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g()V

    if-eqz v0, :cond_5a

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setNeedRemindData(Z)V

    :cond_5a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x()Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(ZZ)V

    :cond_66
    :goto_66
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Ljava/lang/String;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method private a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 8

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_53

    :cond_7
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->f()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;Ljava/lang/Integer;)Z

    move-result v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->N()Z

    move-result v1

    if-eqz v1, :cond_2a

    if-eqz v0, :cond_53

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->g()Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_53

    :cond_2a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v1

    if-eqz v1, :cond_3f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, v2, v3, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(JILjava/lang/Integer;)V

    :cond_3f
    const/4 p1, 0x1

    if-eqz v0, :cond_49

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->b(Z)V

    :cond_49
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->N()Z

    move-result p2

    if-eqz p2, :cond_54

    :cond_53
    :goto_53
    return-void

    :cond_54
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->f(Z)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zh;->b()V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initContentView, interactionType:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSRewardView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x5

    const/4 v3, 0x4

    if-eqz v0, :cond_40

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    if-eq v0, v3, :cond_35

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    if-ne v0, v2, :cond_40

    :cond_35
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setAppDetailView(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;->setExtraViewVisibility(I)V

    goto :goto_61

    :cond_40
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->I()Z

    move-result v0

    if-eqz v0, :cond_4c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    :goto_48
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setAppDetailView(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    goto :goto_4f

    :cond_4c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->w:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    goto :goto_48

    :goto_4f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0600b7

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_61
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->U()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setMute(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bC(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-nez v0, :cond_92

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_94

    :cond_92
    iput-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad:Z

    :cond_94
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_ad

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v5, 0x2

    const v6, 0x7f0a0f65

    invoke-virtual {v0, v5, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    :cond_ad
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->m()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    const/4 v5, 0x1

    if-eqz v0, :cond_13b

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setAdLandingPageData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v9

    iget-object v10, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    iget-object v11, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aC:Lcom/huawei/openalliance/ad/ppskit/constant/dw;

    invoke-direct/range {v6 .. v11}, Lcom/huawei/openalliance/ad/ppskit/utils/bg;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;Lcom/huawei/openalliance/ad/ppskit/constant/dw;)V

    iput-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ak:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    invoke-virtual {v6, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bg;->a(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ak:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    const-string v6, "HwPPS"

    invoke-virtual {v0, v1, v6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/bd;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v1, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/bd;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const-string v6, "HwLandingPage"

    invoke-virtual {v0, v1, v6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-direct {v0, v1, p1, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->an:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    const-string v6, "HwPPSAppoint"

    invoke-virtual {v1, v0, v6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_121

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad:Z

    if-eqz v0, :cond_121

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h()V

    iput-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q:Z

    :cond_121
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    if-eqz v0, :cond_13b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setCallerPackageName(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSdkVersion(Ljava/lang/String;)V

    :cond_13b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->c(I)Z

    move-result v0

    if-nez v0, :cond_1b4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->m(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->L()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v6

    if-nez v6, :cond_185

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getUrl()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_185

    :goto_177
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->d(Ljava/lang/String;)V

    goto :goto_194

    :cond_185
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->K()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v6

    if-nez v6, :cond_194

    goto :goto_177

    :cond_194
    :goto_194
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAppRelated(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    iput-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aa:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v0

    if-nez v0, :cond_1cf

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->c()V

    goto :goto_1cf

    :cond_1b4
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Z)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->y()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aB:Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    invoke-virtual {v0, v1, v6}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V

    :cond_1cf
    :goto_1cf
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/zj;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/zj;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAppDetailClickListener(Lcom/huawei/openalliance/ad/ppskit/ya;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setNeedPerBeforDownload(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    if-eq v0, v5, :cond_1fb

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1fb

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    if-eq v0, v3, :cond_1fb

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    if-ne v0, v2, :cond_202

    :cond_1fb
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setLoadAppIconSelf(Z)V

    :cond_202
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAdLandingData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setInterType(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->z:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->j()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->D:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/ViewGroup;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    if-eqz v0, :cond_24c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setCallerPackageName(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSdkVersion(Ljava/lang/String;)V

    :cond_24c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->k()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->A:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->l()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a()Z

    move-result p1

    if-eqz p1, :cond_286

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p1, :cond_286

    const-string p2, "3"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_286

    iput-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ax:Z

    :cond_286
    return-void
.end method

.method private a(Ljava/lang/String;Z)V
    .registers 11

    const-string v0, "initVideoView"

    const-string v1, "PPSRewardView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    const-string v2, "insre"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ao:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_4e

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ao:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v3, v7, v5

    aput-object v2, v7, v4

    const/4 v2, 0x2

    aput-object v6, v7, v2

    const-string v2, "videourl: %s fileCachedUri: %s path: %s"

    invoke-static {v1, v2, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4e
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5f

    const-string v2, "change path to local"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ao:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->a(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_5f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_6e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, p1, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    :cond_6e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz p1, :cond_85

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->t()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->u()I

    move-result v2

    invoke-virtual {p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/nu;->b(JI)V

    :cond_85
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    if-eqz p1, :cond_98

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/c;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_98
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->Q()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setAudioFocusType(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nn;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->az:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/c;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aA:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->M()J

    move-result-wide v0

    long-to-int p1, v0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ae:I

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/yv;->a(Lcom/huawei/openalliance/ad/ppskit/ym;)V

    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(I)V

    if-eqz p2, :cond_f5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ao:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    :cond_f5
    return-void
.end method

.method private a(Landroid/app/Dialog;)Z
    .registers 2

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Landroid/app/Dialog;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/app/Dialog;)Z

    move-result p0

    return p0
.end method

.method private aa()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getWebPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    if-nez v0, :cond_2f

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setWebPopUpView(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getWebPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/zq;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/zq;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->setPopUpClickListener(Lcom/huawei/openalliance/ad/ppskit/yu;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getWebPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->getDialog()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/zr;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/zr;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :cond_2f
    return-void
.end method

.method private ab()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->z(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "PPSRewardView"

    if-eq v0, v1, :cond_2c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->z(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const-string v0, "no need popup strategy %s."

    invoke-static {v4, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_a3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3d

    goto :goto_a3

    :cond_3d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v0

    const-string v1, "2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5f

    const-string v0, "landing type no need pop."

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-nez v0, :cond_6f

    const-string v0, "not download related no need pop."

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_6f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->F()J

    move-result-wide v0

    const-wide/16 v5, 0x0

    cmp-long v7, v0, v5

    if-gez v7, :cond_8d

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const-string v0, "delay time error:%s"

    invoke-static {v4, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_8d
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v5, v3, v2

    const-string v2, "show app download dialog start delayTime %s"

    invoke-static {v4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/zc;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/zc;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;J)V

    return-void

    :cond_a3
    :goto_a3
    const-string v0, "app or pageType para error."

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private ac()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method private ad()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->A:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->b()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->A:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a()V

    const/4 v0, 0x1

    return v0

    :cond_13
    return v1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private b(I)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    if-eqz v0, :cond_f

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    if-ltz v0, :cond_f

    sub-int/2addr p1, v0

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aj:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    :cond_f
    const/4 p1, -0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    return-void
.end method

.method private b(Landroid/content/Context;)V
    .registers 8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    const/4 v1, 0x1

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x3

    const/16 v2, 0x8

    if-ne v0, v1, :cond_42

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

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

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_42
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_84

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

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

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    iget v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v2, p1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v3, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_84
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    const/4 v5, 0x2

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->a(Landroid/content/Context;I)F

    move-result p1

    float-to-int p1, p1

    add-int/2addr v4, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    iget v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v2, p1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v3, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->af:I

    invoke-interface {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setmInsreTemplate(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string p2, "PPSRewardView"

    const-string v3, "insreTemplate %s"

    invoke-static {p2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result p2

    const v1, 0x7f0d00e4

    const v3, 0x7f0600f3

    const v4, 0x7f0a0f68

    if-eq p2, v0, :cond_9b

    const/4 v0, 0x3

    const v5, 0x7f0a0f5e

    const v6, 0x7f0a0f5f

    if-eq p2, v0, :cond_7c

    const/4 v0, 0x4

    if-eq p2, v0, :cond_64

    const/4 v0, 0x5

    if-eq p2, v0, :cond_45

    const p2, 0x7f0600cc

    invoke-direct {p0, p1, v1, v4, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;III)V

    return-void

    :cond_45
    const p2, 0x7f0d00e7

    invoke-direct {p0, p1, p2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;III)V

    invoke-virtual {p0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setRewardappDetailtemplate(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setLoadAppIconSelf(Z)V

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    return-void

    :cond_64
    const p2, 0x7f0d00e6

    invoke-direct {p0, p1, p2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;III)V

    invoke-virtual {p0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setRewardappDetailtemplate(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;)V

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    return-void

    :cond_7c
    const p2, 0x7f0d00e5

    invoke-direct {p0, p1, p2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;III)V

    invoke-virtual {p0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setRewardappDetailtemplate(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setLoadAppIconSelf(Z)V

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o:Landroid/widget/TextView;

    return-void

    :cond_9b
    invoke-direct {p0, p1, v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Landroid/content/Context;III)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b(Ljava/lang/Integer;)V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_1e

    if-nez p1, :cond_d

    const/4 p1, 0x7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ap:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v2

    invoke-interface {v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    :cond_1e
    return-void
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->G()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->j(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    const-string v1, "PPSRewardView"

    if-nez v0, :cond_18

    const-string p1, "switch is off, skip init endCard."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_18
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_2b

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    const-string p1, "display type, skip init endCard."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->e(I)Z

    move-result v0

    if-nez v0, :cond_4b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->y()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-nez v0, :cond_4b

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    const-string p1, "appInfo is null, skip init endCard."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bB(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ac:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "init endCard, showMasking: %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getOrientation()I

    move-result v3

    invoke-direct {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setEndCardView(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->e(I)Z

    move-result v0

    if-eqz v0, :cond_88

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->y:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->setAppRelated(Z)V

    :cond_88
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->setInterType(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->setAdLandingPageData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->getDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    if-eqz v0, :cond_c0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->getDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setCallerPackageName(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->getDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSdkVersion(Ljava/lang/String;)V

    :cond_c0
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object p2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zk;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/zk;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->setEndCardClickListener(Lcom/huawei/openalliance/ad/ppskit/yb;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->W()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->setMobileDataNeedRemind(Z)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0xd

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->b()V

    return-void
.end method

.method private b(Ljava/lang/String;II)Z
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_13

    const/4 p1, -0x4

    if-ne p3, p1, :cond_12

    goto :goto_13

    :cond_12
    return v1

    :cond_13
    :goto_13
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x()Z

    move-result v0

    invoke-virtual {p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(IZI)Z

    move-result p1

    return p1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ao:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    return-object p0
.end method

.method private c(JI)V
    .registers 7

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-eqz v0, :cond_25

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->J:Z

    if-nez v0, :cond_25

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->t()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-lez v2, :cond_25

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->J:Z

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_25
    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->F()V

    return-void
.end method

.method private d(Ljava/lang/String;)Z
    .registers 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mv;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/mk;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mk;-><init>(Landroid/content/Context;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/in;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    const-string v4, "normal"

    invoke-direct {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/in;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mv;-><init>(Lcom/huawei/openalliance/ad/ppskit/mk;Lcom/huawei/openalliance/ad/ppskit/is;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mv;->b(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Z()V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U:Z

    return p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->B:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    return-object p0
.end method

.method private getRewardCountDownTime()I
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/yv;->c()I

    move-result v0

    return v0
.end method

.method private getVideoCountDownTime()I
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    :cond_6
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ae:I

    div-int/lit16 v0, v0, 0x3e8

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ai:I

    sub-int/2addr v0, v2

    if-gez v0, :cond_10

    return v1

    :cond_10
    return v0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->am:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    return-object p0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    return-object p0
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W()V

    return-void
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    return-object p0
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q:Z

    return p0
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aB:Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    return-object p0
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad()Z

    move-result p0

    return p0
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O()V

    return-void
.end method

.method public static synthetic q(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ai:I

    return p0
.end method

.method public static synthetic r(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ae:I

    return p0
.end method

.method public static synthetic s(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->V()V

    return-void
.end method

.method private setAppDetailViewType(I)V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setDetailViewType(I)V

    :cond_d
    return-void
.end method


# virtual methods
.method public A()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ab:Z

    return v0
.end method

.method public B()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->L:Z

    return v0
.end method

.method public C()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->I:Z

    return v0
.end method

.method public a()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ac()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    if-eqz v0, :cond_14

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_14
    return-void
.end method

.method public a(JI)V
    .registers 4

    iget-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aj:J

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c(JI)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/String;ZIZ)V
    .registers 16

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    const-string v1, "PPSRewardView"

    if-eqz v0, :cond_e

    const-string p1, "has been registered"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    const-string v0, "register om"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v2

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    move v7, p5

    move v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/String;ZIZ)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p0, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/zh;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Landroid/content/Context;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p1, "PPSRewardView"

    const-string v0, "on download dialog clicked, landing page url is empty."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_16
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Z)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setShowLpBeforeEnd(Z)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K:Z

    if-nez v1, :cond_40

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->t()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->u()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_40
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_4f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    const/16 v1, 0x15

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    :cond_4f
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$5;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;)V
    .registers 3

    if-nez p1, :cond_3

    goto :goto_1f

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->am:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;)V

    :cond_12
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;)V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;)V

    :cond_d
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/xz;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onClick, isAppRelated:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->a()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isHandled:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->b()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", destination:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSRewardView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/an;->b()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->c(Z)V

    const-string v0, "web"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->E()I

    move-result v0

    if-eqz v0, :cond_56

    const-string v0, "2"

    :goto_52
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Ljava/lang/String;)V

    goto :goto_71

    :cond_56
    const-string v0, "app"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6e

    const-string v0, "harmonyService"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    :cond_6e
    const-string v0, "4"

    goto :goto_52

    :cond_71
    :goto_71
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    if-eqz v0, :cond_78

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;->b()V

    :cond_78
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-eqz v0, :cond_8d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->t()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/Integer;J)V

    :cond_8d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zh;->a()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->b()Z

    move-result v0

    if-nez v0, :cond_9d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->d()Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Ljava/lang/Integer;)V

    :cond_9d
    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_20

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/nu;->d()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/nu;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_20
    return-void
.end method

.method public a(Ljava/lang/Integer;J)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_15

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/nu;->c()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p0, p2, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_15
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_1f

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_1f
    :goto_1f
    const-string p1, "PPSRewardView"

    const-string v0, "invalid parameter"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSegmentMediaStart:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPSRewardView"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->C:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_20

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_20
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    if-nez p1, :cond_2b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->e:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;

    if-eqz p1, :cond_2b

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;->a()V

    :cond_2b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setVideoHasPlay(Z)V

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O()V

    return-void
.end method

.method public a(Ljava/lang/String;II)V
    .registers 11

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->B()Z

    move-result p2

    if-nez p2, :cond_9b

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    const/4 v0, 0x1

    if-nez p2, :cond_14

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    if-gez v1, :cond_14

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    goto :goto_3d

    :cond_14
    if-eqz p2, :cond_3d

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    if-ltz p2, :cond_3d

    sub-int p2, p3, p2

    int-to-long v1, p2

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aj:J

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz p2, :cond_2a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/nu;->c()I

    move-result p2

    invoke-direct {p0, v1, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c(JI)V

    :cond_2a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p2

    if-eqz p2, :cond_3d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    int-to-long v3, p3

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ae:I

    int-to-long v5, p2

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Landroid/content/Context;JJ)V

    :cond_3d
    :goto_3d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p2

    const-string v1, "PPSRewardView"

    if-eqz p2, :cond_5a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p2

    invoke-interface {p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Ljava/lang/String;I)Z

    move-result p2

    if-eqz p2, :cond_5a

    const-string p2, "play localFile timeout."

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, -0x5

    const/4 v0, -0x1

    invoke-virtual {p0, p1, p3, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/String;III)V

    return-void

    :cond_5a
    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ae:I

    if-le p3, p2, :cond_61

    if-lez p2, :cond_61

    move p3, p2

    :cond_61
    div-int/lit16 p2, p3, 0x3e8

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    aput-object v3, v4, v0

    const-string v2, "onSegmentProgress: %d, originTime: %d"

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(I)V

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ae:I

    if-lt p3, p2, :cond_9b

    const-string p2, "time countdown finish, manually stop"

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p2

    if-eqz p2, :cond_9b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p2

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->setVideoFinish(Z)V

    invoke-virtual {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->b()V

    :cond_9b
    return-void
.end method

.method public a(Ljava/lang/String;III)V
    .registers 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSegmentMediaError:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", playTime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",errorCode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",extra:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSRewardView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Ljava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_42

    const-string p2, "switch to online play."

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/sr;->c(Ljava/lang/String;)V

    return-void

    :cond_42
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    const/4 v0, -0x3

    if-eqz p1, :cond_4e

    if-eq p3, v0, :cond_4e

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_4e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->R:Z

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    if-eqz p1, :cond_5e

    invoke-interface {p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;->a(II)V

    :cond_5e
    if-ne p3, v0, :cond_7a

    const-string p1, "stream cache error."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    if-eqz p1, :cond_7a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/sr;->d()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    int-to-long v2, p2

    invoke-interface {p1, v2, v3, p3}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(JI)V

    :cond_7a
    const/4 p1, -0x2

    if-ne p3, p1, :cond_a4

    const-string p1, "data exceed max limit"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    if-eqz p1, :cond_97

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/sr;->d()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    int-to-long v0, p2

    invoke-interface {p1, v0, v1, p3}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(JI)V

    :cond_97
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    if-eqz p1, :cond_a4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->b()V

    :cond_a4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_b1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K()V

    :cond_b1
    return-void
.end method

.method public a(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 8

    const-string v0, "appRe "

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "PPSRewardView"

    if-nez v1, :cond_4b

    if-nez p2, :cond_d

    goto :goto_4b

    :cond_d
    const/4 v1, 0x1

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const-string p1, "onMessageNotify msgName:%s"

    invoke-static {v2, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_18
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "appRe action: %s"

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {v2, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p2, "com.huawei.hms.pps.action.OPEN_IN_ADREWARD"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4a

    const-string p1, "4"

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Ljava/lang/String;)V
    :try_end_32
    .catch Ljava/lang/IllegalStateException; {:try_start_18 .. :try_end_32} :catch_35
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p1

    goto :goto_37

    :catch_35
    move-exception p1

    goto :goto_3b

    :goto_37
    invoke-static {p1, v0, v2}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4a

    :goto_3b
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4a
    :goto_4a
    return-void

    :cond_4b
    :goto_4b
    const-string p1, "msgName or msgData is empty!"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Z)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->af:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setAppDetailViewType(I)V

    if-eqz p1, :cond_23

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->y()Z

    move-result p1

    if-eqz p1, :cond_1f

    const/4 p1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/Integer;)V

    :cond_1f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->k()V

    return-void

    :cond_23
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->C()Z

    move-result p1

    const/16 v1, 0x8

    if-eqz p1, :cond_a2

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setShowLpBeforeEnd(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    if-eqz p1, :cond_3b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_3b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    if-eqz p1, :cond_47

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setVisibility(I)V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    :cond_47
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->R:Z

    if-nez p1, :cond_5e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    if-eqz p1, :cond_5b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->C()Z

    move-result p1

    if-nez p1, :cond_5e

    :cond_5b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->X()V

    :cond_5e
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    if-nez p1, :cond_6d

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->R:Z

    if-nez p1, :cond_6d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->C:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_6d

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_6d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_7a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_7a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->q()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-eqz p1, :cond_8f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->e()V

    :cond_8f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-eqz p1, :cond_9e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->e()V

    :cond_9e
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setBottomViewVisibility(I)V

    return-void

    :cond_a2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_b6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->J()Z

    move-result p1

    if-nez p1, :cond_b6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->k()V

    return-void

    :cond_b6
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->C()Z

    move-result p1

    if-eqz p1, :cond_d9

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    if-nez p1, :cond_d5

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    if-nez p1, :cond_ce

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U()Z

    move-result p1

    if-eqz p1, :cond_d5

    :cond_ce
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->V()V

    return-void

    :cond_d5
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->k()V

    return-void

    :cond_d9
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-eqz p1, :cond_117

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    if-nez p1, :cond_e6

    goto :goto_117

    :cond_e6
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    if-eqz p1, :cond_f4

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setVisibility(I)V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->e()V

    :cond_f4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    if-eqz p1, :cond_101

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_101
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->q()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setBottomViewVisibility(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T()V

    return-void

    :cond_117
    :goto_117
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->M()V

    return-void
.end method

.method public b()V
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/sr;->a()V

    :cond_d
    return-void
.end method

.method public b(JI)V
    .registers 11

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K:Z

    if-nez v0, :cond_41

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_41

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->B()Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ao:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result v0

    :goto_19
    move v5, v0

    goto :goto_24

    :cond_1b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->getPlayedTime()I

    move-result v0

    goto :goto_19

    :goto_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->B()Z

    move-result v0

    if-eqz v0, :cond_2f

    const/16 v0, 0x64

    const/16 v6, 0x64

    goto :goto_38

    :cond_2f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->getPlayedProgress()I

    move-result v0

    move v6, v0

    :goto_38
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v1

    move-wide v2, p1

    move v4, p3

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(JIII)V

    :cond_41
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad()Z

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    const-string v1, "PPSRewardView"

    if-eqz v0, :cond_7d

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_7d

    :cond_f
    const-string v0, "notifyReward, condition:"

    const-string v2, ", ad condition:"

    invoke-static {v0, p1, v2}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->O()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->C()Z

    move-result v0

    if-nez v0, :cond_7c

    const-string v0, "1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "-1"

    if-nez v0, :cond_51

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->O()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    :cond_51
    const-string v0, "Rewarded"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    if-eqz v0, :cond_65

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;->e()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->e(Z)V

    :cond_65
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_74

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j:Landroid/widget/TextView;

    if-eqz p1, :cond_74

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_74
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$6;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_7c
    return-void

    :cond_7d
    :goto_7d
    const-string p1, "invalid status"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;I)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSegmentMediaPause:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPSRewardView"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(I)V

    return-void
.end method

.method public b(Z)V
    .registers 8

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setAppDetailViewType(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v1, :cond_52

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ad:Z

    if-nez v4, :cond_19

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h()V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->f()V

    :cond_19
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    if-nez v1, :cond_24

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->C:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_24

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_24
    if-eqz p1, :cond_2b

    const-string p1, "2"

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Ljava/lang/String;)V

    :cond_2b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p1

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->S()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ak:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    if-eqz p1, :cond_42

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bg;->a(Z)V

    :cond_42
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {p1, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setRealOpenTime(J)V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_52
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->H()Ljava/lang/String;

    move-result-object p1

    const-string v1, "1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_77

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->G()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/tf;->g(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_77

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_77
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-eqz p1, :cond_95

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setBottomViewVisibility(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :cond_95
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-eqz p1, :cond_a8

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :cond_a8
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ax:Z

    if-eqz p1, :cond_bc

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ax:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1302b4

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_bc
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ab()V

    return-void
.end method

.method public c()V
    .registers 2

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ah:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->T:Z

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setBottomViewVisibility(I)V

    :cond_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->b()V

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q()Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bx(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_43

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->U()Z

    move-result p1

    if-eqz p1, :cond_43

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    if-eqz p1, :cond_43

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    const/16 v0, 0x14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    :cond_43
    return-void
.end method

.method public c(Ljava/lang/String;I)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSegmentMediaStop:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPSRewardView"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->B()Z

    move-result p1

    if-nez p1, :cond_20

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(I)V

    :cond_20
    return-void
.end method

.method public c(Z)V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAdDialog()Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAdDialog()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    if-eqz p1, :cond_12

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->q()V

    :cond_12
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setAdDialog(Landroid/app/AlertDialog;)V

    :cond_16
    return-void
.end method

.method public d()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->J:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->K:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    invoke-interface {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->Q:Z

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->f()V

    :cond_21
    return-void
.end method

.method public d(Ljava/lang/String;I)V
    .registers 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSegmentMediaCompletion:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPSRewardView"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->B()Z

    move-result p1

    if-nez p1, :cond_3d

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setVideoComplete(Z)V

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(I)V

    const-string p1, "-1"

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->V()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    if-eqz p1, :cond_3d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    int-to-long v2, p2

    move-wide v4, v2

    invoke-interface/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Landroid/content/Context;JJ)V

    :cond_3d
    return-void
.end method

.method public d(Z)V
    .registers 4

    if-eqz p1, :cond_10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->u(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_7f

    :cond_10
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->z()Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_7f

    :cond_17
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    if-nez v0, :cond_22

    goto :goto_7f

    :cond_22
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->h()Z

    move-result v1

    if-eqz v1, :cond_29

    goto :goto_7f

    :cond_29
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v1

    if-eqz v1, :cond_36

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P:Z

    if-eqz v1, :cond_36

    goto :goto_7f

    :cond_36
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->A()Z

    move-result v1

    if-nez v1, :cond_7f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne v0, v1, :cond_7f

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setConfirmDialogShow(Z)V

    if-nez p1, :cond_5d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ak:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    if-eqz p1, :cond_5d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bg;->a()Z

    move-result p1

    if-eqz p1, :cond_55

    goto :goto_7f

    :cond_55
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ak:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bg;->a(Z)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setDialogHasShown(Z)V

    :cond_5d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aa()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getWebPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->setAdPopupData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getWebPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    if-eqz p1, :cond_7f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object p1

    const-string v0, "127"

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(Ljava/lang/String;)V

    :cond_7f
    :goto_7f
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/MotionEvent;)I

    move-result v1

    if-nez v1, :cond_2c

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v2

    if-eqz v2, :cond_2c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_2c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->setButtonClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    goto :goto_2c

    :catchall_2a
    move-exception v1

    goto :goto_52

    :cond_2c
    :goto_2c
    if-ne v0, v1, :cond_66

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v1

    if-eqz v1, :cond_66

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_66

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->setButtonClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    :try_end_51
    .catchall {:try_start_1 .. :try_end_51} :catchall_2a

    goto :goto_66

    :goto_52
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "PPSRewardView"

    const-string v2, "dispatchTouchEvent exception : %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_66
    :goto_66
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public e()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$11;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$11;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public f()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$13;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$13;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public g()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    return-void
.end method

.method public getAdDialog()Landroid/app/AlertDialog;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->r:Landroid/app/AlertDialog;

    return-object v0
.end method

.method public getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    return-object v0
.end method

.method public getAppointJs()Lcom/huawei/openalliance/ad/ppskit/utils/bf;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->an:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    return-object v0
.end method

.method public getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aw:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    return-object v0
.end method

.method public getCloseDialog()Landroid/app/Dialog;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->t:Landroid/app/Dialog;

    return-object v0
.end method

.method public getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->y:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    return-object v0
.end method

.method public getMuteIcon()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->k:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getNonwifiDialog()Landroid/app/Dialog;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->u:Landroid/app/Dialog;

    return-object v0
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public getOrientation()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->af:I

    return v0
.end method

.method public getPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->E:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    return-object v0
.end method

.method public getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->g:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    return-object v0
.end method

.method public getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d:Lcom/huawei/openalliance/ad/ppskit/sr;

    return-object v0
.end method

.method public getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    return-object v0
.end method

.method public getRewardView()Landroid/view/ViewGroup;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->m:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    return-object v0
.end method

.method public getWebPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->G:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    return-object v0
.end method

.method public getWebViewSettings()Landroid/webkit/WebSettings;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public getmInsreTemplate()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ag:I

    return v0
.end method

.method public h()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$14;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$14;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public i()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$15;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$15;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public j()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public k()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->L()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->al:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;->d()V

    :cond_a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Z)V

    :cond_18
    return-void
.end method

.method public l()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.huawei.hms.pps.action.OPEN_IN_ADREWARD"

    invoke-virtual {v0, v1, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->b(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V

    return-void
.end method

.method public m()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(IZ)I

    move-result v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getMuteIcon()Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    return-void
.end method

.method public n()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSRewardView"

    const-string v4, "handleMaskingClick, isDownloadAd: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    const/16 v2, 0x16

    if-eqz v0, :cond_4a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->H()Z

    move-result v0

    if-eqz v0, :cond_35

    goto :goto_4a

    :cond_35
    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_5d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    goto :goto_5d

    :cond_4a
    :goto_4a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_5d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ap:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v4

    invoke-interface {v0, v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/sr;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    :cond_5d
    :goto_5d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->F:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    if-eqz v0, :cond_69

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->F:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_69
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    if-eqz v0, :cond_76

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->b()V

    :cond_76
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-nez v0, :cond_81

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setBottomViewVisibility(I)V

    :cond_81
    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->O:Z

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->W:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    return-void
.end method

.method public o()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne v0, v2, :cond_23

    const/4 v0, 0x1

    return v0

    :cond_23
    return v1
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const-string v0, "PPSRewardView"

    const-string v1, "onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nw;->e()V

    :cond_11
    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSRewardView"

    const-string v1, "onDetachedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nw;->f()V

    :cond_11
    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nw;->g()V

    :cond_a
    return-void
.end method

.method public p()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public q()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public r()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAdDialog()Landroid/app/AlertDialog;

    move-result-object v0

    if-nez v0, :cond_43

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    if-eqz v0, :cond_43

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->C()Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "PPSRewardView"

    const-string v1, "show ad dialog"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->getDialog()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setAdDialog(Landroid/app/AlertDialog;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a()V

    const-string v0, "127"

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAdDialog()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/yx;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/yx;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :cond_43
    return-void
.end method

.method public s()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSRewardView"

    const-string v1, "one second passed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$7;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAdDialog(Landroid/app/AlertDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->r:Landroid/app/AlertDialog;

    return-void
.end method

.method public setAppDetailView(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    return-void
.end method

.method public setBottomViewVisibility(I)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aa:Z

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->y()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_1b

    :cond_e
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->A:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    if-eqz v0, :cond_22

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->z:Landroid/widget/TextView;

    if-eqz v0, :cond_39

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->j()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_39

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->z:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_39
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->D:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public setCanPlay(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->M:Z

    return-void
.end method

.method public setClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->aw:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    return-void
.end method

.method public setCloseDialog(Landroid/app/Dialog;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->t:Landroid/app/Dialog;

    return-void
.end method

.method public setConfirmDialogShow(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ab:Z

    return-void
.end method

.method public setDialogHasShown(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ay:Z

    return-void
.end method

.method public setEndCardView(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->y:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    return-void
.end method

.method public setMute(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->S:Z

    return-void
.end method

.method public setMuteIcon(Landroid/widget/ImageView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->k:Landroid/widget/ImageView;

    return-void
.end method

.method public setNeedRemindData(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->V:Z

    return-void
.end method

.method public setNonwifiDialog(Landroid/app/Dialog;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->u:Landroid/app/Dialog;

    return-void
.end method

.method public setOrientation(I)V
    .registers 3

    if-eqz p1, :cond_7

    const/4 v0, 0x1

    if-ne v0, p1, :cond_6

    goto :goto_7

    :cond_6
    return-void

    :cond_7
    :goto_7
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->af:I

    return-void
.end method

.method public setPopUpView(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->E:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    return-void
.end method

.method public setRewardAd(Lcom/huawei/openalliance/ad/ppskit/inter/data/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->g:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    return-void
.end method

.method public setRewardVideoView(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    return-void
.end method

.method public setRewardView(Landroid/view/ViewGroup;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->m:Landroid/view/ViewGroup;

    return-void
.end method

.method public setRewardappDetailtemplate(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    return-void
.end method

.method public setShowLpBeforeEnd(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->I:Z

    return-void
.end method

.method public setVideoComplete(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->L:Z

    return-void
.end method

.method public setVideoHasPlay(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->N:Z

    return-void
.end method

.method public setWebPopUpView(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->G:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    return-void
.end method

.method public setmInsreTemplate(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ag:I

    return-void
.end method

.method public t()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSRewardView"

    const-string v1, "onRewardTimeGained"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->P()V

    return-void
.end method

.method public u()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSRewardView"

    const-string v1, "show close btn"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public v()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->M:Z

    return v0
.end method

.method public w()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->V:Z

    return v0
.end method

.method public x()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->S:Z

    return v0
.end method

.method public y()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->N:Z

    return v0
.end method

.method public z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->ay:Z

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v0

    const-string v1, "4"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    const/16 v1, 0x8

    :goto_22
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    const/4 v1, 0x0

    goto :goto_22
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$10)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    move-result-object v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoFileSize()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;->a(J)Z

    move-result v0

    if-nez v0, :cond_2f

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->W()Z

    move-result v0

    if-nez v0, :cond_3f

    :cond_2f
    const-string v0, "PPSRewardView"

    const-string v1, "app has handled, do not pop up dialog"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_3f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->e()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass10.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$10$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->g()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setCanPlay(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setNeedRemindData(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$10;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(ZZ)V

    :cond_38
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass11 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$11)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getNonwifiDialog()Landroid/app/Dialog;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Landroid/app/Dialog;)Z

    move-result v0

    const-string v1, "PPSRewardView"

    if-eqz v0, :cond_14

    const-string v0, "NonWifiDialog already shown."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    const-string v0, "pop up dialog"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/ze;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {v7, v1}, Lcom/huawei/openalliance/ad/ppskit/ze;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    const-string v3, ""

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ai;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;)Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setNonwifiDialog(Landroid/app/Dialog;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getNonwifiDialog()Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass12 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$12)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$12;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSRewardView"

    const-string v1, "onClose"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/sr;->b()V

    :cond_18
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass13 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$13)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$13;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$13;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSRewardView"

    const-string v1, "manual play()"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$13;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$13;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->D()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass14 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$14)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$14;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$14;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSRewardView"

    const-string v1, "muteSound"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$14;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setMute(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$14;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$14;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->d()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$14;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$14;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(Z)V

    :cond_2f
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass15 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$15)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$15;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$15;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSRewardView"

    const-string v1, "unmuteSound"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$15;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setMute(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$15;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$15;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->e()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$15;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$15;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardPresenter()Lcom/huawei/openalliance/ad/ppskit/sr;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sr;->b(Z)V

    :cond_2f
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass16 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$16)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "resumeView"

    const-string v1, "PPSRewardView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getCloseDialog()Landroid/app/Dialog;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Landroid/app/Dialog;)Z

    move-result v0

    if-nez v0, :cond_91

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getNonwifiDialog()Landroid/app/Dialog;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Landroid/app/Dialog;)Z

    move-result v0

    if-nez v0, :cond_91

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAdDialog()Landroid/app/AlertDialog;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Landroid/app/Dialog;)Z

    move-result v0

    if-eqz v0, :cond_2c

    goto :goto_91

    :cond_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    move-result-object v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_46

    const-string v0, "do not resume when landing page is showing"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_46
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    if-eqz v0, :cond_90

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->B()Z

    move-result v0

    if-nez v0, :cond_90

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->q()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-eqz v0, :cond_78

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->C()Z

    move-result v0

    if-eqz v0, :cond_78

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    :cond_78
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->v()Z

    move-result v0

    if-eqz v0, :cond_90

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$16;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x()Z

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(ZZ)V

    :cond_90
    return-void

    :cond_91
    :goto_91
    const-string v0, "do not resume when dialog is showing"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSRewardView"

    const-string v1, "pauseView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->l(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->l(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->p()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->l(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a()V

    :cond_21
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSRewardView"

    const-string v1, "stopView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    move-result-object v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->m(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x()I

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->d(I)Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->g()V

    :cond_38
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "PPSRewardView"

    const-string v1, "destroyView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->y()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_32

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->y()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->n(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V

    :cond_32
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    if-eqz v0, :cond_4c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->l()V

    :cond_4c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    move-result-object v0

    if-eqz v0, :cond_5d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k()V

    :cond_5d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getCloseDialog()Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getCloseDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_7b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getCloseDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_7b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setCloseDialog(Landroid/app/Dialog;)V

    :cond_80
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAdDialog()Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_aa

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAdDialog()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_a5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    if-eqz v0, :cond_a5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getPopUpView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b()V

    :cond_a5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setAdDialog(Landroid/app/AlertDialog;)V

    :cond_aa
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zh;->c()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$5)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$5;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$5;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onEvent:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$5;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSRewardView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;->CLOSE:Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$5;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;

    if-ne v0, v1, :cond_2e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$5;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_2e

    :cond_28
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$5;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Z)V

    :cond_2e
    :goto_2e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$6)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$7)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->q(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->r(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)I

    move-result v1

    div-int/lit16 v1, v1, 0x3e8

    if-lt v0, v1, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->s(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    :cond_1a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$8)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardView.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.views.PPSRewardView$9)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;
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

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:Z

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic f:Ljava/lang/String;

.field final synthetic g:Z

.field final synthetic h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;IZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Z)V
    .registers 9

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->b:Ljava/lang/String;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->c:I

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->d:Z

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->f:Ljava/lang/String;

    iput-boolean p8, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->g:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, "PPSRewardView"

    const-string v1, "register:"

    :try_start_4
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->b:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setRewardAd(Lcom/huawei/openalliance/ad/ppskit/inter/data/c;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->c:I

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->a(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->d:Z

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->g(Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aF()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->h(Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->D()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v2

    if-nez v2, :cond_64

    const-string v1, "there is no video"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_64
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->f:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->f:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->b:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->g:Z

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->f:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Z

    move-result v1

    if-nez v1, :cond_fc

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    if-eqz v1, :cond_ec

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->S()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->T()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_ec

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e3

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->g(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;->a()V

    goto :goto_ec

    :cond_e3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->g(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;->setAdChoiceIcon(Ljava/lang/String;)V

    :cond_ec
    :goto_ec
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->g(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/yz;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-direct {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/yz;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_fc
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    move-result-object v1

    if-eqz v1, :cond_10d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;->a()V

    :cond_10d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView$9;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->d(Z)V
    :try_end_117
    .catchall {:try_start_4 .. :try_end_117} :catchall_118

    return-void

    :catchall_118
    const-string v1, "refresh ui error"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
