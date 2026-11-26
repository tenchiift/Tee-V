###### Class com.huawei.openalliance.ad.ppskit.views.VideoView (com.huawei.openalliance.ad.ppskit.views.VideoView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/VideoView;
.super Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/huawei/openalliance/ad/ppskit/yp;


# static fields
.field private static final d:Ljava/lang/String; = "VideoView"


# instance fields
.field private A:Landroid/view/Surface;

.field private B:Landroid/graphics/SurfaceTexture;

.field private C:Z

.field private D:I

.field private E:Z

.field private F:Z

.field private G:Z

.field private H:Z

.field private I:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field private J:Lcom/huawei/openalliance/ad/ppskit/nk;

.field private K:Lcom/huawei/openalliance/ad/ppskit/nh;

.field private L:Lcom/huawei/openalliance/ad/ppskit/nm;

.field private M:Lcom/huawei/openalliance/ad/ppskit/ni;

.field private N:Lcom/huawei/openalliance/ad/ppskit/nl;

.field private O:Lcom/huawei/openalliance/ad/ppskit/nj;

.field private P:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;

.field private Q:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;

.field private R:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;

.field private S:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;

.field private T:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;

.field private U:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;

.field private V:Landroid/content/BroadcastReceiver;

.field protected a:I

.field protected b:I

.field protected c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

.field private e:Landroid/view/TextureView;

.field private f:Z

.field private g:Z

.field private h:Lcom/huawei/openalliance/ad/ppskit/mh;

.field private i:Lcom/huawei/openalliance/ad/ppskit/mh;

.field private j:Lcom/huawei/openalliance/ad/ppskit/mg;

.field private final k:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;",
            ">;"
        }
    .end annotation
.end field

.field private final l:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/nk;",
            ">;"
        }
    .end annotation
.end field

.field private final m:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/nh;",
            ">;"
        }
    .end annotation
.end field

.field private final n:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/nm;",
            ">;"
        }
    .end annotation
.end field

.field private final o:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/nl;",
            ">;"
        }
    .end annotation
.end field

.field private final p:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/ni;",
            ">;"
        }
    .end annotation
.end field

.field private final q:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/nj;",
            ">;"
        }
    .end annotation
.end field

.field private final r:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/nn;",
            ">;"
        }
    .end annotation
.end field

.field private s:Z

.field private t:Z

.field private u:Z

.field private v:Ljava/lang/String;

