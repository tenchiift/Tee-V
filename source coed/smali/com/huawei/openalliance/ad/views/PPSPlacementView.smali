###### Class com.huawei.openalliance.ad.views.PPSPlacementView (com.huawei.openalliance.ad.views.PPSPlacementView)
.class public Lcom/huawei/openalliance/ad/views/PPSPlacementView;
.super Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Lcom/huawei/hms/ads/fl;
.implements Lcom/huawei/hms/ads/fn;
.implements Lcom/huawei/hms/ads/ft;
.implements Lcom/huawei/hms/ads/jz;
.implements Lcom/huawei/hms/ads/km;


# instance fields
.field private A:Z

.field protected Code:Lcom/huawei/hms/ads/ha;

.field private D:Lcom/huawei/hms/ads/fu;

.field private E:Z

.field private F:Lcom/huawei/hms/ads/ix;

.field private G:Z

.field private H:Z

.field protected I:Lcom/huawei/hms/ads/ha;

.field private J:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

.field private K:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private L:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/o;",
            ">;"
        }
    .end annotation
.end field

.field private M:Z

.field private N:J

.field private O:Lcom/huawei/hms/ads/fj;

.field private P:I

.field private Q:Z

.field private R:Landroid/media/AudioManager;

.field private S:Z

.field private T:Ljava/lang/Object;

.field private U:Lcom/huawei/openalliance/ad/constant/bn;

.field protected V:Lcom/huawei/hms/ads/ha;

.field private W:Lcom/huawei/hms/ads/fm;

.field private a:Lcom/huawei/openalliance/ad/inter/data/o;

.field private aa:Landroid/os/Handler;

.field private ab:Lcom/huawei/hms/ads/fn;

.field private ac:Landroid/view/View$OnClickListener;

.field private ad:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private b:Lcom/huawei/openalliance/ad/inter/data/o;

.field private c:I

.field private d:Lcom/huawei/openalliance/ad/views/PPSPlacementView$a;

.field private e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private f:Z

.field private g:Z

.field private h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

.field private i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

.field private j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

.field private k:Lcom/huawei/hms/ads/fg;

.field private l:Lcom/huawei/hms/ads/fl;

.field private m:Lcom/huawei/hms/ads/fh;

.field private n:Lcom/huawei/hms/ads/kf;

.field private o:Lcom/huawei/hms/ads/ke;

