###### Class com.huawei.openalliance.ad.views.PPSLinkedView (com.huawei.openalliance.ad.views.PPSLinkedView)
.class public Lcom/huawei/openalliance/ad/views/PPSLinkedView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/hms/ads/fv$a;
.implements Lcom/huawei/hms/ads/jx;


# static fields
.field private static bp:Landroid/view/View$OnTouchListener;


# instance fields
.field private A:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private E:Lcom/huawei/openalliance/ad/views/PPSSplashView;

.field private G:Landroid/view/WindowManager;

.field private H:Lcom/huawei/openalliance/ad/media/b;

.field private J:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

.field private K:Landroid/widget/ImageView;

.field private M:Z

.field private N:Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;

.field private O:Landroid/view/View;

.field private P:I

.field private Q:Landroid/view/ViewStub;

.field private R:Landroid/view/View;

.field private T:Landroid/view/View;

.field private U:I

.field private W:Z

.field private aA:Z

.field private aB:Z

.field private aC:Z

.field private aD:Z

.field private aE:Landroid/animation/ValueAnimator;

.field private aF:Z

.field private aG:Z

.field private aH:I

.field private aI:Z

.field private aJ:Ljava/lang/Integer;

.field private aK:Z

.field private aL:Z

.field private aM:Z

.field private aN:Z

.field private aO:I

.field private final aP:Ljava/lang/String;

.field private aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

.field private aR:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

.field private aS:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

.field private aT:Lcom/huawei/hms/ads/jn;

.field private aU:Lcom/huawei/hms/ads/jm;

.field private aV:D

.field private aW:D

.field private aX:D

.field private aY:F

.field private aZ:F

.field private aa:J

.field private ab:J

.field private ac:J

.field private ad:J

.field private ae:Z

.field private af:Z

.field private final ag:Ljava/lang/String;

.field private ah:I

.field private ai:I

.field private aj:F

.field private ak:F

.field private al:I

.field private am:I

.field private an:I

.field private ao:I

.field private ap:F

.field private aq:F

.field private ar:F