.field private w:[Ljava/lang/String;

.field private x:I

.field private y:Landroid/util/SparseBooleanArray;

.field private z:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$h;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->k:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->m:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->n:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->o:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->p:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->q:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->t:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->u:Z

    new-instance v2, Landroid/util/SparseBooleanArray;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->y:Landroid/util/SparseBooleanArray;

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->D:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->E:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->F:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->G:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->J:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->K:Lcom/huawei/openalliance/ad/ppskit/nh;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->L:Lcom/huawei/openalliance/ad/ppskit/nm;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->M:Lcom/huawei/openalliance/ad/ppskit/ni;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->N:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->O:Lcom/huawei/openalliance/ad/ppskit/nj;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->J:Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;-><init>(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->P:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->K:Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->Q:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->L:Lcom/huawei/openalliance/ad/ppskit/nm;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;-><init>(Lcom/huawei/openalliance/ad/ppskit/nm;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->R:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->M:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->S:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->N:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;-><init>(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->T:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->O:Lcom/huawei/openalliance/ad/ppskit/nj;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;-><init>(Lcom/huawei/openalliance/ad/ppskit/nj;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->U:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->V:Landroid/content/BroadcastReceiver;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->k:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->m:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->n:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->o:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->p:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->q:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->t:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->u:Z

    new-instance v1, Landroid/util/SparseBooleanArray;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->y:Landroid/util/SparseBooleanArray;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->D:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->E:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->F:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->G:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->J:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->K:Lcom/huawei/openalliance/ad/ppskit/nh;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->L:Lcom/huawei/openalliance/ad/ppskit/nm;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->M:Lcom/huawei/openalliance/ad/ppskit/ni;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->N:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->O:Lcom/huawei/openalliance/ad/ppskit/nj;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->J:Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;-><init>(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->P:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->K:Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->Q:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->L:Lcom/huawei/openalliance/ad/ppskit/nm;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;-><init>(Lcom/huawei/openalliance/ad/ppskit/nm;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->R:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->M:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->S:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->N:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;-><init>(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->T:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->O:Lcom/huawei/openalliance/ad/ppskit/nj;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;-><init>(Lcom/huawei/openalliance/ad/ppskit/nj;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->U:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->V:Landroid/content/BroadcastReceiver;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->k:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->m:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->n:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->o:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->p:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->q:Ljava/util/Set;

    new-instance p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->t:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->u:Z

    new-instance v0, Landroid/util/SparseBooleanArray;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->y:Landroid/util/SparseBooleanArray;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->D:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->E:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->F:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->G:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->J:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->K:Lcom/huawei/openalliance/ad/ppskit/nh;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->L:Lcom/huawei/openalliance/ad/ppskit/nm;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->M:Lcom/huawei/openalliance/ad/ppskit/ni;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->N:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->O:Lcom/huawei/openalliance/ad/ppskit/nj;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->J:Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;-><init>(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->P:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->K:Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->Q:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->L:Lcom/huawei/openalliance/ad/ppskit/nm;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;-><init>(Lcom/huawei/openalliance/ad/ppskit/nm;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->R:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->M:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->S:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->N:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;-><init>(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->T:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->O:Lcom/huawei/openalliance/ad/ppskit/nj;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;-><init>(Lcom/huawei/openalliance/ad/ppskit/nj;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->U:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->V:Landroid/content/BroadcastReceiver;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mh;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_b

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v1, "no agent to switch"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-eqz v1, :cond_30

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->P:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->Q:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->R:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/nm;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->S:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->T:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->U:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/nj;)V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Landroid/view/Surface;)V

    :cond_30
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->P:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->Q:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->R:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/nm;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->S:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->T:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->U:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/nj;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->H:Z

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    if-eqz v0, :cond_5a

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Landroid/view/Surface;)V

    :cond_5a
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    return-object v1
.end method

.method private a(III)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/nn;->a(Ljava/lang/String;III)V

    goto :goto_6

    :cond_1a
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 4

    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d00a5

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a09cf

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e:Landroid/view/TextureView;

    invoke-virtual {v0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mj;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/mj;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j:Lcom/huawei/openalliance/ad/ppskit/mg;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setMediaPlayerAgent(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->p:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ni;->a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c(I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c(II)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;III)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(III)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->u:Z

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->G:Z

    return p1
.end method

.method private b(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->m:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/nh;->a(I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private b(II)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->a(II)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->k()V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d(I)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(II)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Z)V

    return-void
.end method

.method private b(Z)V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "notifyNetworkConnectedOrChanged wifi: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->k:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;->b(Z)V

    goto :goto_1d

    :cond_2d
    return-void
.end method

.method private c(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/nn;->a(Ljava/lang/String;I)V

    goto :goto_6

    :cond_1a
    return-void
.end method

.method private c(II)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nn;->a(Ljava/lang/String;II)V

    goto :goto_6

    :cond_1a
    return-void
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x()V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e(I)V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    return-void
.end method

.method private d(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/nn;->b(Ljava/lang/String;I)V

    goto :goto_6

    :cond_1a
    return-void
.end method

.method private d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f(I)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->m()Z

    move-result p0

    return p0
.end method

.method private e(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/nn;->c(Ljava/lang/String;I)V

    goto :goto_6

    :cond_1a
    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r()V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(I)V

    return-void
.end method

.method private f(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/nn;->d(Ljava/lang/String;I)V

    goto :goto_6

    :cond_1a
    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s()V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->g(I)V

    return-void
.end method

.method private g(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->q:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nj;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/nj;->a(I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->o()V

    return-void
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h(I)V

    return-void
.end method

.method private getCurrentVideoUrl()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getVideoFileUrlArrayLength()I

    move-result v1

    if-ge v0, v1, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->w:[Ljava/lang/String;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    aget-object v0, v0, v1

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method private getNextPlayerAgent()Lcom/huawei/openalliance/ad/ppskit/mh;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-nez v0, :cond_12

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->m()V

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i:Lcom/huawei/openalliance/ad/ppskit/mh;

    return-object v0
.end method

.method private getNextVideoUrl()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getVideoFileUrlArrayLength()I

    move-result v1

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->w:[Ljava/lang/String;

    aget-object v0, v1, v0

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method private getVideoFileUrlArrayLength()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->w:[Ljava/lang/String;

    if-eqz v0, :cond_6

    array-length v0, v0

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private h(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->q:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nj;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/nj;->b(I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->u()V

    return-void
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->v()V

    return-void
.end method

.method public static synthetic j()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->t()V

    return-void
.end method

.method private k()V
    .registers 8

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getNextVideoUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_42

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    add-int/2addr v3, v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->y:Landroid/util/SparseBooleanArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-nez v4, :cond_32

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v5, v6, v1

    const-string v1, "prepare to set next player[%d]"

    invoke-static {v4, v1, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getNextPlayerAgent()Lcom/huawei/openalliance/ad/ppskit/mh;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->y:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, v3, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return-void

    :cond_32
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v1

    const-string v1, "player for url %d is already set"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_42
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v1

    const-string v1, "no next video url need to prepare, current: %d"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->E:Z

    return p0
.end method

.method private m()Z
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->y:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_56

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getNextVideoUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_56

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->v:Ljava/lang/String;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getNextPlayerAgent()Lcom/huawei/openalliance/ad/ppskit/mh;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mh;

    move-result-object v4

    iput-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/mh;->h()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_30

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Ljava/lang/String;)V

    :cond_30
    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->G:Z

    if-eqz v2, :cond_3a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->i()V

    goto :goto_3f

    :cond_3a
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->j()V

    :goto_3f
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->a()V

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v0, v4, v3

    const-string v0, "switch to next player [%d] and play"

    invoke-static {v2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    :cond_56
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v3

    const-string v2, "no next player to switch, current: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3
.end method

.method private n()V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v1, "resetVideoView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->n()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt v0, v1, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Landroid/view/Surface;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->l()V

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-eqz v0, :cond_27

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Landroid/view/Surface;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->l()V

    :cond_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    :cond_30
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    :cond_37
    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f:Z

    return-void
.end method

.method private o()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->n:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nm;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nm;->a()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private r()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->m:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nh;->a()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private s()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->m:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nh;->b()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private t()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v1, "notifyNetworkDisconnected"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->k:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;->l()V

    goto :goto_13

    :cond_23
    return-void
.end method

.method private u()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->o:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nl;->a()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private v()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->o:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nl;->b()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private w()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->z:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$h;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$h;->n()V

    :cond_7
    return-void
.end method

.method private x()V
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->u:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setKeepScreenOn(Z)V

    :cond_8
    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Z)V

    return-void
.end method

.method public a(F)V
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "unmute, volume: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(F)V

    return-void
.end method

.method public a(FFII)V
    .registers 14

    int-to-float p3, p3

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p3, p3, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p3, v1

    int-to-float p4, p4

    mul-float p4, p4, v0

    div-float/2addr p4, v1

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->D:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_56

    const/4 v3, 0x2

    if-eq v1, v3, :cond_15

    return-void

    :cond_15
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v4, "set video scale mode as fit with cropping"

    invoke-static {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    cmpg-float v4, p2, p1

    if-gez v4, :cond_25

    div-float/2addr p1, p2

    move v0, p1

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_26

    :cond_25
    div-float/2addr p2, p1

    :goto_26
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-static {p4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v7, v8

    aput-object v4, v7, v2

    aput-object v5, v7, v3

    const/4 p1, 0x3

    aput-object v6, v7, p1

    const-string p1, "calculateScaleMatrix scaleX: %s scaleY: %s pivotPointX: %s pivotPointY: %s"

    invoke-static {v1, p1, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {p1, v0, p2, p3, p4}, Landroid/graphics/Matrix;->setScale(FFFF)V

    :goto_50
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e:Landroid/view/TextureView;

    invoke-virtual {p2, p1}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    return-void

    :cond_56
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string p2, "set video scale mode as fit"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {p1, v0, v0, p3, p4}, Landroid/graphics/Matrix;->setScale(FFFF)V

    goto :goto_50
.end method

.method public a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(I)V

    return-void
.end method

.method public a(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(II)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nh;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->m:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ni;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->p:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nj;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->q:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nk;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nl;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->o:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nm;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->n:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nn;)V
    .registers 3

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->k:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Z)V
    .registers 9

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->t:Z

    if-eqz v0, :cond_c

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v0, "play action is not performed - view paused"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->g:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->v:Ljava/lang/String;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    const/4 v1, 0x1

    aput-object v2, v5, v1

    const/4 v2, 0x2

    aput-object v3, v5, v2

    const/4 v2, 0x3

    aput-object v4, v5, v2

    const-string v2, "play auto: %s surfaceAvailable: %s standalone: %s url: %s"

    invoke-static {v0, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->g:Z

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    if-eqz v0, :cond_45

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Landroid/view/Surface;)V

    :cond_45
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    if-eqz v0, :cond_4f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a()V

    return-void

    :cond_4f
    if-eqz p1, :cond_5b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j:Lcom/huawei/openalliance/ad/ppskit/mg;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->v:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-interface {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mg;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void

    :cond_5b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j:Lcom/huawei/openalliance/ad/ppskit/mg;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->v:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-interface {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mg;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void

    :cond_65
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->C:Z

    return-void
.end method

.method public b()V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "stop standalone "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f:Z

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->c()V

    return-void

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j:Lcom/huawei/openalliance/ad/ppskit/mg;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->v:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mg;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nh;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->m:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/ni;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->p:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nk;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nl;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->o:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nn;)V
    .registers 3

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->r:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->k:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public c()V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pause standalone "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f:Z

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->d()V

    return-void

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j:Lcom/huawei/openalliance/ad/ppskit/mg;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->v:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mg;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

.method public d()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->g()Z

    move-result v0

    return v0
.end method

.method public e()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v1, "mute"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->i()V

    return-void
.end method

.method public f()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v1, "unmute"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->j()V

    return-void
.end method

.method public g()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->o()V

    return-void
.end method

.method public getCurrentPosition()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->e()I

    move-result v0

    return v0
.end method

.method public getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->f()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    return-object v0
.end method

.method public getMediaPlayerAgent()Lcom/huawei/openalliance/ad/ppskit/mh;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    return-object v0
.end method

.method public getSurfaceBitmap()Landroid/graphics/Bitmap;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public h()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e:Landroid/view/TextureView;

    if-eqz v0, :cond_42

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_19

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e:Landroid/view/TextureView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_19
    new-instance v0, Landroid/view/TextureView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e:Landroid/view/TextureView;

    invoke-virtual {v0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xd

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e:Landroid/view/TextureView;

    invoke-virtual {p0, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    :cond_3e
    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    :cond_42
    return-void
.end method

.method public i()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b()V

    return-void
.end method

.method public l()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j:Lcom/huawei/openalliance/ad/ppskit/mg;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mg;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->k()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i:Lcom/huawei/openalliance/ad/ppskit/mh;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->k()V

    :cond_17
    return-void
.end method

.method public onAttachedToWindow()V
    .registers 4

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/view/View;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_10

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v1, "hardware acceleration is off"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/i;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->V:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    :try_start_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/i;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->V:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Landroid/content/BroadcastReceiver;)V
    :try_end_10
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_10} :catch_19
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_10} :catch_11

    goto :goto_1e

    :catch_11
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v1, "unregisterReceiver Exception"

    :goto_15
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1e

    :catch_19
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v1, "unregisterReceiver IllegalArgumentException"

    goto :goto_15

    :goto_1e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->n()V

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 7

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 p2, 0x1

    aput-object p3, v1, p2

    const-string p3, "onSurfaceTextureAvailable width: %d height: %d"

    invoke-static {v0, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->g:Z

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    if-eqz p2, :cond_22

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    if-eq p3, p1, :cond_4a

    :cond_22
    if-eqz p2, :cond_2e

    const-string p2, "release old surface when onSurfaceTextureAvailable"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    invoke-virtual {p2}, Landroid/view/Surface;->release()V

    :cond_2e
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    if-eqz p2, :cond_3c

    const-string p2, "release old SurfaceTexture when onSurfaceTextureAvailable"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    invoke-virtual {p2}, Landroid/graphics/SurfaceTexture;->release()V

    :cond_3c
    new-instance p2, Landroid/view/Surface;

    invoke-direct {p2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Landroid/view/Surface;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    :cond_4a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->I:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    if-nez p1, :cond_5c

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$i;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    invoke-direct {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$i;-><init>(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->I:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    :cond_5c
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f:Z

    if-eqz p1, :cond_65

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->C:Z

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Z)V

    :cond_65
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 4

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v0, "onSurfaceTextureDestroyed"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->g:Z

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->F:Z

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c()V

    :cond_11
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->w()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    const-string v0, "release old surface when onSurfaceTextureDestroyed"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->A:Landroid/view/Surface;

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_35

    const-string v0, "release old surfaceTexture when onSurfaceTextureDestroyed"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->release()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->B:Landroid/graphics/SurfaceTexture;

    :cond_35
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_1e

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    const-string p2, "onSurfaceTextureSizeChanged width: %d height: %d"

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1e
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$7;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    return-void
.end method

.method public p()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->t:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->o()V

    return-void
.end method

.method public q()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->t:Z

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(I)V

    return-void
.end method

.method public setAutoScaleResizeLayoutOnVideoSizeChange(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->E:Z

    return-void
.end method

.method public setCacheType(Ljava/lang/String;)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "setsetCacheType %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->e(Ljava/lang/String;)V

    return-void
.end method

.method public setDefaultDuration(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(I)V

    return-void
.end method

.method public setMediaPlayerAgent(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    if-nez p1, :cond_3

    goto :goto_f

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->m()V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mh;

    move-result-object p1

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->k()V

    :cond_f
    :goto_f
    return-void
.end method

.method public setMuteOnlyOnLostAudioFocus(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->H:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Z)V

    return-void
.end method

.method public setNeedPauseOnSurfaceDestory(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->F:Z

    return-void
.end method

.method public setPreferStartPlayTime(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(I)V

    return-void
.end method

.method public setScreenOnWhilePlaying(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->u:Z

    if-eqz p1, :cond_15

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object p1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result p1

    if-eqz p1, :cond_15

    const/4 p1, 0x1

    :goto_11
    invoke-virtual {p0, p1}, Landroid/view/View;->setKeepScreenOn(Z)V

    return-void

    :cond_15
    const/4 p1, 0x0

    goto :goto_11
.end method

.method public setStandalone(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->s:Z

    return-void
.end method

.method public setSurfaceListener(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$h;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->z:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$h;

    return-void
.end method

.method public setVideoFileUrl(Ljava/lang/String;)V
    .registers 2

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setVideoFileUrls([Ljava/lang/String;)V

    return-void
.end method

.method public setVideoFileUrls([Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_b

    array-length v1, p1

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    goto :goto_c

    :cond_b
    move-object p1, v0

    :goto_c
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->w:[Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->y:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->clear()V

    if-eqz p1, :cond_38

    array-length v2, p1

    if-lez v2, :cond_38

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    array-length v2, p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v1

    const-string v1, "setVideoFileUrls - size: %d"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->x:I

    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->v:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Ljava/lang/String;)V

    return-void

    :cond_38
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->v:Ljava/lang/String;

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v0, "setVideoFileUrls - url array is empty"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setVideoScaleMode(I)V
    .registers 4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_13

    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    goto :goto_13

    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Not supported video scale mode: "

    invoke-static {p1, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    :goto_13
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->D:I

    return-void
.end method

.method public setVolume(F)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d:Ljava/lang/String;

    const-string v1, "setVolume"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(F)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.VideoView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;II)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setKeepScreenOn(Z)V

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.VideoView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    return-void
.end method

.method public a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V

    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.VideoView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->g(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.VideoView$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ni;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;III)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.views.VideoView$5)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->h(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->i(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.views.VideoView$6)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nj;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V

    return-void
.end method

.method public b(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->g(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.views.VideoView$7)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    iget v2, v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a:I

    iget v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b:I

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->a(II)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.views.VideoView$8)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_31

    const-string p2, "connectivity"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/ConnectivityManager;

    if-eqz p2, :cond_31

    invoke-virtual {p2}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p2

    if-eqz p2, :cond_2c

    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p2

    if-eqz p2, :cond_2c

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Z)V

    return-void

    :cond_2c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    :cond_31
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.a (com.huawei.openalliance.ad.ppskit.views.VideoView$a)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/nh;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/nh;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nh;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/nh;->a()V

    :cond_d
    return-void
.end method

.method public a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nh;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/nh;->a(I)V

    :cond_d
    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nh;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/nh;->b()V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.b (com.huawei.openalliance.ad.ppskit.views.VideoView$b)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ni;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/ni;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ni;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/ni;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ni;->a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.c (com.huawei.openalliance.ad.ppskit.views.VideoView$c)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nj;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/nj;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/nj;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nj;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/nj;->a(I)V

    :cond_d
    return-void
.end method

.method public b(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$c;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nj;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/nj;->b(I)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.d (com.huawei.openalliance.ad.ppskit.views.VideoView$d)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/nk;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/nk;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->a(II)V

    :cond_d
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    :cond_d
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    :cond_d
    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    :cond_d
    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/nk;->d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.e (com.huawei.openalliance.ad.ppskit.views.VideoView$e)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/nl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/nl;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nl;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/nl;->a()V

    :cond_d
    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$e;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nl;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/nl;->b()V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.f (com.huawei.openalliance.ad.ppskit.views.VideoView$f)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f"
.end annotation


# virtual methods
.method public abstract b(Z)V
.end method

.method public abstract l()V
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.g (com.huawei.openalliance.ad.ppskit.views.VideoView$g)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/nm;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/nm;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$g;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nm;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/nm;->a()V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.h (com.huawei.openalliance.ad.ppskit.views.VideoView$h)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/VideoView$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "h"
.end annotation


# virtual methods
.method public abstract n()V
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.i (com.huawei.openalliance.ad.ppskit.views.VideoView$i)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "i"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/media/MediaPlayer$OnVideoSizeChangedListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$i;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$i;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2, p3}, Landroid/media/MediaPlayer$OnVideoSizeChangedListener;->onVideoSizeChanged(Landroid/media/MediaPlayer;II)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.j (com.huawei.openalliance.ad.ppskit.views.VideoView$j)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "j"
.end annotation


# instance fields
.field a:F

.field b:F

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->a:F

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->b:F

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/views/VideoView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    return-void
.end method


# virtual methods
.method public a(II)V
    .registers 15

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const-string v2, "video size changed - w: %d h: %d"

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_e0

    if-nez p2, :cond_20

    goto/16 :goto_e0

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iput p1, v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a:I

    iput p2, v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b:I

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p1, p1, v0

    int-to-float p2, p2

    div-float/2addr p1, p2

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->a:F

    sub-float p2, p1, p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    const/4 v4, 0x3

    if-eqz v2, :cond_5b

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->a:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    new-array v9, v4, [Ljava/lang/Object;

    aput-object v6, v9, v5

    aput-object v7, v9, v1

    aput-object v8, v9, v3

    const-string v6, "video ratio: %f oldRatio: %f diff: %f"

    invoke-static {v2, v6, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5b
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->a:F

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->k(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)Z

    move-result v2

    const v6, 0x3c23d70a    # 0.01f

    if-eqz v2, :cond_7b

    cmpl-float p2, p2, v6

    if-lez p2, :cond_e0

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void

    :cond_7b
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j()Ljava/lang/String;

    move-result-object v7

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v10, v3, [Ljava/lang/Object;

    aput-object v8, v10, v5

    aput-object v9, v10, v1

    const-string v8, "resizeVideo view width: %d height: %d"

    invoke-static {v7, v8, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v2, :cond_e0

    if-nez p2, :cond_a3

    goto :goto_e0

    :cond_a3
    int-to-float v7, p2

    mul-float v7, v7, v0

    int-to-float v0, v2

    div-float/2addr v7, v0

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->b:F

    sub-float v0, v7, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v8

    if-eqz v8, :cond_d5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->j()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    iget v10, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->b:F

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v9, v4, v5

    aput-object v10, v4, v1

    aput-object v11, v4, v3

    const-string v1, "view ratio: %f oldRatio: %f diff: %f"

    invoke-static {v8, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_d5
    iput v7, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->b:F

    cmpl-float v0, v0, v6

    if-lez v0, :cond_e0

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1, v7, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(FFII)V

    :cond_e0
    :goto_e0
    return-void
.end method

.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .registers 4

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j$1;

    invoke-direct {p1, p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;II)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.VideoView.j.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.VideoView$j$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;II)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j$1;->a:I

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j$1;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j$1;->c:Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j$1;->a:I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j$1;->b:I

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView$j;->a(II)V

    return-void
.end method