.field private p:[I

.field private q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

.field private r:Z

.field private s:Z

.field private t:I

.field private u:I

.field private v:Z

.field private w:Z

.field private x:I

.field private z:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->S:Z

    new-instance v0, Lcom/huawei/hms/ads/go;

    invoke-direct {v0}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    new-instance v0, Lcom/huawei/hms/ads/go;

    invoke-direct {v0}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    new-instance v0, Lcom/huawei/hms/ads/go;

    invoke-direct {v0}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k:Lcom/huawei/hms/ads/fg;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->l:Lcom/huawei/hms/ads/fl;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->m:Lcom/huawei/hms/ads/fh;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->o:Lcom/huawei/hms/ads/ke;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p:[I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    const/4 v2, -0x1

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->v:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->w:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->x:I

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->A:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->E:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->G:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->H:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->P:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Q:Z

    new-instance v0, Lcom/huawei/openalliance/ad/constant/bn;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/constant/bn;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->W:Lcom/huawei/hms/ads/fm;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->aa:Landroid/os/Handler;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ab:Lcom/huawei/hms/ads/fn;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ac:Landroid/view/View$OnClickListener;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ad:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->S:Z

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    new-instance p2, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k:Lcom/huawei/hms/ads/fg;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->l:Lcom/huawei/hms/ads/fl;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->m:Lcom/huawei/hms/ads/fh;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->o:Lcom/huawei/hms/ads/ke;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p:[I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->v:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->w:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->x:I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->A:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->E:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->G:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->H:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->P:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Q:Z

    new-instance p2, Lcom/huawei/openalliance/ad/constant/bn;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/constant/bn;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->W:Lcom/huawei/hms/ads/fm;

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-direct {p2, v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->aa:Landroid/os/Handler;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ab:Lcom/huawei/hms/ads/fn;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ac:Landroid/view/View$OnClickListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ad:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->S:Z

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    new-instance p2, Ljava/util/ArrayList;

    const/4 p3, 0x4

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g:Z

    const/4 p3, 0x0

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k:Lcom/huawei/hms/ads/fg;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->l:Lcom/huawei/hms/ads/fl;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->m:Lcom/huawei/hms/ads/fh;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->o:Lcom/huawei/hms/ads/ke;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p:[I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->v:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->w:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->x:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->A:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->E:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->G:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->H:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->P:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Q:Z

    new-instance p2, Lcom/huawei/openalliance/ad/constant/bn;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/constant/bn;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->W:Lcom/huawei/hms/ads/fm;

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p3

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-direct {p2, p3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->aa:Landroid/os/Handler;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ab:Lcom/huawei/hms/ads/fn;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ac:Landroid/view/View$OnClickListener;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ad:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->l()V

    return-void
.end method

.method private B(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    return p1
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/inter/data/o;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->A:Z

    return p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    return p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Landroid/widget/ImageView;)Landroid/widget/ImageView;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    return-object p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/constant/bn;)Lcom/huawei/hms/ads/ha;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/ha;->I()V

    new-instance p1, Lcom/huawei/hms/ads/go;

    invoke-direct {p1}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    return-object p1

    :cond_15
    sget-object v0, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/ha;->I()V

    new-instance p1, Lcom/huawei/hms/ads/go;

    invoke-direct {p1}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    return-object p1

    :cond_2a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/ha;->I()V

    new-instance p1, Lcom/huawei/hms/ads/go;

    invoke-direct {p1}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/inter/data/o;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    return-object p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;
    .registers 6

    const-string v0, "PPSPlacementView"

    if-nez p1, :cond_b

    const-string p1, "create media view with null ad"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "create media view for content:%s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/o;->V()Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string p1, "create video view"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;-><init>(Landroid/content/Context;)V

    return-object p1

    :cond_2f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/o;->I()Z

    move-result p1

    if-eqz p1, :cond_44

    const-string p1, "create image view"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/PlacementImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementImageView;-><init>(Landroid/content/Context;)V

    return-object p1

    :cond_44
    const-string p1, "return image view for default"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/PlacementImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementImageView;-><init>(Landroid/content/Context;)V

    return-object p1
.end method

.method private Code(I)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    if-eqz v0, :cond_e

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    if-ltz v0, :cond_e

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    :cond_e
    const/4 p1, -0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    return-void
.end method

.method private Code(J)V
    .registers 6

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->H:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->H:Z

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "PPSPlacementView"

    const-string v2, "timeout, submit: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->aa:Landroid/os/Handler;

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 3

    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setUseRatioInMatchParentMode(Z)V

    new-instance v0, Lcom/huawei/hms/ads/ik;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/ik;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/jz;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    new-instance v0, Lcom/huawei/hms/ads/fu;

    invoke-direct {v0, p0, p0}, Lcom/huawei/hms/ads/fu;-><init>(Landroid/view/View;Lcom/huawei/hms/ads/ft;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->R:Landroid/media/AudioManager;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->aj()Z

    move-result p1

    if-eqz p1, :cond_33

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v0, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    :goto_2f
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/constant/bn;->Code(Lcom/huawei/openalliance/ad/constant/bn$a;)V

    return-void

    :cond_33
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v0, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    goto :goto_2f
.end method

.method private Code(Lcom/huawei/hms/ads/ha;)V
    .registers 5

    if-eqz p1, :cond_3d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    if-eqz v0, :cond_3d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    if-eqz v0, :cond_3d

    const-string v0, "PPSPlacementView"

    const-string v1, "om start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->S()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/q;->d()J

    move-result-wide v1

    long-to-float v1, v1

    const-string v2, "y"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-interface {p1, v1, v0}, Lcom/huawei/hms/ads/hv;->Code(FZ)V

    :cond_3d
    return-void
.end method

.method private Code(Lcom/huawei/hms/ads/ha;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V
    .registers 6

    instance-of v0, p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    sget-object v1, Lcom/huawei/hms/ads/hy;->Z:Lcom/huawei/hms/ads/hy;

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Lcom/huawei/hms/ads/hz;->Code(FZLcom/huawei/hms/ads/hy;)Lcom/huawei/hms/ads/hz;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hz;)V

    check-cast p2, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PlacementVideoView;->Code(Lcom/huawei/hms/ads/ha;)V

    return-void

    :cond_15
    instance-of p2, p2, Lcom/huawei/openalliance/ad/views/PlacementImageView;

    if-eqz p2, :cond_1c

    invoke-interface {p1}, Lcom/huawei/hms/ads/hq;->L()V

    :cond_1c
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/constant/bn;Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V
    .registers 6

    instance-of v0, p2, Lcom/huawei/openalliance/ad/inter/data/o;

    if-eqz v0, :cond_1f

    check-cast p2, Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/constant/bn;)Lcom/huawei/hms/ads/ha;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {p1, v0, p2, p3, v1}, Lcom/huawei/hms/ads/ha;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/gk;Z)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Z(Lcom/huawei/hms/ads/ha;)V

    invoke-interface {p1}, Lcom/huawei/hms/ads/hl;->Z()V

    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/hms/ads/ha;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    :cond_1f
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(J)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/hms/ads/ha;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/hms/ads/ha;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->B(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I(Ljava/util/List;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V
    .registers 7

    const-string v0, "PPSPlacementView"

    if-nez p1, :cond_a

    const-string p1, "show ad with null media view"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u:I

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "showAd:%s"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    invoke-virtual {p1, v2, v1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(ZZ)V

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v1

    if-nez v1, :cond_38

    const-string v1, "view not visible, pause."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->pauseView()V

    :cond_38
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, 0x2

    mul-long v0, v0, v2

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(J)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Z)V
    .registers 8

    if-eqz p1, :cond_41

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->getPlacementAd()Lcom/huawei/openalliance/ad/inter/data/h;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_e
    move-object v0, v1

    :goto_f
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v2, v3, v0

    const-string v0, "PPSPlacementView"

    const-string v2, "unloadMediaView, contentId: %s, remove: %s"

    invoke-static {v0, v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S()V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->setPlacementAd(Lcom/huawei/openalliance/ad/inter/data/h;)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_41

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_41

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    if-eqz p2, :cond_41

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSPlacementView$19;

    invoke-direct {p2, p0, v0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$19;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Landroid/view/ViewParent;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_41
    return-void
.end method

.method private Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 9

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_4d

    :cond_7
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->b_()Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    move-result-object v1

    invoke-static {v1, p3}, Lcom/huawei/openalliance/ad/utils/c;->Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;Ljava/lang/Integer;)Z

    move-result v1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->Y()Z

    move-result v2

    if-eqz v2, :cond_1e

    if-eqz v1, :cond_4d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->U()Z

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_4d

    :cond_1e
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->N:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/huawei/hms/ads/ix;->Code(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->N:J

    invoke-interface {v2, v3, v4}, Lcom/huawei/hms/ads/ix;->Code(J)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v2, v3, v4, p1, p3}, Lcom/huawei/hms/ads/ix;->Code(JILjava/lang/Integer;)V

    const/4 p1, 0x1

    if-eqz v1, :cond_47

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/c;->Z(Z)V

    :cond_47
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->Y()Z

    move-result p2

    if-eqz p2, :cond_4e

    :cond_4d
    :goto_4d
    return-void

    :cond_4e
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/o;->B(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_61

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    :goto_5d
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I(Lcom/huawei/hms/ads/ha;)V

    return-void

    :cond_61
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_6e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    goto :goto_5d

    :cond_6e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    goto :goto_5d
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->E:Z

    return p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Lcom/huawei/openalliance/ad/inter/data/o;)Z
    .registers 4

    instance-of v0, p1, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    if-eqz v0, :cond_a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/o;->V()Z

    move-result v0

    if-nez v0, :cond_14

    :cond_a
    instance-of p1, p1, Lcom/huawei/openalliance/ad/views/PlacementImageView;

    if-eqz p1, :cond_16

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/o;->I()Z

    move-result p1

    if-eqz p1, :cond_16

    :cond_14
    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentContentId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/hms/ads/kf;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    return-object p0
.end method

.method private I(JI)V
    .registers 7

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    if-eqz v0, :cond_21

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f:Z

    if-nez v1, :cond_21

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-lez v2, :cond_21

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f:Z

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_21
    return-void
.end method

.method private I(Lcom/huawei/hms/ads/ha;)V
    .registers 2

    if-eqz p1, :cond_5

    invoke-interface {p1}, Lcom/huawei/hms/ads/hq;->D()V

    :cond_5
    return-void
.end method

.method private I(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/h;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_a8

    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_18
    if-ge v2, p1, :cond_66

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/inter/data/h;

    instance-of v4, v3, Lcom/huawei/openalliance/ad/inter/data/o;

    if-eqz v4, :cond_63

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/inter/data/h;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v4

    if-eqz v4, :cond_63

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/q;->c()I

    move-result v4

    if-eq v6, v4, :cond_5c

    if-eqz v5, :cond_44

    sget-object v4, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_44

    goto :goto_5c

    :cond_44
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "has no cache, discard "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PPSPlacementView"

    invoke-static {v4, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_63

    :cond_5c
    :goto_5c
    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    check-cast v3, Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_63
    :goto_63
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_66
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p:[I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_a8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    const/4 v0, 0x0

    :goto_7e
    if-ge v0, p1, :cond_a8

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/inter/data/o;

    if-eqz v2, :cond_96

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v2

    if-eqz v2, :cond_96

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/q;->d()J

    move-result-wide v2

    long-to-int v3, v2

    goto :goto_97

    :cond_96
    const/4 v3, 0x0

    :goto_97
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p:[I

    if-nez v0, :cond_9e

    aput v3, v2, v0

    goto :goto_a5

    :cond_9e
    add-int/lit8 v4, v0, -0x1

    aget v4, v2, v4

    add-int/2addr v3, v4

    aput v3, v2, v0

    :goto_a5
    add-int/lit8 v0, v0, 0x1

    goto :goto_7e

    :cond_a8
    :goto_a8
    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->M:Z

    return p1
.end method

.method private L()V
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->v:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->v:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ix;->V()V

    :cond_c
    return-void
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->M:Z

    return p0
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/inter/data/q;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentMediaFile()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Q:Z

    return p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->P:I

    return p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/inter/data/o;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->b:Lcom/huawei/openalliance/ad/inter/data/o;

    return-object p1
.end method

.method private V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;
    .registers 9

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "PPSPlacementView"

    const-string v5, "init media view for content:%s"

    invoke-static {v1, v5, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Lcom/huawei/openalliance/ad/inter/data/o;)Z

    move-result v3

    if-nez v3, :cond_20

    invoke-direct {p0, p1, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Z)V

    move-object p1, v0

    goto :goto_23

    :cond_20
    invoke-direct {p0, p1, v4}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Z)V

    :goto_23
    if-nez p1, :cond_2a

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object p1

    goto :goto_2b

    :cond_2a
    const/4 v2, 0x0

    :goto_2b
    if-eqz p1, :cond_76

    const-string v0, "meida view created"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/hms/ads/fn;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k:Lcom/huawei/hms/ads/fg;

    if-eqz v0, :cond_3c

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/hms/ads/fg;)V

    :cond_3c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->W:Lcom/huawei/hms/ads/fm;

    if-eqz v0, :cond_43

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/hms/ads/fm;)V

    :cond_43
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->l:Lcom/huawei/hms/ads/fl;

    if-eqz v0, :cond_4a

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/hms/ads/fl;)V

    :cond_4a
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/hms/ads/fl;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->m:Lcom/huawei/hms/ads/fh;

    if-eqz v0, :cond_54

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/hms/ads/fh;)V

    :cond_54
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ab:Lcom/huawei/hms/ads/fn;

    if-eqz v0, :cond_5b

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I(Lcom/huawei/hms/ads/fn;)V

    :cond_5b
    if-eqz v2, :cond_6b

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6b
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->setPlacementAd(Lcom/huawei/openalliance/ad/inter/data/h;)V

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->setAudioFocusType(I)V

    :cond_76
    return-object p1
.end method

.method private V(Lcom/huawei/hms/ads/ha;)V
    .registers 3

    if-eqz p1, :cond_7

    sget-object v0, Lcom/huawei/hms/ads/hw;->Code:Lcom/huawei/hms/ads/hw;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hw;)V

    :cond_7
    return-void
.end method

.method private V(Z)V
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_14

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h()V

    if-nez p1, :cond_14

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g()V

    :cond_14
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->E:Z

    return p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->G:Z

    return p1
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    return p0
.end method

.method private Z(Lcom/huawei/hms/ads/ha;)V
    .registers 6

    invoke-interface {p1}, Lcom/huawei/hms/ads/ha;->V()Lcom/huawei/hms/ads/hl;

    move-result-object p1

    if-eqz p1, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->K:Ljava/util/List;

    if-eqz v0, :cond_29

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->K:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    sget-object v2, Lcom/huawei/hms/ads/hk;->Z:Lcom/huawei/hms/ads/hk;

    const/4 v3, 0x0

    invoke-interface {p1, v1, v2, v3}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    goto :goto_16

    :cond_29
    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->S:Z

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    return-object p0
.end method

.method private a()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSPlacementView"

    const-string v3, "initPlacementView, singlePlayerInst: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/c;->t()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/huawei/hms/ads/fu;->V(JI)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/ix;->Code(Lcom/huawei/openalliance/ad/inter/data/o;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_55

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-direct {p0, v0, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->O:Lcom/huawei/hms/ads/fj;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->setMediaPlayerReleaseListener(Lcom/huawei/hms/ads/fj;)V

    new-instance v0, Lcom/huawei/openalliance/ad/constant/bn;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;-><init>(Lcom/huawei/openalliance/ad/constant/bn$a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    :goto_51
    invoke-direct {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/constant/bn;Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    return-void

    :cond_55
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    new-instance v0, Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;-><init>(Lcom/huawei/openalliance/ad/constant/bn$a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/constant/bn;Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->b:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    new-instance v0, Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->I:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;-><init>(Lcom/huawei/openalliance/ad/constant/bn$a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->b:Lcom/huawei/openalliance/ad/inter/data/o;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    goto :goto_51
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    return-object p0
.end method

.method private b()V
    .registers 5

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->N:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    invoke-interface {v1, v0}, Lcom/huawei/hms/ads/ix;->Code(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->N:J

    invoke-interface {v1, v2, v3}, Lcom/huawei/hms/ads/ix;->Code(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz v1, :cond_20

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->N:J

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(J)V

    :cond_20
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz v1, :cond_2e

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->N:J

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(J)V

    :cond_2e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz v1, :cond_3c

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->N:J

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(J)V

    :cond_3c
    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/inter/data/o;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getNextAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object p0

    return-object p0
.end method

.method private c()V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->S:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/p;->V()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->S:Z

    const-string v0, "PPSPlacementView"

    const-string v1, "onClick"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->J:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/ix;->Code(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->J:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    :goto_30
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/hms/ads/ha;)V

    goto :goto_44

    :cond_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_41

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    goto :goto_30

    :cond_41
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    goto :goto_30

    :goto_44
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->d:Lcom/huawei/openalliance/ad/views/PPSPlacementView$a;

    if-eqz v0, :cond_4b

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$a;->Code()V

    :cond_4b
    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$22;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$22;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    const-wide/16 v1, 0x1f4

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a()V

    return-void
.end method

.method private e()V
    .registers 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->e:Ljava/util/List;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->e()V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    return-object p0
.end method

.method private f()Z
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_d

    return v2

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    return-object p0
.end method

.method private g()V
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "load "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ad"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSPlacementView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getNextAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    if-eqz v0, :cond_7b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-nez v0, :cond_7b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_61

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getNextAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->b:Lcom/huawei/openalliance/ad/inter/data/o;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    new-instance v0, Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->I:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;-><init>(Lcom/huawei/openalliance/ad/constant/bn$a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->b:Lcom/huawei/openalliance/ad/inter/data/o;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    :goto_5d
    invoke-direct {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/constant/bn;Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    return-void

    :cond_61
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getNextAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    new-instance v0, Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;-><init>(Lcom/huawei/openalliance/ad/constant/bn$a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    goto :goto_5d

    :cond_7b
    return-void
.end method

.method private getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/o;

    return-object v0

    :cond_15
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCurrentAdDuration()J
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->d()J

    move-result-wide v0

    return-wide v0

    :cond_11
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private getCurrentContentId()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getCurrentMediaFile()Lcom/huawei/openalliance/ad/inter/data/q;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCurrentMediaState()Lcom/huawei/openalliance/ad/media/c;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->getMediaState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    return-object v0
.end method

.method private getCurrentPlayTime()I
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_7

    const/4 v0, 0x0

    return v0

    :cond_7
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p:[I

    sub-int/2addr v0, v1

    aget v0, v2, v0

    return v0
.end method

.method private getNextAd()Lcom/huawei/openalliance/ad/inter/data/o;
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L:Ljava/util/List;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/o;

    return-object v0

    :cond_19
    const/4 v0, 0x0

    return-object v0
.end method

.method private h()V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getNextAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    if-eqz v0, :cond_13

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v2

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->t()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/huawei/hms/ads/fu;->V(JI)V

    :cond_13
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    invoke-interface {v1, v0}, Lcom/huawei/hms/ads/ix;->Code(Lcom/huawei/openalliance/ad/inter/data/o;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    invoke-interface {v1}, Lcom/huawei/hms/ads/ix;->Z()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v2, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v1

    if-eqz v1, :cond_3f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    new-instance v1, Lcom/huawei/openalliance/ad/constant/bn;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/constant/bn;-><init>(Lcom/huawei/openalliance/ad/constant/bn$a;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0, v1, v0, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/constant/bn;Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    goto :goto_75

    :cond_3f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    const/4 v2, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_66

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->I:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->Code(Lcom/huawei/openalliance/ad/constant/bn$a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    :goto_62
    invoke-direct {p0, v0, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Z)V

    goto :goto_75

    :cond_66
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->Code(Lcom/huawei/openalliance/ad/constant/bn$a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    goto :goto_62

    :goto_75
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->b()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "show "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ad"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSPlacementView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->b()V

    return-void
.end method

.method private i()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->H:Z

    const-string v0, "PPSPlacementView"

    const-string v1, "timeout, cancel."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->aa:Landroid/os/Handler;

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->w:Z

    return p0
.end method

.method private j()V
    .registers 4

    const-string v0, "PPSPlacementView"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    if-nez v1, :cond_7

    return-void

    :cond_7
    :try_start_7
    const-string v1, "showLastFrame"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->A:Z

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xd

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    invoke-virtual {p0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2b
    .catchall {:try_start_7 .. :try_end_2b} :catchall_2c

    return-void

    :catchall_2c
    const-string v1, "showLastFrame error."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L()V

    return-void
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    return-object p0
.end method

.method private k()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$14;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$14;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private l()V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n()Z

    move-result v0

    const-string v1, "PPSPlacementView"

    if-nez v0, :cond_e

    const-string v0, "audio focus is not needed"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    :try_start_e
    const-string v0, "requestAudioFocus"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    const/4 v3, 0x2

    if-ge v0, v2, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->R:Landroid/media/AudioManager;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ad:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v4, 0x3

    invoke-virtual {v0, v2, v4, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    return-void

    :catch_23
    move-exception v0

    goto :goto_3e

    :cond_25
    new-instance v0, Landroid/media/AudioFocusRequest$Builder;

    new-instance v0, Landroid/media/AudioFocusRequest$Builder;

    invoke-direct {v0, v3}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ad:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v2}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->T:Ljava/lang/Object;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->R:Landroid/media/AudioManager;

    invoke-virtual {v2, v0}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I
    :try_end_3d
    .catch Ljava/lang/IllegalStateException; {:try_start_e .. :try_end_3d} :catch_50
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_3d} :catch_23

    return-void

    :goto_3e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "requestAudioFocus "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_4c
    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_53

    :catch_50
    const-string v0, "requestAudioFocus IllegalStateException"

    goto :goto_4c

    :goto_53
    return-void
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/hms/ads/ix;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    return-object p0
.end method

.method private m()V
    .registers 6

    const-string v0, "PPSPlacementView"

    const-string v1, "abandonAudioFocus "

    const/4 v2, 0x0

    :try_start_5
    const-string v3, "abandonAudioFocus"

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-ge v3, v4, :cond_1c

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->R:Landroid/media/AudioManager;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ad:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v3, v4}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    goto :goto_30

    :catchall_18
    move-exception v0

    goto :goto_4d

    :catch_1a
    move-exception v3

    goto :goto_35

    :cond_1c
    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->T:Ljava/lang/Object;

    invoke-static {v3}, Landroidx/transition/j;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->R:Landroid/media/AudioManager;

    invoke-static {v3}, La9/a;->c(Ljava/lang/Object;)Landroid/media/AudioFocusRequest;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    :cond_2d
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->T:Ljava/lang/Object;
    :try_end_30
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_30} :catch_49
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_30} :catch_1a
    .catchall {:try_start_5 .. :try_end_30} :catchall_18

    :goto_30
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Q:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->P:I

    return-void

    :goto_35
    :try_start_35
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_41
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_44
    .catchall {:try_start_35 .. :try_end_44} :catchall_18

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Q:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->P:I

    goto :goto_4c

    :catch_49
    :try_start_49
    const-string v1, "abandonAudioFocus IllegalStateException"
    :try_end_4b
    .catchall {:try_start_49 .. :try_end_4b} :catchall_18

    goto :goto_41

    :goto_4c
    return-void

    :goto_4d
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Q:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->P:I

    throw v0
.end method

.method private n()Z
    .registers 7

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->x:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const-string v1, "PPSPlacementView"

    const-string v5, "isNeedAudioFocus type: %s soundMute: %s"

    invoke-static {v1, v5, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->x:I

    if-nez v1, :cond_21

    return v0

    :cond_21
    if-ne v1, v2, :cond_24

    return v4

    :cond_24
    if-ne v1, v0, :cond_2b

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    if-eqz v1, :cond_2b

    return v4

    :cond_2b
    return v0
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c()V

    return-void
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    return p0
.end method

.method public static synthetic q(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->x:I

    return p0
.end method

.method public static synthetic r(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->m()V

    return-void
.end method

.method public static synthetic s(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)J
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAdDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic t(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i()V

    return-void
.end method

.method public static synthetic u(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Landroid/widget/ImageView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    return-object p0
.end method

.method public static synthetic v(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->P:I

    return p0
.end method

.method public static synthetic w(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Q:Z

    return p0
.end method


# virtual methods
.method public C()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code()V
    .registers 3

    const-string v0, "PPSPlacementView"

    const-string v1, "onMute"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    return-void
.end method

.method public Code(JI)V
    .registers 4

    iget p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u:I

    int-to-long p1, p1

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I(JI)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fl;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/hms/ads/fl;)V

    return-void

    :cond_b
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->l:Lcom/huawei/hms/ads/fl;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/ke;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->o:Lcom/huawei/hms/ads/ke;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/kf;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/fu;->Z()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/fu;->I()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    const-string p2, "PPSPlacementView"

    const-string v1, "onSegmentMediaStart, contentId: %s, url: %s"

    invoke-static {p2, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz p3, :cond_21

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p3, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_21
    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-eqz p3, :cond_30

    iget p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c:I

    if-nez p3, :cond_30

    const-string p3, "need notify media start."

    invoke-static {p2, p3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->E:Z

    :cond_30
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->o:Lcom/huawei/hms/ads/ke;

    if-eqz p1, :cond_48

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz p1, :cond_48

    const-string p1, "mediaChange callback."

    invoke-static {p2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->o:Lcom/huawei/hms/ads/ke;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->getPlacementAd()Lcom/huawei/openalliance/ad/inter/data/h;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/ke;->Code(Lcom/huawei/openalliance/ad/inter/data/h;)V

    :cond_48
    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 14

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentMediaState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object p3

    const-string v0, "PPSPlacementView"

    if-eqz p3, :cond_16

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->S:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {p3, v1}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result p3

    if-eqz p3, :cond_16

    const-string p1, "progress callback on nonPlaying state."

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_16
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentContentId()Ljava/lang/String;

    move-result-object p3

    if-eqz p1, :cond_24

    invoke-virtual {p1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_24

    goto/16 :goto_c6

    :cond_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAdDuration()J

    move-result-wide v5

    iget-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-nez p3, :cond_37

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    if-gez v1, :cond_37

    iput p4, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    iput-boolean v8, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    goto :goto_66

    :cond_37
    if-eqz p3, :cond_66

    iget p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    if-ltz p3, :cond_66

    sub-int p3, p4, p3

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u:I

    int-to-long v1, p3

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {p3}, Lcom/huawei/hms/ads/fu;->I()I

    move-result p3

    invoke-direct {p0, v1, v2, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I(JI)V

    iget p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u:I

    int-to-long v1, p3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAdDuration()J

    move-result-wide v3

    cmp-long p3, v1, v3

    if-ltz p3, :cond_58

    const/4 p3, 0x1

    goto :goto_59

    :cond_58
    const/4 p3, 0x0

    :goto_59
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    if-eqz v1, :cond_67

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    int-to-long v3, p4

    invoke-interface/range {v1 .. v6}, Lcom/huawei/hms/ads/ix;->Code(Landroid/content/Context;JJ)V

    goto :goto_67

    :cond_66
    :goto_66
    const/4 p3, 0x0

    :cond_67
    :goto_67
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-nez v1, :cond_71

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    if-nez v1, :cond_71

    if-lez p4, :cond_91

    :cond_71
    int-to-long v1, p4

    cmp-long v3, v1, v5

    if-lez v3, :cond_7d

    const-wide/16 v1, 0x0

    cmp-long v3, v5, v1

    if-lez v3, :cond_7d

    long-to-int p4, v5

    :cond_7d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentPlayTime()I

    move-result v1

    add-int/2addr v1, p4

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p:[I

    array-length v3, v2

    sub-int/2addr v3, v8

    aget v2, v2, v3

    div-int v2, v1, v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-eqz v3, :cond_91

    invoke-interface {v3, v2, v1}, Lcom/huawei/hms/ads/kf;->Code(II)V

    :cond_91
    if-lez p4, :cond_9a

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->A:Z

    if-nez v1, :cond_9a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k()V

    :cond_9a
    if-lez p4, :cond_b0

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->E:Z

    if-eqz v1, :cond_b0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-eqz v1, :cond_b0

    iput-boolean v7, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->E:Z

    iput-boolean v8, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->G:Z

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    invoke-interface {v1, v2}, Lcom/huawei/hms/ads/kf;->Code(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->l()V

    :cond_b0
    if-eqz p3, :cond_c6

    const-string p3, "time countdown finish, manual stop."

    invoke-static {v0, p3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S()V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ab:Lcom/huawei/hms/ads/fn;

    if-eqz p3, :cond_c3

    invoke-interface {p3, p1, p2, p4}, Lcom/huawei/hms/ads/fn;->Z(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_c3
    invoke-virtual {p0, p1, p2, p4}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Z(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_c6
    :goto_c6
    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;III)V
    .registers 11

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object v0, v1, v3

    const-string v0, "PPSPlacementView"

    const-string v4, "onSegmentMediaError, contentId: %s, url: %s"

    invoke-static {v0, v4, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentContentId()Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_2a

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2a

    new-array p1, v3, [Ljava/lang/Object;

    aput-object v1, p1, v2

    const-string p2, "onError, contentId not match, currentConentId: %s"

    invoke-static {v0, p2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "onSegmentMediaError:"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", playTime:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",errorCode:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",extra:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-eqz p1, :cond_7b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentPlayTime()I

    move-result p1

    add-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v1, v3, [Ljava/lang/Object;

    aput-object p2, v1, v2

    const-string p2, "mediaError callback, playedTime: %s"

    invoke-static {v0, p2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    invoke-interface {p2, p1, p4, p5}, Lcom/huawei/hms/ads/kf;->Code(III)V

    :cond_7b
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->G:Z

    if-nez p1, :cond_86

    const-string p1, "error before start callback."

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->E:Z

    :cond_86
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->c()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object p1

    if-eqz p1, :cond_a5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object p2

    if-eqz p2, :cond_a5

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p2, p4, p5, p1}, Lcom/huawei/hms/ads/ix;->Code(Ljava/lang/String;IILcom/huawei/openalliance/ad/inter/data/o;)V

    :cond_a5
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Z)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-eqz p2, :cond_d8

    if-eqz p1, :cond_d8

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p:[I

    array-length p1, p1

    if-lez p1, :cond_d8

    const-string p1, "last ad play error"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p:[I

    array-length p3, p2

    sub-int/2addr p3, v3

    aget p2, p2, p3

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/kf;->Z(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_d8

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz p1, :cond_d8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V()V

    :cond_d8
    return-void
.end method

.method public Code(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/h;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Ljava/util/List;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public D()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    return-void
.end method

.method public F()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->o:Lcom/huawei/hms/ads/ke;

    return-void
.end method

.method public I()V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->w:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g:Z

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->N:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v1

    const-string v2, "PPSPlacementView"

    const-string v3, "onViewPhysicalShowStart: %s"

    invoke-static {v2, v3, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v0

    if-eqz v0, :cond_29

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/o;->B(Z)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/c;->Z(Z)V

    :cond_29
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a:Lcom/huawei/openalliance/ad/inter/data/o;

    if-eqz v0, :cond_53

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    :goto_3f
    invoke-interface {v0}, Lcom/huawei/hms/ads/hq;->L()V

    return-void

    :cond_43
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    goto :goto_3f

    :cond_50
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    goto :goto_3f

    :cond_53
    return-void
.end method

.method public I(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const-string p2, "PPSPlacementView"

    const-string v4, "onSegmentMediaStop, contentId: %s, url: %s"

    invoke-static {p2, v4, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_23

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentContentId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(I)V

    :cond_23
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-eqz v1, :cond_49

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentContentId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_49

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentPlayTime()I

    move-result p1

    add-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p3, v0, v2

    const-string p3, "mediaStop callback, playedTime: %s"

    invoke-static {p2, p3, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    invoke-interface {p2, p1}, Lcom/huawei/hms/ads/kf;->I(I)V

    return-void

    :cond_49
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-nez p1, :cond_4f

    const/4 p1, 0x1

    goto :goto_50

    :cond_4f
    const/4 p1, 0x0

    :goto_50
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentContentId()Ljava/lang/String;

    move-result-object p3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v2

    aput-object p3, v0, v3

    const-string p1, "skip mediaStop callback, listener null ? %s, currentContentId: %s"

    invoke-static {p2, p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public S()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public V()V
    .registers 3

    const-string v0, "PPSPlacementView"

    const-string v1, "onUnmute"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r:Z

    return-void
.end method

.method public V(JI)V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g:Z

    if-nez v0, :cond_c

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/ix;->Code(JI)V

    :cond_c
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->w:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->v:Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fl;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V(Lcom/huawei/hms/ads/fl;)V

    return-void

    :cond_b
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->l:Lcom/huawei/hms/ads/fl;

    return-void
.end method

.method public V(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSegmentMediaPause:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "PPSPlacementView"

    invoke-static {v0, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_26

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentContentId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_26

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(I)V

    :cond_26
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-eqz p1, :cond_43

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentPlayTime()I

    move-result p1

    add-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, p3, v1

    const-string p2, "mediaPause callback, playedTime: %s"

    invoke-static {v0, p2, p3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    invoke-interface {p2, p1}, Lcom/huawei/hms/ads/kf;->V(I)V

    :cond_43
    return-void
.end method

.method public V(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_25

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_25

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    if-eqz v1, :cond_1f

    check-cast v0, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    :cond_1f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->ac:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d

    :cond_25
    :goto_25
    return-void
.end method

.method public Z(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 11

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentContentId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "PPSPlacementView"

    if-eqz p1, :cond_1d

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1d

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v3

    aput-object v0, p2, v2

    const-string p1, "onCompletion, %s not match current contentId: %s."

    invoke-static {v4, p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f()Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    instance-of v6, v5, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    if-eqz v6, :cond_32

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->getLastFrame()Landroid/widget/ImageView;

    move-result-object v5

    iput-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->z:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j()V

    :cond_32
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i()V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    aput-object p2, v1, v2

    const-string p1, "onSegmentMediaCompletion, contentId: %s, url: %s"

    invoke-static {v4, p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->c()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(I)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    if-eqz p1, :cond_82

    if-eqz v0, :cond_82

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentPlayTime()I

    move-result p1

    add-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p2, v0, v3

    const-string p2, "mediaCompletion callback, playedTime: %s"

    invoke-static {v4, p2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->n:Lcom/huawei/hms/ads/kf;

    invoke-interface {p2, p1}, Lcom/huawei/hms/ads/kf;->Z(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->U:Lcom/huawei/openalliance/ad/constant/bn;

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_82

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz p1, :cond_82

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V()V

    :cond_82
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F:Lcom/huawei/hms/ads/ix;

    if-eqz v0, :cond_8f

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    int-to-long v2, p3

    move-wide v4, v2

    invoke-interface/range {v0 .. v5}, Lcom/huawei/hms/ads/ix;->Code(Landroid/content/Context;JJ)V

    :cond_8f
    return-void
.end method

.method public a_()V
    .registers 2

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s:Z

    return-void
.end method

.method public destroyView()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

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

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->J:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    goto :goto_10

    :catchall_e
    move-exception v1

    goto :goto_19

    :cond_10
    :goto_10
    if-ne v0, v1, :cond_2d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->J:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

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

    const-string v1, "PPSPlacementView"

    const-string v2, "dispatchTouchEvent exception : %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2d
    :goto_2d
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public hideAdvertiserInfoDialog()V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "feedback_receive"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method public hideTransparencyDialog()V
    .registers 5

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "feedback_receive"

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method public isPlaying()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->F()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const-string v0, "PPSPlacementView"

    const-string v1, "onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->D()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/je;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/je;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/je;->V(Landroid/content/Context;)V

    return-void
.end method

.method public onClose()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSPlacementView"

    const-string v1, "onDetechedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->L()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D:Lcom/huawei/hms/ads/fu;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->a()V

    return-void
.end method

.method public pause()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$4;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public pauseView()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$10;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$10;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public resumeView()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$9;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$9;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->x:I

    return-void
.end method

.method public setMediaPlayerReleaseListener(Lcom/huawei/hms/ads/fj;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->O:Lcom/huawei/hms/ads/fj;

    return-void
.end method

.method public setOnPlacementAdClickListener(Lcom/huawei/openalliance/ad/views/PPSPlacementView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->d:Lcom/huawei/openalliance/ad/views/PPSPlacementView$a;

    return-void
.end method

.method public setOverlays(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->K:Ljava/util/List;

    return-void
.end method

.method public setSoundVolume(F)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;F)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showAdvertiserInfoDialog(Landroid/view/View;Z)V
    .registers 6

    const-string v0, "PPSPlacementView"

    if-nez p1, :cond_9

    const-string v1, "anchorView is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :try_start_9
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v1

    if-nez v1, :cond_17

    const-string p1, "adInfo is null"

    :goto_11
    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_15
    move-exception p1

    goto :goto_30

    :cond_17
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_28

    const-string p1, "advertiser Info is null"

    goto :goto_11

    :cond_28
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p1, v1, p2}, Lcom/huawei/openalliance/ad/activity/ComplianceActivity;->Code(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V
    :try_end_2f
    .catchall {:try_start_9 .. :try_end_2f} :catchall_15

    return-void

    :goto_30
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    const-string p1, "showAdvertiserInfoDialog has exception %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public showTransparencyDialog(Landroid/view/View;)V
    .registers 5

    const-string v0, "PPSPlacementView"

    if-nez p1, :cond_9

    const-string v1, "anchorView is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :try_start_9
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v1

    if-nez v1, :cond_17

    const-string p1, "adInfo is null"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_15
    move-exception p1

    goto :goto_23

    :cond_17
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-static {v2, p1, v1}, Lcom/huawei/hms/ads/ck;->Code(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    :try_end_22
    .catchall {:try_start_9 .. :try_end_22} :catchall_15

    return-void

    :goto_23
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "showTransparencyDialog has exception %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public showTransparencyDialog(Landroid/view/View;[I)V
    .registers 6

    const-string v0, "PPSPlacementView"

    if-nez p1, :cond_9

    const-string v1, "anchorView is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :try_start_9
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->getCurrentAd()Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v1

    if-nez v1, :cond_17

    const-string p1, "adInfo is null"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_15
    move-exception p1

    goto :goto_23

    :cond_17
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-static {v2, p1, p2, v1}, Lcom/huawei/hms/ads/ck;->Code(Landroid/content/Context;Landroid/view/View;[ILcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    :try_end_22
    .catchall {:try_start_9 .. :try_end_22} :catchall_15

    return-void

    :goto_23
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    const-string p1, "showTransparencyDialog has exception %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public stop()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$5;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSPlacementView$1)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 5

    const-string v0, "videoRenderStart"

    const-string v1, "PPSPlacementView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result v0

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/hms/ads/kf;

    move-result-object v0

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Z(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "onMediaStart callback, playTime: %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/hms/ads/kf;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Z(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/kf;->Code(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->B(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    :cond_4f
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass10 (com.huawei.openalliance.ad.views.PPSPlacementView$10)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$10;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSPlacementView"

    const-string v1, "pauseView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$10;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$10;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->pauseView()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$10;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$10;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    :cond_26
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass11 (com.huawei.openalliance.ad.views.PPSPlacementView$11)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSPlacementView"

    const-string v1, "destroyView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->destroyView()V

    :cond_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->t(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$11;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass12 (com.huawei.openalliance.ad.views.PPSPlacementView$12)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 8

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->C(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->S(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    const-string v1, ""

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object p1

    goto :goto_16

    :cond_15
    move-object p1, v1

    :goto_16
    const/4 v2, 0x0

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->d()J

    move-result-wide v3

    long-to-int v0, v3

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    aput-object p1, v4, v2

    const-string v2, "PPSPlacementView"

    const-string v5, "callback timeout: %s"

    invoke-static {v2, v5, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v4

    if-eqz v4, :cond_42

    const-string v4, "notify Error"

    invoke-static {v2, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$12;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v2, p1, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_42
    return v3
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass14 (com.huawei.openalliance.ad.views.PPSPlacementView$14)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$14;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$14;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "PPSPlacementView"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$14;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Landroid/widget/ImageView;

    move-result-object v1

    if-nez v1, :cond_b

    return-void

    :cond_b
    :try_start_b
    const-string v1, "hide last frame."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$14;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Landroid/widget/ImageView;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$14;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->u(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$14;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Landroid/widget/ImageView;)Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$14;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->C(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z
    :try_end_30
    .catchall {:try_start_b .. :try_end_30} :catchall_31

    return-void

    :catchall_31
    const-string v1, "hideLastFrame error."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass15 (com.huawei.openalliance.ad.views.PPSPlacementView$15)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic I:I

.field final synthetic V:Ljava/lang/String;

.field final synthetic Z:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;->Z:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;->Code:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;->V:Ljava/lang/String;

    iput p4, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;->Z:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;->Code:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;->V:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$15;->I:I

    const/4 v4, -0x1

    const/4 v5, -0x1

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Ljava/lang/String;Ljava/lang/String;III)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass16 (com.huawei.openalliance.ad.views.PPSPlacementView$16)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fn;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p1

    if-eqz p1, :cond_d

    const-string p1, "PPSPlacementView"

    const-string p2, "OM onSegmentMediaStart"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    if-eqz p1, :cond_7a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-lez p3, :cond_53

    if-eqz p1, :cond_35

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->f()V

    return-void

    :cond_35
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_4b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->f()V

    return-void

    :cond_4b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->f()V

    return-void

    :cond_53
    if-eqz p1, :cond_5d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/hms/ads/ha;)V

    return-void

    :cond_5d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_73

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/hms/ads/ha;)V

    return-void

    :cond_73
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/hms/ads/ha;)V

    :cond_7a
    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 5

    if-eqz p1, :cond_f

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_50

    :cond_f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result p1

    if-nez p1, :cond_50

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    if-eqz p1, :cond_50

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_38

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    :goto_33
    int-to-float p2, p3

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/hv;->Code(F)V

    return-void

    :cond_38
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_4b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    goto :goto_33

    :cond_4b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    goto :goto_33

    :cond_50
    :goto_50
    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;III)V
    .registers 6

    return-void
.end method

.method public I(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p2

    const-string p3, "PPSPlacementView"

    if-eqz p2, :cond_d

    const-string p2, "OM onSegmentMediaStop"

    invoke-static {p3, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    if-eqz p1, :cond_21

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_21

    const-string p1, "OM onSegmentMediaStop not equals"

    invoke-static {p3, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_21
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result p1

    if-nez p1, :cond_6c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    if-eqz p1, :cond_6c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_4f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->a()V

    return-void

    :cond_4f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_65

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->a()V

    return-void

    :cond_65
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->a()V

    :cond_6c
    return-void
.end method

.method public V(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p2

    if-eqz p2, :cond_d

    const-string p2, "PPSPlacementView"

    const-string p3, "OM onSegmentMediaPause"

    invoke-static {p2, p3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    if-eqz p1, :cond_1c

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1c

    goto :goto_54

    :cond_1c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    if-eqz p1, :cond_54

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    :goto_38
    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->e()V

    return-void

    :cond_3c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_4f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    goto :goto_38

    :cond_4f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    goto :goto_38

    :cond_54
    :goto_54
    return-void
.end method

.method public Z(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p2

    const-string p3, "PPSPlacementView"

    if-eqz p2, :cond_d

    const-string p2, "OM onSegmentMediaCompletion"

    invoke-static {p3, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    if-eqz p1, :cond_21

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->D(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_21

    const-string p1, "OM onSegmentMediaCompletion not equals"

    invoke-static {p3, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_21
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->L(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result p1

    if-nez p1, :cond_6c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/views/PlacementVideoView;

    if-eqz p1, :cond_6c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_4f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->a()V

    return-void

    :cond_4f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    if-eqz p1, :cond_65

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->a()V

    return-void

    :cond_65
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$16;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->a()V

    :cond_6c
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass17 (com.huawei.openalliance.ad.views.PPSPlacementView$17)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/util/List;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Ljava/util/List;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->Code:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "register:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->Code:Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_e

    const/4 v1, 0x0

    goto :goto_12

    :cond_e
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    :goto_12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSPlacementView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->Code:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Ljava/util/List;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->Code:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_8d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->b(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_3a

    goto :goto_8d

    :cond_3a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;I)I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->C(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/inter/data/o;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->c(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/inter/data/o;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/openalliance/ad/inter/data/o;)Lcom/huawei/openalliance/ad/inter/data/o;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->d(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->e(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_70

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    goto :goto_76

    :cond_70
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    :goto_76
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->h(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->i(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result v0

    if-eqz v0, :cond_8d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$17;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->j(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    :cond_8d
    :goto_8d
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass19 (com.huawei.openalliance.ad.views.PPSPlacementView$19)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$19;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/view/ViewParent;

.field final synthetic I:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/PlacementMediaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Landroid/view/ViewParent;Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$19;->I:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$19;->Code:Landroid/view/ViewParent;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$19;->V:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$19;->Code:Landroid/view/ViewParent;

    if-eqz v0, :cond_b

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$19;->V:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_b
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass2 (com.huawei.openalliance.ad.views.PPSPlacementView$2)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSPlacementView"

    const-string v1, "onClose"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->m(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/hms/ads/ix;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/ix;->Code()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    :goto_22
    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->d()V

    goto :goto_3e

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    goto :goto_22

    :cond_39
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    goto :goto_22

    :goto_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass21 (com.huawei.openalliance.ad.views.PPSPlacementView$21)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass21.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSPlacementView$21$1)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$21$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21$1;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$21;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->o(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass22 (com.huawei.openalliance.ad.views.PPSPlacementView$22)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$22;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$22;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$22;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Z(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass4 (com.huawei.openalliance.ad.views.PPSPlacementView$4)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSPlacementView"

    const-string v1, "pause"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C()V

    :cond_18
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass5 (com.huawei.openalliance.ad.views.PPSPlacementView$5)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSPlacementView"

    const-string v1, "stop"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S()V

    :cond_18
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass6 (com.huawei.openalliance.ad.views.PPSPlacementView$6)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "PPSPlacementView"

    const-string v1, "muteSound"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->B(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)I

    move-result v0

    if-ne v0, v1, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->r(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I()V

    const/4 v0, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x0

    :goto_2e
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v2

    if-eqz v2, :cond_40

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I()V

    const/4 v0, 0x1

    :cond_40
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v2

    if-eqz v2, :cond_52

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I()V

    goto :goto_53

    :cond_52
    move v1, v0

    :goto_53
    if-eqz v1, :cond_64

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->m(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/hms/ads/ix;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/ix;->Code(Z)V

    :cond_64
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass7 (com.huawei.openalliance.ad.views.PPSPlacementView$7)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:F

.field final synthetic V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;F)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->Code:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->Code:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSPlacementView"

    const-string v2, "set sound volume: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->Code:F

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->setSoundVolume(F)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->I:Lcom/huawei/hms/ads/ha;

    :goto_38
    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->Code:F

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/hv;->V(F)V

    return-void

    :cond_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->a(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/constant/bn;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result v0

    if-eqz v0, :cond_51

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code:Lcom/huawei/hms/ads/ha;

    goto :goto_38

    :cond_51
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$7;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V:Lcom/huawei/hms/ads/ha;

    goto :goto_38

    :cond_56
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass8 (com.huawei.openalliance.ad.views.PPSPlacementView$8)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "PPSPlacementView"

    const-string v1, "unmuteSound"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->B(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->q(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->B(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->g(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B()V

    const/4 v1, 0x1

    :cond_2d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->k(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B()V

    const/4 v1, 0x1

    :cond_3f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_51

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->f(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B()V

    goto :goto_52

    :cond_51
    move v2, v1

    :goto_52
    if-eqz v2, :cond_63

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->m(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/hms/ads/ix;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/ix;->Code(Z)V

    :cond_63
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.AnonymousClass9 (com.huawei.openalliance.ad.views.PPSPlacementView$9)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "PPSPlacementView"

    const-string v1, "resumeView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->resumeView()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(ZZ)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->s(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)J

    move-result-wide v1

    const-wide/16 v3, 0x2

    mul-long v1, v1, v3

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;J)V

    :cond_35
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.a (com.huawei.openalliance.ad.views.PPSPlacementView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSPlacementView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code()V
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.b (com.huawei.openalliance.ad.views.PPSPlacementView$b)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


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
            "Lcom/huawei/openalliance/ad/views/PPSPlacementView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->Code:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->I(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    return-void
.end method

.method private I(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 4

    const-string v0, "PPSPlacementView"

    const-string v1, "handleAudioFocusGain."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->w(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B()V

    :cond_1a
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleAudioFocusLossTransientCanDuck soundMuted: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSPlacementView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->p(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    if-eqz v0, :cond_2e

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->F(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I()V

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->S(Lcom/huawei/openalliance/ad/views/PPSPlacementView;Z)Z

    :cond_2e
    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSPlacementView.b.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSPlacementView$b$1)
.class Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSPlacementView;

    if-nez v0, :cond_f

    return-void

    :cond_f
    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;->Code:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->v(Lcom/huawei/openalliance/ad/views/PPSPlacementView;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const-string v2, "PPSPlacementView"

    const-string v5, "onAudioFocusChange %d previous: %d"

    invoke-static {v2, v5, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;->Code:I

    const/4 v4, -0x3

    if-eq v2, v4, :cond_49

    const/4 v4, -0x2

    if-eq v2, v4, :cond_43

    const/4 v4, -0x1

    if-eq v2, v4, :cond_43

    if-eq v2, v1, :cond_3d

    if-eq v2, v3, :cond_3d

    goto :goto_4e

    :cond_3d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->Code(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    goto :goto_4e

    :cond_43
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->V(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    goto :goto_4e

    :cond_49
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;->V:Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;->I(Lcom/huawei/openalliance/ad/views/PPSPlacementView$b;Lcom/huawei/openalliance/ad/views/PPSPlacementView;)V

    :goto_4e
    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSPlacementView$b$1;->Code:I

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/openalliance/ad/views/PPSPlacementView;I)I

    return-void
.end method