.field private as:[I

.field private at:Z

.field private au:Z

.field private av:Lcom/huawei/openalliance/ad/inter/listeners/m;

.field private aw:Z

.field private ax:Z

.field private ay:Z

.field private az:Z

.field private ba:J

.field private bb:I

.field private bc:I

.field private bd:I

.field private be:I

.field private bf:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private bg:I

.field private bh:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

.field private bi:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

.field private bj:Z

.field private bk:Lcom/huawei/hms/ads/fm;

.field private bl:Lcom/huawei/hms/ads/fk;

.field private bm:Lcom/huawei/hms/ads/fi;

.field private bn:Landroid/view/View$OnClickListener;

.field private bo:Landroid/view/View$OnTouchListener;

.field private bq:Landroid/view/View$OnTouchListener;

.field private br:Landroid/view/View$OnTouchListener;

.field private bs:Lcom/huawei/hms/ads/fh;

.field private bt:Lcom/huawei/hms/ads/fl;

.field private bu:Lcom/huawei/hms/ads/fg;

.field private bv:Landroid/view/View$OnClickListener;

.field private c:Lcom/huawei/hms/ads/ha;

.field private d:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

.field private e:Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

.field private f:Landroid/content/Context;

.field private g:Lcom/huawei/hms/ads/ec;

.field private h:Lcom/huawei/openalliance/ad/views/PPSWLSView;

.field private i:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

.field private j:Z

.field private k:Lcom/huawei/hms/ads/fv;

.field private l:Lcom/huawei/openalliance/ad/inter/data/l;

.field private m:Lcom/huawei/hms/ads/fs;

.field private n:I

.field private o:Lcom/huawei/openalliance/ad/inter/data/u;

.field private p:Lcom/huawei/hms/ads/iu;

.field private q:Lcom/huawei/openalliance/ad/views/PPSLinkedView$g;

.field private r:Lcom/huawei/openalliance/ad/views/PPSLinkedView$e;

.field private s:Lcom/huawei/openalliance/ad/views/PPSLinkedView$f;

.field private t:Lcom/huawei/hms/ads/ff;

.field private u:Lcom/huawei/hms/ads/fl;

.field private v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

.field private w:Lcom/huawei/openalliance/ad/views/d;

.field private x:Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

.field private y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

.field private z:Lcom/huawei/openalliance/ad/views/PPSDestView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$5;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$5;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bp:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/hms/ads/go;

    invoke-direct {v0}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c:Lcom/huawei/hms/ads/ha;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->j:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->n:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->M:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->U:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W:Z

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ae:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->af:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "imp_event_monitor_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ag:Ljava/lang/String;

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ai:I

    const/16 v2, 0xdac

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ao:I

    const/4 v2, 0x2

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->au:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aw:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ax:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ay:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->az:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aA:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aB:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aC:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aD:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aF:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aG:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aI:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aK:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aL:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aM:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aN:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aO:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "skip_btn_delay_id_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aP:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bj:Z

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bk:Lcom/huawei/hms/ads/fm;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bl:Lcom/huawei/hms/ads/fk;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bm:Lcom/huawei/hms/ads/fi;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bn:Landroid/view/View$OnClickListener;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bo:Landroid/view/View$OnTouchListener;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bq:Landroid/view/View$OnTouchListener;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->br:Landroid/view/View$OnTouchListener;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bs:Lcom/huawei/hms/ads/fh;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bt:Lcom/huawei/hms/ads/fl;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bu:Lcom/huawei/hms/ads/fg;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$11;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$11;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bv:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c:Lcom/huawei/hms/ads/ha;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->j:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->n:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->M:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->U:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ae:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->af:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "imp_event_monitor_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ag:Ljava/lang/String;

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ai:I

    const/16 v1, 0xdac

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ao:I

    const/4 v1, 0x2

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->au:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aw:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ax:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ay:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->az:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aA:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aB:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aC:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aD:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aF:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aG:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aI:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aK:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aL:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aM:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aN:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aO:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "skip_btn_delay_id_"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aP:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bj:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bk:Lcom/huawei/hms/ads/fm;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bl:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bm:Lcom/huawei/hms/ads/fi;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bn:Landroid/view/View$OnClickListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bo:Landroid/view/View$OnTouchListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bq:Landroid/view/View$OnTouchListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->br:Landroid/view/View$OnTouchListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bs:Lcom/huawei/hms/ads/fh;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bt:Lcom/huawei/hms/ads/fl;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bu:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$11;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$11;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bv:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c:Lcom/huawei/hms/ads/ha;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->j:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->n:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->M:Z

    const/4 p3, 0x0

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->U:I

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W:Z

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ae:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->af:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "imp_event_monitor_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ag:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ai:I

    const/16 v0, 0xdac

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ao:I

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->au:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aw:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ax:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ay:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->az:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aA:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aB:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aC:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aD:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aF:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aG:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aI:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aK:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aL:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aM:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aN:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aO:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "skip_btn_delay_id_"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aP:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bj:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bk:Lcom/huawei/hms/ads/fm;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bl:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bm:Lcom/huawei/hms/ads/fi;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bn:Landroid/view/View$OnClickListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bo:Landroid/view/View$OnTouchListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bq:Landroid/view/View$OnTouchListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->br:Landroid/view/View$OnTouchListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bs:Lcom/huawei/hms/ads/fh;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bt:Lcom/huawei/hms/ads/fl;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bu:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$11;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$11;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bv:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic A(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ha;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c:Lcom/huawei/hms/ads/ha;

    return-object p0
.end method

.method private A()V
    .registers 9

    const-string v0, "PPSLinkedView"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->R:Landroid/view/View;

    if-nez v1, :cond_16

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Q:Landroid/view/ViewStub;

    invoke-virtual {v1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->R:Landroid/view/View;

    sget v2, Lcom/huawei/hms/ads/splash/R$id;->hiad_full_logo_region:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setId(I)V

    goto :goto_16

    :catch_14
    move-exception v1

    goto :goto_8b

    :cond_16
    :goto_16
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->R:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    const/4 v3, 0x0

    if-lez v2, :cond_58

    const-string v2, "left:%s, top:%s, right:%s"

    iget v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v4, v7, v3

    const/4 v4, 0x1

    aput-object v5, v7, v4

    const/4 v4, 0x2

    aput-object v6, v7, v4

    invoke-static {v0, v2, v7}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    add-int/2addr v4, v5

    iget v5, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v6, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v4, v5, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->R:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_58
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->R:Landroid/view/View;

    sget v2, Lcom/huawei/hms/ads/splash/R$id;->hiad_full_mode_logo:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->P:I

    const/16 v4, 0x8

    if-lez v2, :cond_6f

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_72

    :cond_6f
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_72
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->R:Landroid/view/View;

    sget v2, Lcom/huawei/hms/ads/splash/R$id;->hiad_media_name:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->U:I

    if-lez v2, :cond_87

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_87
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V
    :try_end_8a
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_2 .. :try_end_8a} :catch_9d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_8a} :catch_14

    return-void

    :goto_8b
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "showFullModeLogo "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_99
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a0

    :catch_9d
    const-string v1, "showFullModeLogo res not found"

    goto :goto_99

    :goto_a0
    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ak:F

    return p0
.end method

.method private B(I)V
    .registers 8

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    const/4 v2, 0x0

    if-eqz v1, :cond_2f

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->i_()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/l;->n()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {v4}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;-><init>()V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/l;->L()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->B(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/c;->i_()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_31

    :cond_2f
    move-object v1, v2

    move-object v3, v1

    :goto_31
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(I)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Z(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p1

    const-string v1, "rptSplashFailedEvt"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bj:Z

    return p1
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSkipButton;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->J:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aG:Z

    return p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;D)D
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aV:D

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;F)F
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aY:F

    return p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aH:I

    return p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ad:J

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aJ:Ljava/lang/Integer;

    return-object p1
.end method

.method private Code(Ljava/lang/Integer;I)Ljava/lang/Integer;
    .registers 11

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    aput-object p1, v3, v0

    const-string v4, "PPSLinkedView"

    const-string v5, "initial mode: %s"

    invoke-static {v4, v5, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p2, :cond_15

    const/4 p1, 0x0

    return-object p1

    :cond_15
    if-nez p1, :cond_1e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->w()I

    move-result p1

    goto :goto_22

    :cond_1e
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_22
    if-nez p1, :cond_29

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_29
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->ah()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    const/4 v5, 0x2

    if-eqz v3, :cond_6c

    const/4 v6, 0x4

    if-eq v5, p1, :cond_42

    const/4 v7, 0x3

    if-ne v7, p1, :cond_55

    :cond_42
    const-string v7, "twist"

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lcom/huawei/openalliance/ad/utils/ax;->I(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Long;)Z

    move-result v7

    if-eqz v7, :cond_55

    const/4 p1, 0x4

    :cond_55
    if-eq v2, p1, :cond_59

    if-ne v6, p1, :cond_6c

    :cond_59
    const-string v6, "swipe"

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/ax;->I(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Long;)Z

    move-result v3

    if-eqz v3, :cond_6c

    return-object v1

    :cond_6c
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    if-ne v2, v3, :cond_99

    if-ne v5, p2, :cond_99

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(I)Z

    move-result p2

    if-eqz p2, :cond_94

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->f()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "can\'t use twist, enable : %s"

    invoke-static {v4, p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :cond_94
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_99
    return-object v1
.end method

.method private Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->S()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    return-object p2

    :cond_7
    if-eqz p1, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->a()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_14
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->z()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private Code(I)V
    .registers 4

    const/4 v0, 0x1

    if-ne p1, v0, :cond_d

    const/16 p1, 0xc

    :goto_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Integer;Z)V

    return-void

    :cond_d
    const/4 v1, 0x2

    if-ne p1, v1, :cond_13

    const/16 p1, 0xd

    goto :goto_5

    :cond_13
    return-void
.end method

.method private Code(IZ)V
    .registers 14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o:Lcom/huawei/openalliance/ad/inter/data/u;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    if-eqz p2, :cond_9

    const/4 v2, 0x0

    goto :goto_a

    :cond_9
    move v2, p1

    :goto_a
    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(I)V

    :cond_d
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W:Z

    if-eqz v0, :cond_31

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W:Z

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ab:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ad:J

    int-to-long v9, p1

    if-eqz p2, :cond_29

    invoke-interface/range {v2 .. v10}, Lcom/huawei/hms/ads/iu;->Code(JJJJ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->a()V

    goto :goto_31

    :cond_29
    invoke-interface/range {v2 .. v10}, Lcom/huawei/hms/ads/iu;->V(JJJJ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->e()V

    :cond_31
    :goto_31
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->setPlaying(Z)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v0

    if-eqz v0, :cond_8a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->V()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_23

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->V()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_23

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->V()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_2f

    :cond_23
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->A()I

    move-result v0

    :goto_2f
    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bc:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->I()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_4a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->I()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_4a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->I()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_56

    :cond_4a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->H()I

    move-result v0

    :goto_56
    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->be:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Z()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_71

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Z()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_71

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Z()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_7d

    :cond_71
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->G()I

    move-result v0

    :goto_7d
    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bd:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->C()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bg:I

    return-void

    :cond_8a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->A()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bc:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->H()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->be:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->G()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bd:I

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->setDesc(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->Code(ZI)V

    if-eqz p2, :cond_1f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->br:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;[I[I)V
    .registers 10

    const/4 v0, 0x2

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v1

    if-eqz v1, :cond_79

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v1

    if-eqz v1, :cond_79

    if-nez p1, :cond_10

    goto :goto_79

    :cond_10
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    if-eqz v1, :cond_48

    const/4 v1, 0x0

    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aget v4, p2, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v5, v0, [Ljava/lang/Object;

    aput-object v2, v5, v1

    aput-object v4, v5, v3

    const-string v2, "PPSLinkedView"

    const-string v4, "addComplianceDialog, loc: %s, %s"

    invoke-static {v2, v4, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    aget v4, p3, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aget v5, p3, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v4, v0, v1

    aput-object v5, v0, v3

    const-string v1, "addComplianceDialog, size: %s, %s"

    invoke-static {v2, v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_48
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v1, Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p2, p3}, Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;-><init>(Landroid/content/Context;[I[I)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->e:Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    invoke-virtual {p2, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->e:Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setScreenWidth(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->e:Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setScreenHeight(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->e:Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setAdContent(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_79
    :goto_79
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/l;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    if-eqz v0, :cond_5c

    if-nez p1, :cond_7

    goto :goto_5c

    :cond_7
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->aD()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    if-nez p1, :cond_e

    goto :goto_5c

    :cond_e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/jf;->C(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/hms/ads/jf;->S(Ljava/lang/String;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "set splashpro mode:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PPSLinkedView"

    invoke-static {v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    if-nez v0, :cond_3b

    :goto_35
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_57

    :cond_3b
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Z(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/Integer;

    move-result-object v3

    if-nez v3, :cond_42

    goto :goto_35

    :cond_42
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_4c

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    goto :goto_57

    :cond_4c
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    const/4 v1, 0x0

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(ZILcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :goto_57
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->setMode(I)V

    :cond_5c
    :goto_5c
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(IZ)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;[I[I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;[I[I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    return-void
.end method

.method private Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 13

    const-string v0, "reportAdShowEvent. "

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    if-nez v0, :cond_c

    goto :goto_26

    :cond_c
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->b_()Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/utils/c;->Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;Ljava/lang/Integer;)Z

    move-result v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/l;->av()Z

    move-result v2

    if-eqz v2, :cond_27

    if-eqz v0, :cond_26

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->U()Z

    move-result v2

    if-eqz v2, :cond_27

    :cond_26
    :goto_26
    return-void

    :cond_27
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/ec;->k()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_3c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/inter/data/l;->C(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    const/4 p2, 0x0

    invoke-interface {p1, p2, p2, p3, p4}, Lcom/huawei/hms/ads/iu;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    goto :goto_5b

    :cond_3c
    if-nez p4, :cond_4c

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/l;->s()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-ltz v2, :cond_5b

    :cond_4c
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/inter/data/l;->C(Z)V

    const-string v2, "report imp. "

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/huawei/hms/ads/iu;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    :cond_5b
    :goto_5b
    if-eqz v0, :cond_62

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/inter/data/c;->Z(Z)V

    :cond_62
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hq;->D()V

    return-void
.end method

.method private Code(Z)V
    .registers 4

    const-string v0, "PPSLinkedView"

    const-string v1, "moveLinkedView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_26

    :cond_e
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    if-nez v0, :cond_26

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->q:Lcom/huawei/openalliance/ad/views/PPSLinkedView$g;

    if-eqz v0, :cond_1e

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aH:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$g;->Code(I)V

    :cond_1e
    if-eqz p1, :cond_23

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->t()V

    :cond_23
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    :cond_26
    :goto_26
    return-void
.end method

.method private Code(ZILcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p3, p2}, Lcom/huawei/openalliance/ad/utils/c;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-ne v1, p2, :cond_3f

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aR:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    if-nez p2, :cond_1d

    goto/16 :goto_d8

    :cond_1d
    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aR:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, p3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, v1, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aR:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setShowLogo(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aR:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bo:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void

    :cond_3f
    const/4 v1, 0x2

    if-ne v1, p2, :cond_6d

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aS:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    if-nez p2, :cond_48

    goto/16 :goto_d8

    :cond_48
    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aS:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, p3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, v1, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aS:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setShowLogo(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aS:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    sget-object p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bp:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->z()V

    return-void

    :cond_6d
    const/4 v1, 0x3

    if-ne v1, p2, :cond_a5

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bi:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    if-nez p2, :cond_75

    goto :goto_d8

    :cond_75
    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bi:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Z(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, p3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, v1, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bi:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setShowLogo(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bi:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    sget-object p2, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bp:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bi:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;->getClickAreaView()Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bq:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->z()V

    return-void

    :cond_a5
    if-ne v3, p2, :cond_d8

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bh:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    if-nez p2, :cond_ac

    goto :goto_d8

    :cond_ac
    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bh:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, p3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, v1, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bh:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setShowLogo(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bh:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bo:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bh:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;->getClickAreaView()Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bq:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_d8
    :goto_d8
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    const/4 v1, 0x1

    if-eqz v0, :cond_5a

    if-nez p1, :cond_8

    goto :goto_5a

    :cond_8
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->getMode()I

    move-result v0

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v2

    const-string v3, "PPSLinkedView"

    if-eqz v2, :cond_25

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "splashpro mode:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    if-eq v1, v0, :cond_5a

    if-nez v0, :cond_2a

    goto :goto_5a

    :cond_2a
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {v1, v0}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->V()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "check result:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    :cond_5a
    :goto_5a
    return v1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aC:Z

    return p1
.end method

.method private Code(Ljava/lang/Long;)Z
    .registers 10

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/hms/ads/ec;->ag()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, -0x1

    const/4 v5, 0x1

    cmp-long v6, v1, v3

    if-nez v6, :cond_19

    return v5

    :cond_19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/32 v6, 0x5265c00

    mul-long v1, v1, v6

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    add-long/2addr v6, v1

    cmp-long p1, v3, v6

    if-gez p1, :cond_2c

    return v5

    :cond_2c
    return v0
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/view/WindowManager;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->G:Landroid/view/WindowManager;

    return-object p0
.end method

.method public static synthetic E(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/iu;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    return-object p0
.end method

.method private E()V
    .registers 7

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->an:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_61

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    if-nez v0, :cond_61

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->an:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->destroyView()V

    :cond_1d
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->setPlaying(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->w:Lcom/huawei/openalliance/ad/views/d;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/d;->D()V

    :cond_2a
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->O:Landroid/view/View;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T:Landroid/view/View;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->M()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    if-eqz v1, :cond_3b

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->Code()V

    :cond_3b
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->au:Z

    if-nez v1, :cond_61

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W:Z

    if-eqz v1, :cond_61

    const-string v1, "PPSLinkedView"

    const-string v2, "report imp and phyImp on splash. "

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ab:J

    sub-long/2addr v2, v4

    const/16 v4, 0x64

    invoke-interface {v1, v2, v3, v4}, Lcom/huawei/hms/ads/iu;->Code(JI)V

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Integer;Z)V

    :cond_61
    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    return-object p0
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Z)V

    return-void
.end method

.method public static synthetic G(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    return-object p0
.end method

.method private G()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m:Lcom/huawei/hms/ads/fs;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->av:Lcom/huawei/openalliance/ad/inter/listeners/m;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v1, "PPSLinkedView"

    const-string v3, "reportDisplayError, adMediator: %s, linkedAdListener: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aN:Z

    const/4 v3, -0x3

    if-nez v2, :cond_37

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v4, :cond_37

    const-string v2, "report display error. "

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aN:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m:Lcom/huawei/hms/ads/fs;

    invoke-interface {v0, v3}, Lcom/huawei/hms/ads/fs;->I(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m:Lcom/huawei/hms/ads/fs;

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->m()V

    return-void

    :cond_37
    if-nez v2, :cond_43

    const-string v2, "report fail to display. "

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aN:Z

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Z(I)V

    :cond_43
    return-void
.end method

.method private H()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/l;->F(Z)V

    :cond_8
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->O:Landroid/view/View;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->x:Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->Z()V

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->destroyView()V

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->w:Lcom/huawei/openalliance/ad/views/d;

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/d;->D()V

    :cond_26
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->setPlaying(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->M()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aP:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/d;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/d;->Code(Z)V

    return-void
.end method

.method public static synthetic H(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    return p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;D)D
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aX:D

    return-wide p1
.end method

.method private I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)I
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Code()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Code()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->w()I

    move-result p1

    return p1
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ba:J

    return-wide p1
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fv;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k:Lcom/huawei/hms/ads/fv;

    return-object p0
.end method

.method private I(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->D()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method private I(I)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/er;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSLinkedView$b;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$b;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/BroadcastReceiver;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->an:I

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->d:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-interface {v0, p1, v1}, Lcom/huawei/hms/ads/iu;->Code(ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v()V

    const/16 v0, 0x12

    if-ne v0, p1, :cond_3b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bf:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_3b

    check-cast p1, Landroid/app/Activity;

    sget v0, Lcom/huawei/hms/ads/splash/R$anim;->hiad_open:I

    sget v1, Lcom/huawei/hms/ads/splash/R$anim;->hiad_close:I

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    :cond_3b
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->d:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c:Lcom/huawei/hms/ads/ha;

    sget-object v0, Lcom/huawei/hms/ads/hw;->Code:Lcom/huawei/hms/ads/hw;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hw;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->an:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_55

    const/4 p1, 0x3

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aH:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r:Lcom/huawei/openalliance/ad/views/PPSLinkedView$e;

    if-eqz p1, :cond_62

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$e;->Code(I)V

    return-void

    :cond_55
    const/4 v0, 0x2

    if-ne p1, v0, :cond_62

    const/4 p1, 0x4

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aH:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r:Lcom/huawei/openalliance/ad/views/PPSLinkedView$e;

    if-eqz p1, :cond_62

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$e;->Code(I)V

    :cond_62
    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(I)V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->setPlaying(Z)V

    return-void
.end method

.method public static synthetic J(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->w()V

    return-void
.end method

.method public static synthetic K(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->i()V

    return-void
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ap:F

    return p0
.end method

.method public static synthetic M(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ec;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    return-object p0
.end method

.method private M()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A:Ljava/util/List;

    if-eqz v0, :cond_27

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_27

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_11

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_11

    :cond_24
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_27
    :goto_27
    return-void
.end method

.method public static synthetic N(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/media/b;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    return-object p0
.end method

.method private N()V
    .registers 7

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->M:Z

    if-eqz v0, :cond_81

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    if-nez v0, :cond_81

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    sget v1, Lcom/huawei/hms/ads/splash/R$drawable;->hiad_selector_ic_sound_check:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/widget/ImageView;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_8_dp:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    sget v3, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_page_margin_side:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v1, v3, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v2, 0x15

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    sget v2, Lcom/huawei/hms/ads/splash/R$dimen;->haid_splash_sound_margin_right:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    sget v3, Lcom/huawei/hms/ads/splash/R$dimen;->haid_splash_sound_margin_bottom:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v5

    add-int/2addr v5, v3

    iput v5, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bv:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_81
    return-void
.end method

.method private O()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aF:Z

    return v0
.end method

.method public static synthetic O(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aG:Z

    return p0
.end method

.method public static synthetic P(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSLinkedView$f;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s:Lcom/huawei/openalliance/ad/views/PPSLinkedView$f;

    return-object p0
.end method

.method private P()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->J:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    if-eqz v0, :cond_33

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aO:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSLinkedView"

    const-string v3, "%d delay, skip btn show"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aO:I

    if-lez v1, :cond_29

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$14;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$14;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aP:Ljava/lang/String;

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aO:I

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void

    :cond_29
    const-string v1, "skip btn show"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->J:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_33
    return-void
.end method

.method public static synthetic Q(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aJ:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic R(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->j:Z

    return p0
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->u()V

    return-void
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->j:Z

    return p1
.end method

.method public static synthetic T(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->d:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    return-object p0
.end method

.method public static synthetic U(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m()V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;D)D
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aW:D

    return-wide p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;F)F
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aZ:F

    return p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->an:I

    return p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->an:I

    return p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ab:J

    return-wide p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->d:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    return-object p1
.end method

.method private V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->F()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method private V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    return-object p2

    :cond_7
    if-eqz p1, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->a()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_14
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->E()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/utils/c;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->x()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->x()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_23
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->au()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private V(Landroid/content/Context;)V
    .registers 4

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    new-instance v0, Lcom/huawei/hms/ads/ii;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/huawei/hms/ads/ii;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/jx;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->G:Landroid/view/WindowManager;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aL:Z

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/l;)V
    .registers 11

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aL:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object v0, v1, v3

    const-string v0, "PPSLinkedView"

    const-string v4, "LinkedSplashAd:%s, isChinaRom:%s"

    invoke-static {v0, v4, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_95

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->aD()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Z(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->aD()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v1

    if-nez v1, :cond_2c

    const/4 v1, 0x0

    goto :goto_30

    :cond_2c
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->B()Ljava/lang/Integer;

    move-result-object v1

    :goto_30
    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aL:Z

    if-nez v4, :cond_6a

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-virtual {v3, p0}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->setPpsLinkedView(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-virtual {v3, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Ljava/lang/Integer;Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->aD()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v4

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZIIZ)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->aG()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_95

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->aD()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->setChoiceViewOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_6a
    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->i:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m:Lcom/huawei/hms/ads/fs;

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->setAdMediator(Lcom/huawei/hms/ads/fs;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->i:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->X()Z

    move-result v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->W()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v5, v6}, Lcom/huawei/openalliance/ad/utils/w;->Code(ZZLjava/lang/String;)Z

    move-result v3

    invoke-virtual {v4, p0, v0, v1, v3}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(Lcom/huawei/hms/ads/gb;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->i:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->i:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->aD()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v4

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZIIZ)V

    :cond_95
    return-void
.end method

.method private V(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_21

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_21

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bn:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d

    :cond_21
    :goto_21
    return-void
.end method

.method private V(Z)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "switchSound enableSound: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->x:Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    if-nez v0, :cond_1c

    goto :goto_47

    :cond_1c
    const/4 v1, 0x1

    if-eqz p1, :cond_31

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->L()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_41

    const-string v2, "y"

    :goto_2d
    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/String;)V

    goto :goto_41

    :cond_31
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->D()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setSelected(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_41

    const-string v2, "n"

    goto :goto_2d

    :cond_41
    :goto_41
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    xor-int/2addr p1, v1

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/iu;->V(Z)V

    :cond_47
    :goto_47
    return-void
.end method

.method private V(I)Z
    .registers 3

    const/4 v0, 0x2

    if-eq v0, p1, :cond_8

    const/4 v0, 0x3

    if-eq v0, p1, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->f()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_12

    return v0

    :cond_12
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->Z(Landroid/content/Context;)Z

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aM:Z

    return p1
.end method

.method public static synthetic W(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bg:I

    return p0
.end method

.method public static synthetic X(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bc:I

    return p0
.end method

.method public static synthetic Y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aV:D

    return-wide v0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bb:I

    return p1
.end method

.method private Z(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/Integer;
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/jf;->C(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method private Z(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->L()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method private Z(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->av:Lcom/huawei/openalliance/ad/inter/listeners/m;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/listeners/b;->Code(I)V

    :cond_7
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->B(I)V

    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W:Z

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ar:F

    return p0
.end method

.method public static synthetic aa(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aW:D

    return-wide v0
.end method

.method public static synthetic ab(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aX:D

    return-wide v0
.end method

.method public static synthetic ac(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->be:I

    return p0
.end method

.method public static synthetic ad(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aY:F

    return p0
.end method

.method public static synthetic ae(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bb:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bb:I

    return v0
.end method

.method public static synthetic af(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aZ:F

    return p0
.end method

.method public static synthetic ag(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bd:I

    return p0
.end method

.method public static synthetic ah(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ba:J

    return-wide v0
.end method

.method public static synthetic ai(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bb:I

    return p0
.end method

.method public static synthetic aj(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E()V

    return-void
.end method

.method public static synthetic ak(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->G()V

    return-void
.end method

.method public static synthetic al(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fl;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->u:Lcom/huawei/hms/ads/fl;

    return-object p0
.end method

.method public static synthetic am(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/listeners/m;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->av:Lcom/huawei/openalliance/ad/inter/listeners/m;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aq:F

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    return p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->x:Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->e:Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/widget/ImageView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K:Landroid/widget/ImageView;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->i:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSWLSView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->R:Landroid/view/View;

    return-object p0
.end method

.method private i()V
    .registers 7

    const-string v0, "reportAdShowStartEvent"

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->af:Z

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aa:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz v3, :cond_52

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->m(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aa:J

    invoke-virtual {v3, v4, v5}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(J)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v3, v0}, Lcom/huawei/openalliance/ad/inter/data/l;->C(Z)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v3, v0}, Lcom/huawei/openalliance/ad/inter/data/c;->Z(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/inter/data/l;->F(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->aq()Z

    move-result v0

    if-nez v0, :cond_3b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/inter/data/l;->B(Z)V

    :cond_3b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/iu;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aa:J

    invoke-interface {v0, v2, v3}, Lcom/huawei/hms/ads/iu;->Code(J)V

    const-string v0, "report showStart. "

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    invoke-interface {v0}, Lcom/huawei/hms/ads/iu;->C()V

    return-void

    :cond_52
    const-string v0, "linkedSplashAd is null! please register first"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashProView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    return-object p0
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aR:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    return-object p0
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aS:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    return-object p0
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bi:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    return-object p0
.end method

.method private m()V
    .registers 14

    const-string v0, "calculateScaleAndTrans"

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->n()V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-lez v0, :cond_1c7

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ak:F

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_19

    goto/16 :goto_1c7

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->F(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ak:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v2, v6, v7

    const/4 v2, 0x1

    aput-object v3, v6, v2

    const/4 v3, 0x2

    aput-object v4, v6, v3

    const-string v4, "calculateScaleAndTrans, MultiWindow:%s, screenHeight:%s,  screenWidth:%s"

    invoke-static {v1, v4, v6}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->z:Lcom/huawei/openalliance/ad/views/PPSDestView;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    invoke-virtual {v4, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->z:Lcom/huawei/openalliance/ad/views/PPSDestView;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al:I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->z:Lcom/huawei/openalliance/ad/views/PPSDestView;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->am:I

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->am:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v8, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    aget v8, v8, v7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    aget v9, v9, v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x4

    new-array v11, v10, [Ljava/lang/Object;

    aput-object v4, v11, v7

    aput-object v6, v11, v2

    aput-object v8, v11, v3

    aput-object v9, v11, v5

    const-string v4, "calculateScaleAndTrans, destViewHeight:%s, destViewWidth:%s, locationX:%s, locationY:%s"

    invoke-static {v1, v4, v11}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    iget-object v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->G:Landroid/view/WindowManager;

    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget v8, v4, Landroid/graphics/Point;->y:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v9, v3, [Ljava/lang/Object;

    aput-object v6, v9, v7

    aput-object v8, v9, v2

    const-string v6, "calculateScaleAndTrans, screenHeight:%s, point.y:%s"

    invoke-static {v1, v6, v9}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    if-gtz v6, :cond_cc

    iget-object v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v6}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v6

    iget-object v8, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-interface {v6, v8}, Lcom/huawei/hms/ads/cw;->Code(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_cc

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    iget-object v8, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v8}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v8

    invoke-interface {v8, p0}, Lcom/huawei/hms/ads/cw;->Code(Landroid/view/View;)I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    :cond_cc
    iget v4, v4, Landroid/graphics/Point;->y:I

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    sub-int/2addr v4, v6

    int-to-float v4, v4

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    sub-float/2addr v4, v6

    iget-object v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v6}, Lcom/huawei/openalliance/ad/utils/bb;->C(Landroid/content/Context;)I

    move-result v6

    int-to-float v6, v6

    cmpl-float v4, v4, v6

    if-lez v4, :cond_eb

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/bb;->S(Landroid/content/Context;)I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ai:I

    goto :goto_ed

    :cond_eb
    iput v7, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ai:I

    :goto_ed
    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v4

    iget-object v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-interface {v4, v6}, Lcom/huawei/hms/ads/cw;->Code(Landroid/content/Context;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget v8, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ak:F

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    iget v9, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ai:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget v11, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, 0x5

    new-array v12, v12, [Ljava/lang/Object;

    aput-object v4, v12, v7

    aput-object v6, v12, v2

    aput-object v8, v12, v3

    aput-object v9, v12, v5

    aput-object v11, v12, v10

    const-string v3, "calculateScaleAndTrans, NotchEnable: %s, scrennHeight:%s, screenWidth:%s, navigationBarHeight:%s, notchHeight:%s"

    invoke-static {v1, v3, v12}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-interface {v1, v3}, Lcom/huawei/hms/ads/cw;->Code(Landroid/content/Context;)Z

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v1, :cond_17c

    if-eqz v0, :cond_15c

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al:I

    int-to-float v1, v0

    mul-float v1, v1, v4

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    int-to-float v7, v6

    add-float/2addr v7, v5

    div-float/2addr v1, v7

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ap:F

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    aget v1, v1, v2

    int-to-float v1, v1

    int-to-float v0, v0

    mul-float v0, v0, v4

    div-float/2addr v0, v3

    add-float/2addr v0, v1

    int-to-float v1, v6

    :goto_154
    add-float/2addr v5, v1

    mul-float v5, v5, v4

    div-float/2addr v5, v3

    sub-float/2addr v0, v5

    :goto_159
    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aq:F

    goto :goto_1ba

    :cond_15c
    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al:I

    int-to-float v1, v0

    mul-float v1, v1, v4

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    int-to-float v7, v6

    add-float/2addr v7, v5

    iget v8, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ai:I

    int-to-float v9, v8

    add-float/2addr v7, v9

    div-float/2addr v1, v7

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ap:F

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    aget v1, v1, v2

    int-to-float v1, v1

    int-to-float v0, v0

    mul-float v0, v0, v4

    div-float/2addr v0, v3

    add-float/2addr v0, v1

    int-to-float v1, v6

    add-float/2addr v5, v1

    int-to-float v1, v8

    goto :goto_154

    :cond_17c
    if-eqz v0, :cond_19b

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al:I

    int-to-float v1, v0

    mul-float v1, v1, v4

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    div-float/2addr v1, v5

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ap:F

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    aget v1, v1, v2

    int-to-float v1, v1

    int-to-float v0, v0

    mul-float v0, v0, v4

    div-float/2addr v0, v3

    add-float/2addr v0, v1

    mul-float v5, v5, v4

    div-float/2addr v5, v3

    sub-float/2addr v0, v5

    :goto_196
    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    goto :goto_159

    :cond_19b
    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al:I

    int-to-float v1, v0

    mul-float v1, v1, v4

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ai:I

    int-to-float v6, v5

    iget v7, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    add-float/2addr v6, v7

    div-float/2addr v1, v6

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ap:F

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->as:[I

    aget v1, v1, v2

    int-to-float v1, v1

    int-to-float v0, v0

    mul-float v0, v0, v4

    div-float/2addr v0, v3

    add-float/2addr v0, v1

    int-to-float v1, v5

    add-float/2addr v7, v1

    mul-float v7, v7, v4

    div-float/2addr v7, v3

    sub-float/2addr v0, v7

    goto :goto_196

    :goto_1ba
    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->am:I

    int-to-float v0, v0

    mul-float v0, v0, v4

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ak:F

    div-float/2addr v0, v1

    mul-float v0, v0, v4

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ar:F

    return-void

    :cond_1c7
    :goto_1c7
    const-string v0, "calculateScaleAndTrans, get screen size failed. "

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->G()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->D()V

    return-void
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->bh:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    return-object p0
.end method

.method private n()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj:F

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ak:F

    return-void
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/jn;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aT:Lcom/huawei/hms/ads/jn;

    return-object p0
.end method

.method private o()V
    .registers 6

    const-string v0, "switchViewOnAnimationEnd. "

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aK:Z

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Z)V

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_28

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->av:Lcom/huawei/openalliance/ad/inter/listeners/m;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v2, v3, v0

    const-string v0, "isMoved: %s, linkedAdListener on switch: %s "

    invoke-static {v1, v0, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_28
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->av:Lcom/huawei/openalliance/ad/inter/listeners/m;

    if-eqz v0, :cond_37

    const-string v0, "splash show end. "

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->av:Lcom/huawei/openalliance/ad/inter/listeners/m;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/b;->V()V

    return-void

    :cond_37
    const-string v0, "linkedAdListener is null. "

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/jm;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aU:Lcom/huawei/hms/ads/jm;

    return-object p0
.end method

.method private p()Z
    .registers 9

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->q()Z

    move-result v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v0, :cond_f

    if-eqz v1, :cond_e

    goto :goto_f

    :cond_e
    return v2

    :cond_f
    :goto_f
    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->av:Lcom/huawei/openalliance/ad/inter/listeners/m;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v3, v6, v7

    aput-object v4, v6, v2

    const-string v3, "PPSLinkedView"

    const-string v4, "checkDestView, destView change null, linkedAdListener: %s, isMoved:%s. "

    invoke-static {v3, v4, v6}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v0, v4, v7

    aput-object v1, v4, v2

    const-string v0, "isDestViewNull:%s, isDestViewNotAvalible:%s"

    invoke-static {v3, v0, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aN:Z

    if-nez v0, :cond_4e

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aN:Z

    const/4 v0, -0x5

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Z(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->av:Lcom/huawei/openalliance/ad/inter/listeners/m;

    if-eqz v0, :cond_4e

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/b;->V()V

    :cond_4e
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    if-nez v0, :cond_74

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    iput v7, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->an:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    if-eqz v0, :cond_62

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->destroyView()V

    :cond_62
    invoke-direct {p0, v7}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->setPlaying(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->M()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->q:Lcom/huawei/openalliance/ad/views/PPSLinkedView$g;

    if-eqz v0, :cond_74

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aH:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$g;->Code(I)V

    :cond_74
    return v7
.end method

.method public static synthetic q(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al:I

    return p0
.end method

.method private q()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->z:Lcom/huawei/openalliance/ad/views/PPSDestView;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->z:Lcom/huawei/openalliance/ad/views/PPSDestView;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-nez v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    return v0

    :cond_15
    :goto_15
    const/4 v0, 0x1

    return v0
.end method

.method public static synthetic r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o:Lcom/huawei/openalliance/ad/inter/data/u;

    return-object p0
.end method

.method private r()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/TextureGlVideoView;->h()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    return v0

    :cond_d
    :goto_d
    const/4 v0, 0x1

    return v0
.end method

.method public static synthetic s(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->am:I

    return p0
.end method

.method private s()V
    .registers 4

    const-string v0, "PPSLinkedView"

    const-string v1, "removeSplashView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    if-eqz v0, :cond_15

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;->V()V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->x:Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->Z()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->w:Lcom/huawei/openalliance/ad/views/d;

    if-eqz v0, :cond_25

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->x:Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/d;->V(Lcom/huawei/hms/ads/kl;)V

    :cond_25
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->x:Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

    :cond_28
    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    const-wide/16 v1, 0x14

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->Code()V

    :cond_39
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aR:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    if-eqz v0, :cond_40

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->V()V

    :cond_40
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aT:Lcom/huawei/hms/ads/jn;

    if-eqz v0, :cond_47

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jn;->V()V

    :cond_47
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aU:Lcom/huawei/hms/ads/jm;

    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jm;->V()V

    :cond_4e
    return-void
.end method

.method private setDestViewClickable(Lcom/huawei/openalliance/ad/views/PPSDestView;)V
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Ljava/util/List;)V

    return-void
.end method

.method private setPlaying(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aF:Z

    return-void
.end method

.method private setSkipBtnDelayTime(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aq()I

    move-result v0

    if-lez v0, :cond_e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aq()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aO:I

    :cond_e
    return-void
.end method

.method private setSplashViewClickable(Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;)V
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Ljava/util/List;)V

    return-void
.end method

.method private t()V
    .registers 5

    const-string v0, "PPSLinkedView"

    const-string v1, "addMonitor"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/fv;

    invoke-direct {v0, p0, p0}, Lcom/huawei/hms/ads/fv;-><init>(Landroid/view/View;Lcom/huawei/hms/ads/fv$a;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k:Lcom/huawei/hms/ads/fv;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->D()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz v0, :cond_24

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k:Lcom/huawei/hms/ads/fv;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->s()J

    move-result-wide v2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->t()I

    move-result v0

    invoke-virtual {v1, v2, v3, v0}, Lcom/huawei/hms/ads/fv;->V(JI)V

    :cond_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k:Lcom/huawei/hms/ads/fv;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fv;->Code(Lcom/huawei/openalliance/ad/inter/data/l;)V

    return-void
.end method

.method public static synthetic t(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o()V

    return-void
.end method

.method public static synthetic u(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aP:Ljava/lang/String;

    return-object p0
.end method

.method private u()V
    .registers 9

    const-string v0, "PPSLinkedView"

    const-string v1, "startScaleDown. "

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p()Z

    move-result v0

    if-nez v0, :cond_2d

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->au:Z

    if-nez v0, :cond_2c

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    sub-long/2addr v4, v6

    const/16 v1, 0x64

    invoke-interface {v0, v4, v5, v1}, Lcom/huawei/hms/ads/iu;->Code(JI)V

    iput-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    :cond_2c
    return-void

    :cond_2d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aD:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_76

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aE:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/huawei/hms/ads/ed;

    const v2, 0x3ecccccd    # 0.4f

    const v3, 0x3e4ccccd    # 0.2f

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v4, v3, v5}, Lcom/huawei/hms/ads/ed;-><init>(FFFF)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aE:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aE:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aE:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_76
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private v()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->N:Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->N:Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;

    :cond_a
    return-void
.end method

.method public static synthetic v(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aC:Z

    return p0
.end method

.method private w()V
    .registers 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aa:J

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v2, :cond_d

    invoke-interface {v2, v0, v1}, Lcom/huawei/hms/ads/fs;->Code(J)V

    :cond_d
    return-void
.end method

.method public static synthetic w(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aM:Z

    return p0
.end method

.method private x()V
    .registers 6

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ae:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-nez v0, :cond_50

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ae:Z

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz v3, :cond_21

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/l;->I()Z

    move-result v3

    if-eqz v3, :cond_21

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ipc/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/d;

    move-result-object v3

    const-string v4, "dismissSlogan"

    invoke-virtual {v3, v4, v2, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    :cond_21
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->k()Z

    move-result v3

    if-nez v3, :cond_39

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {p0, v2, v2, v3, v4}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->au:Z

    :cond_39
    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->an:I

    if-ne v3, v0, :cond_50

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->P()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->N()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/inter/data/l;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/inter/data/l;)V

    :cond_50
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->O:Landroid/view/View;

    if-eqz v0, :cond_59

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->O:Landroid/view/View;

    :cond_59
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    if-eqz v0, :cond_6b

    const-string v0, "PPSLinkedView"

    const-string v3, "PPSSplashView is not null. "

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    :cond_6b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T:Landroid/view/View;

    if-eqz v0, :cond_74

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T:Landroid/view/View;

    :cond_74
    return-void
.end method

.method public static synthetic x(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->x()V

    return-void
.end method

.method public static synthetic y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->t:Lcom/huawei/hms/ads/ff;

    return-object p0
.end method

.method private y()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->y()I

    move-result v0

    if-lez v0, :cond_43

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    int-to-float v0, v0

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {v2, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result v2

    if-eqz v2, :cond_31

    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    goto :goto_3e

    :cond_31
    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    sub-int/2addr v2, v0

    iget v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    sub-int/2addr v4, v0

    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aQ:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_43
    return-void
.end method

.method private z()V
    .registers 4

    new-instance v0, Lcom/huawei/hms/ads/jn;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/jn;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aT:Lcom/huawei/hms/ads/jn;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;)V

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/jn;->Code(Lcom/huawei/hms/ads/jn$a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aT:Lcom/huawei/hms/ads/jn;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jn;->Code()V

    new-instance v0, Lcom/huawei/hms/ads/jm;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/jm;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aU:Lcom/huawei/hms/ads/jm;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;

    invoke-direct {v1, p0, v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;)V

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/jm;->Code(Lcom/huawei/hms/ads/jm$a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aU:Lcom/huawei/hms/ads/jm;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jm;->Code()V

    return-void
.end method

.method public static synthetic z(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W:Z

    return p0
.end method


# virtual methods
.method public B()V
    .registers 3

    const-string v0, "onViewShownBetweenFullAndPartial: "

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    if-eqz v0, :cond_27

    const-string v0, "onViewShownBetweenFullAndPartial, start mute"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->D()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->e()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_27

    const-string v1, "n"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/String;)V

    :cond_27
    return-void
.end method

.method public Code()V
    .registers 6

    const-string v0, "onViewShowStartRecord"

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz v0, :cond_30

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    if-eqz v2, :cond_30

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->s()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "ad.getMinEffectiveShowTime: %s. "

    invoke-static {v1, v2, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ag:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->s()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    :cond_30
    return-void
.end method

.method public Code(JI)V
    .registers 7

    const-string v0, "PPSLinkedView"

    const-string v1, "onViewShowEndRecord"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ag:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k:Lcom/huawei/hms/ads/fv;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/ads/fv;->Code(J)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->af:Z

    if-nez v0, :cond_36

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->af:Z

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->an:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    if-ne v0, v1, :cond_33

    const/16 p3, 0x9

    :goto_2b
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3, v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    return-void

    :cond_33
    const/16 p3, 0x8

    goto :goto_2b

    :cond_36
    return-void
.end method

.method public Code(Ljava/lang/Integer;Z)V
    .registers 7

    const-string v0, "PPSLinkedView"

    const-string v1, "reportSplashAdShowEvent. "

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ab:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    return-void
.end method

.method public D()V
    .registers 3

    const-string v0, "PPSLinkedView"

    const-string v1, "unregister. "

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H()V

    return-void
.end method

.method public I()V
    .registers 7

    const-string v0, "onViewFullShown: "

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    if-eqz v0, :cond_63

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_63

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    if-eqz v2, :cond_63

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->L()I

    move-result v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->O()Z

    move-result v2

    if-nez v2, :cond_63

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aJ:Ljava/lang/Integer;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v2, 0x1

    aput-object v3, v4, v2

    const-string v3, "onViewFullShown, start play, duration: %s, playProgress: %s"

    invoke-static {v1, v3, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v3, v0}, Lcom/huawei/openalliance/ad/media/b;->I(I)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/media/b;->V()V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->setPlaying(Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aJ:Ljava/lang/Integer;

    const/4 v3, 0x3

    if-eqz v2, :cond_5d

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v4, 0x3e8

    if-ge v2, v4, :cond_5d

    const-string v0, "onViewFullShown, seek to 0"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/media/b;->Code(JI)V

    return-void

    :cond_5d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    int-to-long v4, v0

    invoke-virtual {v1, v4, v5, v3}, Lcom/huawei/openalliance/ad/media/b;->Code(JI)V

    :cond_63
    return-void
.end method

.method public V()V
    .registers 3

    const-string v0, "PPSLinkedView"

    const-string v1, "onViewPhysicalShowStart"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->at:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->aB()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->w()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->i()V

    :cond_1b
    return-void
.end method

.method public V(JI)V
    .registers 10

    const-string v0, "onViewPhysicalShowEnd: "

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ag:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l:Lcom/huawei/openalliance/ad/inter/data/l;

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->F(Z)V

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    if-eqz v0, :cond_2a

    const-string v0, "onViewPhysicalShowEnd, start pause. "

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->Z()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->e()V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->setPlaying(Z)V

    :cond_2a
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->au:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "onViewPhysicalShowEnd, noPhyImp: %s. "

    invoke-static {v1, v0, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->au:Z

    if-nez v0, :cond_61

    if-lez p3, :cond_61

    const-string v0, "report phyImp. "

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_5c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    sub-long/2addr v0, v4

    invoke-interface {p1, v0, v1, p3}, Lcom/huawei/hms/ads/iu;->Code(JI)V

    iput-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac:J

    return-void

    :cond_5c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/iu;->Code(JI)V

    :cond_61
    return-void
.end method

.method public Z()V
    .registers 3

    const-string v0, "onViewPartialHidden: "

    const-string v1, "PPSLinkedView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y:Lcom/huawei/openalliance/ad/views/TextureGlVideoView;

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    if-eqz v0, :cond_30

    const-string v0, "onViewPartialHidden, start pause"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->D()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_22

    const-string v1, "n"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/String;)V

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->Z()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->e()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->setPlaying(Z)V

    :cond_30
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/MotionEvent;)I

    move-result v1

    if-nez v1, :cond_10

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->d:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    goto :goto_10

    :catchall_e
    move-exception v1

    goto :goto_19

    :cond_10
    :goto_10
    if-ne v0, v1, :cond_2d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->d:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v1}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V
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

    const-string v1, "PPSLinkedView"

    const-string v2, "dispatchTouchEvent exception : %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2d
    :goto_2d
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public getSplashViewSlotPosition()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Lcom/huawei/hms/ads/gb;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public h()Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v:Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    return-object v0
.end method

.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "PPSLinkedView"

    const-string v4, "onApplyWindowInsets, sdk: %s"

    invoke-static {v1, v4, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->V()Z

    move-result v2

    if-eqz v2, :cond_3d

    if-eqz p1, :cond_3d

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v2

    if-eqz v2, :cond_38

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getBoundingRects()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_3d

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    goto :goto_3d

    :cond_38
    const-string v2, "DisplayCutout is null"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3d
    :goto_3d
    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    if-gtz v2, :cond_67

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_67

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/cw;->Code(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_67

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v2

    invoke-interface {v2, p0}, Lcom/huawei/hms/ads/cw;->Code(Landroid/view/View;)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    :cond_67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notchHeight:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const-string v0, "PPSLinkedView"

    const-string v1, "onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k:Lcom/huawei/hms/ads/fv;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->D()V

    :cond_11
    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSLinkedView"

    const-string v1, "onDetechedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k:Lcom/huawei/hms/ads/fv;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->L()V

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aP:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public onMeasure(II)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    const-string p1, "PPSLinkedView"

    const-string p2, "onVisibilityChanged:"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k:Lcom/huawei/hms/ads/fv;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->a()V

    :cond_11
    return-void
.end method

.method public setLinkedAdActionListener(Lcom/huawei/openalliance/ad/inter/listeners/a;)V
    .registers 4

    const-string v0, "PPSLinkedView"

    const-string v1, "setLinkedAdActionListener. "

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p:Lcom/huawei/hms/ads/iu;

    if-eqz v0, :cond_e

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/iu;->Code(Lcom/huawei/openalliance/ad/inter/listeners/a;)V

    :cond_e
    return-void
.end method

.method public setMuteOnlyOnLostAudioFocus(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aI:Z

    return-void
.end method

.method public setOnLinkedAdClickListener(Lcom/huawei/openalliance/ad/views/PPSLinkedView$e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r:Lcom/huawei/openalliance/ad/views/PPSLinkedView$e;

    return-void
.end method

.method public setOnLinkedAdPreparedListener(Lcom/huawei/openalliance/ad/views/PPSLinkedView$f;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s:Lcom/huawei/openalliance/ad/views/PPSLinkedView$f;

    return-void
.end method

.method public setOnLinkedAdSwitchListener(Lcom/huawei/openalliance/ad/views/PPSLinkedView$g;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->q:Lcom/huawei/openalliance/ad/views/PPSLinkedView$g;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSLinkedView$1)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object v0

    if-eqz v0, :cond_4f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne v1, v2, :cond_34

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->s()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fv;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/ads/fv;->B()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x9

    :goto_2c
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v0, v2, v4, v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    return-void

    :cond_34
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->s()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fv;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/ads/fv;->B()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x8

    goto :goto_2c

    :cond_4f
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass10 (com.huawei.openalliance.ad.views.PPSLinkedView$10)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fg;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->b()V

    return-void
.end method

.method public Code(I)V
    .registers 2

    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$10;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->c()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass11 (com.huawei.openalliance.ad.views.PPSLinkedView$11)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$11;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass14 (com.huawei.openalliance.ad.views.PPSLinkedView$14)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$14;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$14;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$14;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->C(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    move-result-object v0

    if-eqz v0, :cond_19

    const-string v0, "PPSLinkedView"

    const-string v1, "skip btn show"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$14;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->C(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_19
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass17 (com.huawei.openalliance.ad.views.PPSLinkedView$17)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->D(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$17;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    :cond_32
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass18 (com.huawei.openalliance.ad.views.PPSLinkedView$18)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 11

    :try_start_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->L(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v0, v2}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result v4

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->a(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F

    move-result v1

    invoke-static {v1, v2, v0, v2}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->d(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

    move-result-object v3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->b(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F

    move-result v0

    mul-float v5, p1, v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->B(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F

    move-result p1

    mul-float p1, p1, v6

    float-to-int v7, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$18;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->c(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F

    move-result p1

    mul-float p1, p1, v4

    float-to-int v8, p1

    invoke-virtual/range {v3 .. v8}, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->Code(FFFII)V
    :try_end_45
    .catchall {:try_start_0 .. :try_end_45} :catchall_46

    return-void

    :catchall_46
    move-exception v0

    move-object p1, v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "PPSLinkedView"

    const-string v1, "scaleAndTransAnimation err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass19 (com.huawei.openalliance.ad.views.PPSLinkedView$19)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 7

    const-string p1, "onAnimationEnd"

    const-string v0, "PPSLinkedView"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->q(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result p1

    if-lez p1, :cond_99

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    if-eqz p1, :cond_99

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->g()Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_69

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->d(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->q(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->q(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v1

    div-float/2addr v3, v4

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v1

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    :goto_5f
    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->q(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v4

    invoke-virtual {p1, v2, v3, v1, v4}, Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;->Code(FFII)V

    goto :goto_99

    :catchall_67
    move-exception p1

    goto :goto_a5

    :cond_69
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->d(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/LinkedSurfaceView;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/u;->g()Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v1

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->q(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v1

    div-float/2addr v3, v4

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->s(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v1

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    goto :goto_5f

    :cond_99
    :goto_99
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->t(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/4 v1, 0x2

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)I
    :try_end_a4
    .catchall {:try_start_7 .. :try_end_a4} :catchall_67

    return-void

    :goto_a5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "onAnimationEnd err: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    const-string p1, "PPSLinkedView"

    const-string v0, "onAnimationStart"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->e(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

    move-result-object p1

    const/16 v0, 0x8

    if-eqz p1, :cond_1a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->e(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_2b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->f(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->C(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    move-result-object p1

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->C(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_3c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    move-result-object p1

    if-eqz p1, :cond_56

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->g(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_56
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSWLSView;

    move-result-object p1

    if-eqz p1, :cond_67

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSWLSView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_67
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->i(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_78

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->i(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_78
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->j(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    move-result-object p1

    if-eqz p1, :cond_92

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->j(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->j(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->Code()V

    :cond_92
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    move-result-object p1

    if-eqz p1, :cond_ac

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->k(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->V()V

    :cond_ac
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    move-result-object p1

    if-eqz p1, :cond_bd

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->l(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_bd
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    move-result-object p1

    if-eqz p1, :cond_ce

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->m(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_ce
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->n(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    move-result-object p1

    if-eqz p1, :cond_df

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->n(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_df
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object p1

    if-eqz p1, :cond_f1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_f1
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/jn;

    move-result-object p1

    if-eqz p1, :cond_102

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/jn;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jn;->V()V

    :cond_102
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/jm;

    move-result-object p1

    if-eqz p1, :cond_113

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$19;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/jm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jm;->V()V

    :cond_113
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass2 (com.huawei.openalliance.ad.views.PPSLinkedView$2)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fi;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 4

    const-string v0, "PPSLinkedView"

    const-string v1, "onDurationReady:"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->O(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->P(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSLinkedView$f;

    move-result-object v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->C(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->P(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSLinkedView$f;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$f;->Code()V

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Q(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_58

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Ljava/lang/Integer;)Ljava/lang/Integer;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object v0

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/u;->V(I)V

    :cond_58
    return-void
.end method

.method public V(I)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass20 (com.huawei.openalliance.ad.views.PPSLinkedView$20)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->w(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSLinkedView"

    const-string v3, "onVideoRenderStart, alreadyNotified: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->w(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z

    move-result v0

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$20;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->x(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    :cond_29
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass21 (com.huawei.openalliance.ad.views.PPSLinkedView$21)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(II)V
    .registers 11

    const/4 v0, 0x1

    if-lez p2, :cond_25

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->w(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z

    move-result v1

    if-nez v1, :cond_25

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "PPSLinkedView"

    const-string v3, "onProgress onRenderStart, playtime: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->x(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    :cond_25
    if-lez p2, :cond_35

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)V

    :cond_35
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/ff;->Code(II)V

    :cond_46
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->z(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z

    move-result v0

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    int-to-float p1, p1

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/hv;->Code(F)V

    :cond_58
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/iu;

    move-result-object p1

    if-eqz p1, :cond_88

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    if-nez p1, :cond_6c

    const-wide/16 v0, 0x0

    :goto_6a
    move-wide v6, v0

    goto :goto_78

    :cond_6c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result p1

    int-to-long v0, p1

    goto :goto_6a

    :goto_78
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/iu;

    move-result-object v2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->G(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/content/Context;

    move-result-object v3

    int-to-long v4, p2

    invoke-interface/range {v2 .. v7}, Lcom/huawei/hms/ads/iu;->Code(Landroid/content/Context;JJ)V

    :cond_88
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 14

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "PPSLinkedView"

    const-string v2, "onMediaStart: %s"

    invoke-static {p1, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Z(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    int-to-long v2, p2

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;J)J

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;J)J

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z

    move-result v1

    if-nez v1, :cond_3c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->J(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->K(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    :cond_3c
    if-lez p2, :cond_51

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/iu;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/iu;->D()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ha;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->f()V

    goto :goto_94

    :cond_51
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/iu;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/hms/ads/iu;->F()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ha;

    move-result-object v1

    if-eqz v1, :cond_94

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v1

    if-eqz v1, :cond_94

    const-string v1, "om start"

    invoke-static {p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->a()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ha;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result v2

    int-to-float v2, v2

    const-string v3, "y"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v0

    invoke-interface {v1, v2, p1}, Lcom/huawei/hms/ads/hv;->Code(FZ)V

    :cond_94
    :goto_94
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object p1

    if-eqz p1, :cond_f1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->I()Z

    move-result p1

    if-eqz p1, :cond_f1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->M(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->Q()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->M(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->R()I

    move-result p1

    int-to-long v2, p1

    sub-long v7, v0, v2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->G(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/content/Context;

    move-result-object v4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->n()Ljava/lang/String;

    move-result-object v5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->L()Ljava/lang/String;

    move-result-object v6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v9

    const-string v10, "84"

    invoke-static/range {v4 .. v10}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    :cond_f1
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object p1

    if-eqz p1, :cond_102

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/ff;->Code(I)V

    :cond_102
    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "PPSLinkedView"

    const-string v2, "onMediaStop: %s"

    invoke-static {p1, v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1, p2, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object p1

    if-eqz p1, :cond_27

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/ff;->I(I)V

    :cond_27
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "PPSLinkedView"

    const-string v2, "onMediaPause: %s"

    invoke-static {p1, v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1, p2, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object p1

    if-eqz p1, :cond_27

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/ff;->V(I)V

    :cond_27
    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 9

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "PPSLinkedView"

    const-string v2, "onMediaCompletion: %s"

    invoke-static {p1, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1, p2, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;IZ)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->B(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fv;

    move-result-object v1

    if-eqz v1, :cond_4b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fv;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/hms/ads/fv;->F()Z

    move-result v1

    if-eqz v1, :cond_4b

    const-string v1, "onMediaCompletion, start play"

    invoke-static {p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->N(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/media/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/media/b;->V()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)V

    :cond_4b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object p1

    if-eqz p1, :cond_5c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/ff;->Z(I)V

    :cond_5c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/iu;

    move-result-object p1

    if-eqz p1, :cond_75

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->E(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/iu;

    move-result-object v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->G(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Landroid/content/Context;

    move-result-object v1

    int-to-long v2, p2

    move-wide v4, v2

    invoke-interface/range {v0 .. v5}, Lcom/huawei/hms/ads/iu;->Code(Landroid/content/Context;JJ)V

    :cond_75
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass3 (com.huawei.openalliance.ad.views.PPSLinkedView$3)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->R(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_1e

    :cond_9
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Z

    move-result p1

    if-nez p1, :cond_1f

    :goto_1e
    return-void

    :cond_1f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->S(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z

    const-string p1, "PPSLinkedView"

    const-string v0, "onClick"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_38

    const/16 p1, 0xa

    goto :goto_4e

    :cond_38
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->j(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->getMode()I

    move-result p1

    if-ne v0, p1, :cond_47

    const/16 p1, 0x11

    goto :goto_49

    :cond_47
    const/16 p1, 0x9

    :goto_49
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->U(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    :goto_4e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;)V

    const-wide/16 v0, 0x1f4

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass3.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSLinkedView$3$1)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->S(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass4 (com.huawei.openalliance.ad.views.PPSLinkedView$4)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

.field private I:F

.field private V:F


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private Code(FF)Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->X(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_15

    return v1

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->W(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v0

    if-ne v1, v0, :cond_33

    mul-float p1, p1, p1

    mul-float p2, p2, p2

    add-float/2addr p2, p1

    float-to-double p1, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->X(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v0

    int-to-double v2, v0

    cmpl-double v0, p1, v2

    if-ltz v0, :cond_33

    return v1

    :cond_33
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 14

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    const-string v4, "PPSLinkedView"

    if-nez v0, :cond_3d

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->V:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->I:F

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_34

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->V:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->I:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v0, v6, v1

    aput-object v5, v6, v2

    const-string v0, "startX = %s, startY = %s"

    invoke-static {v4, v0, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    :cond_3d
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v3, v0, :cond_a0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v6

    if-eqz v6, :cond_78

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    iget v8, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->V:F

    sub-float/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    iget v9, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->I:F

    sub-float/2addr v9, v5

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/4 v10, 0x4

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v6, v10, v1

    aput-object v7, v10, v2

    aput-object v8, v10, v3

    const/4 v1, 0x3

    aput-object v9, v10, v1

    const-string v1, "endX = %s, endY = %s, startX - endX = %s, startY-endY = %s"

    invoke-static {v4, v1, v10}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_78
    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->V:F

    sub-float/2addr v1, v0

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->I:F

    sub-float/2addr v0, v5

    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code(FF)Z

    move-result v0

    if-eqz v0, :cond_a0

    sget-object v0, Lcom/huawei/openalliance/ad/constant/w;->cZ:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v1

    invoke-static {p1, p2, v0, v1}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/16 p2, 0x12

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)V

    :cond_a0
    return v2
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass5 (com.huawei.openalliance.ad.views.PPSLinkedView$5)
.class final Lcom/huawei/openalliance/ad/views/PPSLinkedView$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    const/4 p1, 0x1

    return p1
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass6 (com.huawei.openalliance.ad.views.PPSLinkedView$6)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/utils/j;->Code(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p2

    if-eqz p2, :cond_45

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p2

    sget-object v0, Lcom/huawei/openalliance/ad/constant/w;->cY:Ljava/lang/Integer;

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code(Ljava/lang/Integer;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/d;->a(Landroid/content/Context;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code(Ljava/lang/Float;)V

    :cond_45
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/16 p2, 0x11

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)V

    :cond_4c
    const/4 p1, 0x1

    return p1
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass7 (com.huawei.openalliance.ad.views.PPSLinkedView$7)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    :cond_f
    const/4 v0, 0x1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v0, v1, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->T(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, p2, v1, v0}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass8 (com.huawei.openalliance.ad.views.PPSLinkedView$8)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 8

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->H(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "PPSLinkedView"

    const-string v2, "media play error, isMoved: %s"

    invoke-static {p1, v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aj(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ak(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object v0

    if-eqz v0, :cond_3c

    const-string v0, "call onMediaError. "

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ff;

    move-result-object p1

    invoke-interface {p1, p2, p3, p4}, Lcom/huawei/hms/ads/ff;->Code(III)V

    :cond_3c
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.AnonymousClass9 (com.huawei.openalliance.ad.views.PPSLinkedView$9)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "PPSLinkedView"

    const-string v1, "onMute"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fl;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/fl;->Code()V

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/hv;->V(F)V

    return-void
.end method

.method public V()V
    .registers 3

    const-string v0, "PPSLinkedView"

    const-string v1, "onUnmute"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fl;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->al(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/fl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/fl;->V()V

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->A(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/hv;->V(F)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.a (com.huawei.openalliance.ad.views.PPSLinkedView$a)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/PPSLinkedView;",
            ">;"
        }
    .end annotation
.end field

.field private V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;->Code:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    if-eqz p1, :cond_2f

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSWLSView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->getChoiceViewLoc()[I

    move-result-object v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/PPSWLSView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->getChoiceViewSize()[I

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v3

    if-eqz v3, :cond_2f

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v2

    if-eqz v2, :cond_2f

    new-instance v2, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;

    invoke-direct {v2, p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;Lcom/huawei/openalliance/ad/views/PPSLinkedView;[I[I)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_2f
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.a.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSLinkedView$a$1)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

.field final synthetic I:[I

.field final synthetic V:[I

.field final synthetic Z:Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;Lcom/huawei/openalliance/ad/views/PPSLinkedView;[I[I)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;->Z:Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;->V:[I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;->I:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;->Z:Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView$a;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;->V:[I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$a$1;->I:[I

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;[I[I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.b (com.huawei.openalliance.ad.views.PPSLinkedView$b)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$b;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/PPSLinkedView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 3

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$b;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12

    const-string v0, "PPSLinkedView"

    const-string v1, "LinkedSplashAdReceiver playProgress "

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_6
    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    if-nez v4, :cond_18

    const-string p1, "view is null"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_16
    move-exception p1

    goto :goto_8c

    :cond_18
    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->r(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v5

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object v6

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->am(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/inter/listeners/m;

    move-result-object v4

    const-string v7, "com.huawei.hms.pps.action.LINKED_AD_STATUS_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_54

    const-string p1, "linked_ad_play_progress"

    invoke-virtual {p2, p1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string v4, "linked_ad_sound_switch"

    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v5, :cond_8b

    invoke-virtual {v5, p2}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(I)V

    return-void

    :cond_54
    const-string v1, "com.huawei.hms.pps.action.AD_DETAIL_CLOSED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8b

    if-eqz v5, :cond_8b

    const-string p2, "LinkedSplashAdReceiver, progress resume %s  soundSwitch %s"

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/u;->L()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/u;->a()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v1, v8, v3

    aput-object v7, v8, v2

    invoke-static {v0, p2, v8}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v6, :cond_7f

    invoke-virtual {v6, v5}, Lcom/huawei/openalliance/ad/inter/data/l;->Code(Lcom/huawei/openalliance/ad/inter/data/u;)V

    :cond_7f
    if-eqz v4, :cond_84

    invoke-interface {v4, v6}, Lcom/huawei/openalliance/ad/inter/listeners/m;->V(Lcom/huawei/openalliance/ad/inter/data/l;)V

    :cond_84
    invoke-static {p1}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/er;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/er;->V()V
    :try_end_8b
    .catchall {:try_start_6 .. :try_end_8b} :catchall_16

    :cond_8b
    return-void

    :goto_8c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "LinkedSplashAdReceiver error: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.c (com.huawei.openalliance.ad.views.PPSLinkedView$c)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/jm$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    return-void
.end method

.method private Code(I)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_16

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;J)J

    return-void

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ai(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_109

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ah(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    cmp-long v0, v2, v4

    if-lez v0, :cond_109

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D

    move-result-wide v2

    int-to-double v4, p1

    cmpl-double v0, v2, v4

    if-gez v0, :cond_4f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aa(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D

    move-result-wide v2

    cmpl-double v0, v2, v4

    if-gez v0, :cond_4f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ab(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D

    move-result-wide v2

    cmpl-double v0, v2, v4

    if-ltz v0, :cond_109

    :cond_4f
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aa(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ab(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 p1, 0x1

    aput-object v0, v4, p1

    aput-object v2, v4, v1

    const/4 p1, 0x3

    aput-object v3, v4, p1

    const-string p1, "PPSLinkedView"

    const-string v0, "limitDegree: %s X: %s Y: %s Z: %s"

    invoke-static {p1, v0, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Z(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->p(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/jm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jm;->V()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->o(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/hms/ads/jn;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jn;->V()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object p1

    if-eqz p1, :cond_d7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "*"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->F(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_d8

    :cond_d7
    const/4 p1, 0x0

    :goto_d8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/d;->a(Landroid/content/Context;)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code(Ljava/lang/Float;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    sget-object v1, Lcom/huawei/openalliance/ad/constant/w;->da:Ljava/lang/Integer;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->I(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code()Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/16 v0, 0x13

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)V

    :cond_109
    return-void
.end method


# virtual methods
.method public Code(FFF)V
    .registers 9

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    const/4 v0, 0x3

    aput-object p3, v3, v0

    const-string p3, "PPSLinkedView"

    const-string v0, "limitAcc: %s, xAcc: %s yAcc: %s zAcc: %s"

    invoke-static {p3, v0, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_32
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    cmpl-float p3, p3, v0

    if-ltz p3, :cond_59

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ad(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F

    move-result p3

    mul-float p3, p3, p1

    cmpg-float p3, p3, v1

    if-gtz p3, :cond_59

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ae(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;F)F

    goto :goto_7e

    :cond_59
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ac(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result p3

    int-to-float p3, p3

    cmpl-float p1, p1, p3

    if-ltz p1, :cond_7e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->af(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)F

    move-result p1

    mul-float p1, p1, p2

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_7e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ae(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;F)F

    :cond_7e
    :goto_7e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ag(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$c;->Code(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.d (com.huawei.openalliance.ad.views.PPSLinkedView$d)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/jn$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field private B:I

.field private C:I

.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

.field private I:Ljava/lang/Integer;

.field private S:I

.field private V:Ljava/lang/Integer;

.field private Z:Ljava/lang/Integer;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Lcom/huawei/openalliance/ad/views/PPSLinkedView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;-><init>(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    return-void
.end method


# virtual methods
.method public Code(DDD)V
    .registers 27

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    const/4 v10, 0x3

    new-array v11, v10, [Ljava/lang/Object;

    const/4 v12, 0x0

    aput-object v7, v11, v12

    const/4 v7, 0x1

    aput-object v8, v11, v7

    const/4 v8, 0x2

    aput-object v9, v11, v8

    const-string v9, "PPSLinkedView"

    const-string v13, "xDegree=%s, yDegree=%s, zDegree=%s"

    invoke-static {v9, v13, v11}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->V:Ljava/lang/Integer;

    if-nez v11, :cond_32

    double-to-int v11, v1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iput-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->V:Ljava/lang/Integer;

    :cond_32
    iget-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->I:Ljava/lang/Integer;

    if-nez v11, :cond_3d

    double-to-int v11, v3

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iput-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->I:Ljava/lang/Integer;

    :cond_3d
    iget-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Z:Ljava/lang/Integer;

    if-nez v11, :cond_48

    double-to-int v11, v5

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iput-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Z:Ljava/lang/Integer;

    :cond_48
    iget-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    iget v13, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->B:I

    int-to-double v13, v13

    sub-double v13, v1, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    const-wide v15, 0x4076800000000000L    # 360.0

    const-wide v17, 0x4066800000000000L    # 180.0

    cmpl-double v19, v13, v17

    iget-object v13, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->V:Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    int-to-double v13, v13

    sub-double v13, v1, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    if-lez v19, :cond_70

    sub-double v13, v15, v13

    :cond_70
    invoke-static {v11, v13, v14}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;D)D

    iget-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    iget v13, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->C:I

    int-to-double v13, v13

    sub-double v13, v3, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    cmpl-double v19, v13, v17

    if-lez v19, :cond_92

    iget-object v13, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->I:Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    int-to-double v13, v13

    sub-double v13, v3, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    sub-double v13, v15, v13

    goto :goto_9f

    :cond_92
    iget-object v13, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->V:Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    int-to-double v13, v13

    sub-double v13, v1, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    :goto_9f
    invoke-static {v11, v13, v14}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;D)D

    iget-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    iget v13, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->S:I

    int-to-double v13, v13

    sub-double v13, v5, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    cmpl-double v19, v13, v17

    if-lez v19, :cond_c1

    iget-object v13, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Z:Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    int-to-double v13, v13

    sub-double v13, v5, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    sub-double/2addr v15, v13

    :goto_bf
    move-wide v13, v15

    goto :goto_cf

    :cond_c1
    iget-object v13, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->V:Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    int-to-double v13, v13

    sub-double v13, v1, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v15

    goto :goto_bf

    :goto_cf
    invoke-static {v11, v13, v14}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->I(Lcom/huawei/openalliance/ad/views/PPSLinkedView;D)D

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v11

    if-eqz v11, :cond_103

    iget-object v11, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v11}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Y(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    iget-object v13, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v13}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->aa(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    iget-object v14, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v14}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->ab(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)D

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v11, v10, v12

    aput-object v13, v10, v7

    aput-object v14, v10, v8

    const-string v7, "diffX: %s diffY: %s diffZ: %s"

    invoke-static {v9, v7, v10}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_103
    double-to-int v1, v1

    iput v1, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->B:I

    double-to-int v1, v3

    iput v1, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->C:I

    double-to-int v1, v5

    iput v1, v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$d;->S:I

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.e (com.huawei.openalliance.ad.views.PPSLinkedView$e)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSLinkedView$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract Code(I)V
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.f (com.huawei.openalliance.ad.views.PPSLinkedView$f)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSLinkedView$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f"
.end annotation


# virtual methods
.method public abstract Code()V
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.g (com.huawei.openalliance.ad.views.PPSLinkedView$g)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSLinkedView$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "g"
.end annotation


# virtual methods
.method public abstract Code(I)V
.end method

###### Class com.huawei.openalliance.ad.views.PPSLinkedView.h (com.huawei.openalliance.ad.views.PPSLinkedView$h)
.class Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;
.super Landroid/os/CountDownTimer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "h"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;


# virtual methods
.method public onFinish()V
    .registers 5

    const-string v0, "PPSLinkedView"

    const-string v1, "CountDownTimer onFinish"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->V(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Integer;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;I)I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->u(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->v(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)Z

    move-result v0

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->S(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLinkedView$h;->Code:Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;Z)Z

    :cond_3d
    return-void
.end method

.method public onTick(J)V
    .registers 4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "PPSLinkedView"

    const-string v0, "onTick: %s"

    invoke-static {p1, v0, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
