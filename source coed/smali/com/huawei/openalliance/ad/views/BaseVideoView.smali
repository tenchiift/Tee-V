###### Class com.huawei.openalliance.ad.views.BaseVideoView (com.huawei.openalliance.ad.views.BaseVideoView)
.class public abstract Lcom/huawei/openalliance/ad/views/BaseVideoView;
.super Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/huawei/hms/ads/km;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/views/BaseVideoView$i;,
        Lcom/huawei/openalliance/ad/views/BaseVideoView$f;,
        Lcom/huawei/openalliance/ad/views/BaseVideoView$h;,
        Lcom/huawei/openalliance/ad/views/BaseVideoView$c;,
        Lcom/huawei/openalliance/ad/views/BaseVideoView$e;,
        Lcom/huawei/openalliance/ad/views/BaseVideoView$b;,
        Lcom/huawei/openalliance/ad/views/BaseVideoView$a;,
        Lcom/huawei/openalliance/ad/views/BaseVideoView$d;,
        Lcom/huawei/openalliance/ad/views/BaseVideoView$g;
    }
.end annotation


# static fields
.field private static final V:Ljava/lang/String; = "BaseVideoView"


# instance fields
.field private A:Z

.field private B:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

.field private final C:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/views/e;",
            ">;"
        }
    .end annotation
.end field

.field private Code:Lcom/huawei/hms/ads/fm;

.field private final D:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/hms/ads/fl;",
            ">;"
        }
    .end annotation
.end field

.field private E:Z

.field private final F:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/hms/ads/fg;",
            ">;"
        }
    .end annotation
.end field

.field private G:Z

.field private H:Z

.field private I:I

.field private J:Lcom/huawei/openalliance/ad/views/BaseVideoView$f;

.field private K:Ljava/lang/String;

.field private final L:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/hms/ads/fh;",
            ">;"
        }
    .end annotation
.end field

.field private M:Lcom/huawei/hms/ads/fk;

.field private N:Lcom/huawei/hms/ads/fg;

.field private O:Lcom/huawei/hms/ads/fh;

.field private P:Lcom/huawei/hms/ads/fl;

.field private Q:Lcom/huawei/hms/ads/fi;

.field private R:Lcom/huawei/openalliance/ad/views/BaseVideoView$d;

.field private final S:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/hms/ads/fk;",
            ">;"
        }
    .end annotation
.end field

.field private T:Lcom/huawei/openalliance/ad/views/BaseVideoView$a;

.field private U:Lcom/huawei/openalliance/ad/views/BaseVideoView$b;

.field private W:Lcom/huawei/openalliance/ad/views/BaseVideoView$e;

.field private final a:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/hms/ads/fi;",
            ">;"
        }
    .end annotation
.end field

.field private aa:Lcom/huawei/openalliance/ad/views/BaseVideoView$c;

.field private ab:Landroid/content/BroadcastReceiver;

.field protected b:Landroid/view/TextureView;

.field protected c:Z

.field protected d:Z

.field protected e:Lcom/huawei/openalliance/ad/media/b;

.field protected f:Lcom/huawei/openalliance/ad/media/b;

.field protected g:Landroid/view/Surface;

.field protected h:Landroid/graphics/SurfaceTexture;

.field protected i:Z

.field protected j:I

.field protected k:Z

.field protected l:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field protected m:I

.field protected n:I

.field protected o:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

.field private final p:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/hms/ads/fn;",
            ">;"
        }
    .end annotation
.end field

.field private final q:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/hms/ads/fn;",
            ">;"
        }
    .end annotation
.end field

.field private final r:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/hms/ads/fm;",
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

.field private z:Lcom/huawei/openalliance/ad/views/BaseVideoView$g;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code:Lcom/huawei/hms/ads/fm;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I:I

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->r:Ljava/util/Set;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->t:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->u:Z

    new-instance v2, Landroid/util/SparseBooleanArray;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->y:Landroid/util/SparseBooleanArray;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->A:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->j:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->E:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->k:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->G:Z

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$f;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code:Lcom/huawei/hms/ads/fm;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView$f;-><init>(Lcom/huawei/hms/ads/fm;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->J:Lcom/huawei/openalliance/ad/views/BaseVideoView$f;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->o:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->M:Lcom/huawei/hms/ads/fk;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->N:Lcom/huawei/hms/ads/fg;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->O:Lcom/huawei/hms/ads/fh;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->P:Lcom/huawei/hms/ads/fl;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$6;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Q:Lcom/huawei/hms/ads/fi;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->M:Lcom/huawei/hms/ads/fk;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;-><init>(Lcom/huawei/hms/ads/fk;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->R:Lcom/huawei/openalliance/ad/views/BaseVideoView$d;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->N:Lcom/huawei/hms/ads/fg;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;-><init>(Lcom/huawei/hms/ads/fg;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->T:Lcom/huawei/openalliance/ad/views/BaseVideoView$a;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->O:Lcom/huawei/hms/ads/fh;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView$b;-><init>(Lcom/huawei/hms/ads/fh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->U:Lcom/huawei/openalliance/ad/views/BaseVideoView$b;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$e;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->P:Lcom/huawei/hms/ads/fl;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView$e;-><init>(Lcom/huawei/hms/ads/fl;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->W:Lcom/huawei/openalliance/ad/views/BaseVideoView$e;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$c;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Q:Lcom/huawei/hms/ads/fi;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView$c;-><init>(Lcom/huawei/hms/ads/fi;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->aa:Lcom/huawei/openalliance/ad/views/BaseVideoView$c;

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseVideoView$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$8;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->ab:Landroid/content/BroadcastReceiver;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code:Lcom/huawei/hms/ads/fm;

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I:I

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->r:Ljava/util/Set;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->t:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->u:Z

    new-instance v1, Landroid/util/SparseBooleanArray;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->y:Landroid/util/SparseBooleanArray;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->A:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->j:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->E:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->k:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->G:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$f;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code:Lcom/huawei/hms/ads/fm;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$f;-><init>(Lcom/huawei/hms/ads/fm;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->J:Lcom/huawei/openalliance/ad/views/BaseVideoView$f;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->o:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->M:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->N:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->O:Lcom/huawei/hms/ads/fh;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->P:Lcom/huawei/hms/ads/fl;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$6;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Q:Lcom/huawei/hms/ads/fi;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->M:Lcom/huawei/hms/ads/fk;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;-><init>(Lcom/huawei/hms/ads/fk;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->R:Lcom/huawei/openalliance/ad/views/BaseVideoView$d;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->N:Lcom/huawei/hms/ads/fg;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;-><init>(Lcom/huawei/hms/ads/fg;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->T:Lcom/huawei/openalliance/ad/views/BaseVideoView$a;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$b;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->O:Lcom/huawei/hms/ads/fh;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$b;-><init>(Lcom/huawei/hms/ads/fh;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->U:Lcom/huawei/openalliance/ad/views/BaseVideoView$b;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$e;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->P:Lcom/huawei/hms/ads/fl;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$e;-><init>(Lcom/huawei/hms/ads/fl;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->W:Lcom/huawei/openalliance/ad/views/BaseVideoView$e;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$c;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Q:Lcom/huawei/hms/ads/fi;

    invoke-direct {p2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$c;-><init>(Lcom/huawei/hms/ads/fi;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->aa:Lcom/huawei/openalliance/ad/views/BaseVideoView$c;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$8;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$8;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->ab:Landroid/content/BroadcastReceiver;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code:Lcom/huawei/hms/ads/fm;

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I:I

    new-instance p3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C:Ljava/util/Set;

    new-instance p3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    new-instance p3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F:Ljava/util/Set;

    new-instance p3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D:Ljava/util/Set;

    new-instance p3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L:Ljava/util/Set;

    new-instance p3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a:Ljava/util/Set;

    new-instance p3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    new-instance p3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    new-instance p3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->r:Ljava/util/Set;

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->t:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->u:Z

    new-instance v0, Landroid/util/SparseBooleanArray;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->y:Landroid/util/SparseBooleanArray;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->A:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->j:I

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->E:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->k:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->G:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$f;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code:Lcom/huawei/hms/ads/fm;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/views/BaseVideoView$f;-><init>(Lcom/huawei/hms/ads/fm;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->J:Lcom/huawei/openalliance/ad/views/BaseVideoView$f;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->o:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->M:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->N:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->O:Lcom/huawei/hms/ads/fh;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->P:Lcom/huawei/hms/ads/fl;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$6;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Q:Lcom/huawei/hms/ads/fi;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->M:Lcom/huawei/hms/ads/fk;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;-><init>(Lcom/huawei/hms/ads/fk;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->R:Lcom/huawei/openalliance/ad/views/BaseVideoView$d;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->N:Lcom/huawei/hms/ads/fg;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;-><init>(Lcom/huawei/hms/ads/fg;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->T:Lcom/huawei/openalliance/ad/views/BaseVideoView$a;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$b;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->O:Lcom/huawei/hms/ads/fh;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/views/BaseVideoView$b;-><init>(Lcom/huawei/hms/ads/fh;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->U:Lcom/huawei/openalliance/ad/views/BaseVideoView$b;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$e;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->P:Lcom/huawei/hms/ads/fl;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/views/BaseVideoView$e;-><init>(Lcom/huawei/hms/ads/fl;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->W:Lcom/huawei/openalliance/ad/views/BaseVideoView$e;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$c;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Q:Lcom/huawei/hms/ads/fi;

    invoke-direct {p2, p3}, Lcom/huawei/openalliance/ad/views/BaseVideoView$c;-><init>(Lcom/huawei/hms/ads/fi;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->aa:Lcom/huawei/openalliance/ad/views/BaseVideoView$c;

    new-instance p2, Lcom/huawei/openalliance/ad/views/BaseVideoView$8;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$8;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->ab:Landroid/content/BroadcastReceiver;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Landroid/content/Context;)V

    return-void
.end method

.method private B(I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1}, Lcom/huawei/hms/ads/fn;->I(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_6

    :cond_1e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1}, Lcom/huawei/hms/ads/fn;->I(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_24

    :cond_3c
    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(I)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/BaseVideoView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C()Z

    move-result p0

    return p0
.end method

.method private C(I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1}, Lcom/huawei/hms/ads/fn;->Z(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_6

    :cond_1e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1}, Lcom/huawei/hms/ads/fn;->Z(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_24

    :cond_3c
    return-void
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->h()V

    return-void
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S(I)V

    return-void
.end method

.method private C()Z
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->y:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_56

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getNextVideoUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_56

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->v:Ljava/lang/String;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getNextPlayerAgent()Lcom/huawei/openalliance/ad/media/b;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/b;

    move-result-object v4

    iput-object v4, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->f:Lcom/huawei/openalliance/ad/media/b;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/media/b;->F()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_30

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v4, v2}, Lcom/huawei/openalliance/ad/media/b;->Z(Ljava/lang/String;)V

    :cond_30
    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->G:Z

    if-eqz v2, :cond_3a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/media/b;->D()V

    goto :goto_3f

    :cond_3a
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/media/b;->L()V

    :goto_3f
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/media/b;->V()V

    iput v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    sget-object v2, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v0, v4, v3

    const-string v0, "switch to next player [%d] and play"

    invoke-static {v2, v0, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    :cond_56
    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    iget v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v3

    const-string v2, "no next player to switch, current: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3
.end method

.method private Code()V
    .registers 8

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getNextVideoUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_42

    iget v3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    add-int/2addr v3, v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->y:Landroid/util/SparseBooleanArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-nez v4, :cond_32

    sget-object v4, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v5, v6, v1

    const-string v1, "prepare to set next player[%d]"

    invoke-static {v4, v1, v6}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getNextPlayerAgent()Lcom/huawei/openalliance/ad/media/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/media/b;->Z(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/media/b;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->y:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, v3, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return-void

    :cond_32
    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v1

    const-string v1, "player for url %d is already set"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_42
    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v1

    const-string v1, "no next video url need to prepare, current: %d"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private Code(II)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/hms/ads/fk;->Code(II)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private Code(III)V
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v4

    move v5, p1

    move v6, p2

    move v7, p3

    invoke-interface/range {v2 .. v7}, Lcom/huawei/hms/ads/fn;->Code(Ljava/lang/String;Ljava/lang/String;III)V

    goto :goto_6

    :cond_22
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/hms/ads/fk;->Code(Lcom/huawei/openalliance/ad/media/b;I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fh;

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/huawei/hms/ads/fh;->Code(Lcom/huawei/openalliance/ad/media/b;III)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->j()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I(I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(II)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;III)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(III)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/media/b;I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/media/b;III)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->G:Z

    return p1
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->m()V

    return-void
.end method

.method private F(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fi;

    invoke-interface {v1, p1}, Lcom/huawei/hms/ads/fi;->V(I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->l()V

    return-void
.end method

.method private I(I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1}, Lcom/huawei/hms/ads/fn;->Code(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_6

    :cond_1e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1}, Lcom/huawei/hms/ads/fn;->Code(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_24

    :cond_3c
    return-void
.end method

.method private I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/hms/ads/fk;->I(Lcom/huawei/openalliance/ad/media/b;I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code()V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->B(I)V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I(Lcom/huawei/openalliance/ad/media/b;I)V

    return-void
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->k()V

    return-void
.end method

.method private S(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fi;

    invoke-interface {v1, p1}, Lcom/huawei/hms/ads/fi;->Code(I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->i()V

    return-void
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F(I)V

    return-void
.end method

.method private V(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fg;

    invoke-interface {v1, p1}, Lcom/huawei/hms/ads/fg;->Code(I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private V(II)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1, p2}, Lcom/huawei/hms/ads/fn;->Code(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_6

    :cond_1e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1, p2}, Lcom/huawei/hms/ads/fn;->Code(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_24

    :cond_3c
    return-void
.end method

.method private V(Landroid/content/Context;)V
    .registers 3

    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->V()Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->B:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/media/b;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setMediaPlayerAgent(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/hms/ads/fk;->V(Lcom/huawei/openalliance/ad/media/b;I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Z(I)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/BaseVideoView;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(II)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Lcom/huawei/openalliance/ad/media/b;I)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/BaseVideoView;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Z)V

    return-void
.end method

.method private V(Z)V
    .registers 6

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "notifyNetworkConnectedOrChanged wifi: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/views/e;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/views/e;->Code(Z)V

    goto :goto_1d

    :cond_2d
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/BaseVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->u:Z

    return p0
.end method

.method private Z(I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1}, Lcom/huawei/hms/ads/fn;->V(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_6

    :cond_1e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getContentId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentVideoUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3, p1}, Lcom/huawei/hms/ads/fn;->V(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_24

    :cond_3c
    return-void
.end method

.method private Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fk;

    invoke-interface {v1, p1, p2}, Lcom/huawei/hms/ads/fk;->Z(Lcom/huawei/openalliance/ad/media/b;I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->n()V

    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C(I)V

    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Z(Lcom/huawei/openalliance/ad/media/b;I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/views/BaseVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->E:Z

    return p0
.end method

.method public static synthetic g()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    return-object v0
.end method

.method private getCurrentVideoUrl()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getVideoFileUrlArrayLength()I

    move-result v1

    if-ge v0, v1, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->w:[Ljava/lang/String;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    aget-object v0, v0, v1

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method private getNextPlayerAgent()Lcom/huawei/openalliance/ad/media/b;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->f:Lcom/huawei/openalliance/ad/media/b;

    if-nez v0, :cond_12

    new-instance v0, Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/media/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->f:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->c()V

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->f:Lcom/huawei/openalliance/ad/media/b;

    return-object v0
.end method

.method private getNextVideoUrl()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getVideoFileUrlArrayLength()I

    move-result v1

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->w:[Ljava/lang/String;

    aget-object v0, v1, v0

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method private getVideoFileUrlArrayLength()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->w:[Ljava/lang/String;

    if-eqz v0, :cond_6

    array-length v0, v0

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private h()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fg;

    invoke-interface {v1}, Lcom/huawei/hms/ads/fg;->Code()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private i()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fg;

    invoke-interface {v1}, Lcom/huawei/hms/ads/fg;->V()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private j()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->r:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fm;

    invoke-interface {v1}, Lcom/huawei/hms/ads/fm;->Code()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private k()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v1, "notifyNetworkDisconnected"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/views/e;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/views/e;->Z()V

    goto :goto_13

    :cond_23
    return-void
.end method

.method private l()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fl;

    invoke-interface {v1}, Lcom/huawei/hms/ads/fl;->Code()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private m()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fl;

    invoke-interface {v1}, Lcom/huawei/hms/ads/fl;->V()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private n()V
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->u:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setKeepScreenOn(Z)V

    :cond_8
    return-void
.end method


# virtual methods
.method public B()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b:Landroid/view/TextureView;

    if-eqz v0, :cond_37

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_19

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_19
    new-instance v0, Landroid/view/TextureView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b:Landroid/view/TextureView;

    invoke-virtual {v0, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b:Landroid/view/TextureView;

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_37
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/b;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_b

    sget-object p1, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v1, "no agent to switch"

    invoke-static {p1, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    if-eqz v1, :cond_30

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->R:Lcom/huawei/openalliance/ad/views/BaseVideoView$d;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/hms/ads/fk;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->T:Lcom/huawei/openalliance/ad/views/BaseVideoView$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/hms/ads/fg;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->U:Lcom/huawei/openalliance/ad/views/BaseVideoView$b;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/hms/ads/fh;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->W:Lcom/huawei/openalliance/ad/views/BaseVideoView$e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/hms/ads/fl;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->J:Lcom/huawei/openalliance/ad/views/BaseVideoView$f;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/b;->I(Lcom/huawei/hms/ads/fm;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->aa:Lcom/huawei/openalliance/ad/views/BaseVideoView$c;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/hms/ads/fi;)V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/view/Surface;)V

    :cond_30
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->R:Lcom/huawei/openalliance/ad/views/BaseVideoView$d;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/hms/ads/fk;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->T:Lcom/huawei/openalliance/ad/views/BaseVideoView$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/hms/ads/fg;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->U:Lcom/huawei/openalliance/ad/views/BaseVideoView$b;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/hms/ads/fh;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->W:Lcom/huawei/openalliance/ad/views/BaseVideoView$e;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/hms/ads/fl;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->J:Lcom/huawei/openalliance/ad/views/BaseVideoView$f;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/hms/ads/fm;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->aa:Lcom/huawei/openalliance/ad/views/BaseVideoView$c;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/hms/ads/fi;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->H:Z

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Z)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I:I

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Z(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g:Landroid/view/Surface;

    if-eqz v0, :cond_5f

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/view/Surface;)V

    :cond_5f
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    return-object v1
.end method

.method public Code(F)V
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "unmute, volume: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->V(F)V

    return-void
.end method

.method public Code(FFII)V
    .registers 14

    int-to-float p3, p3

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p3, p3, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p3, v1

    int-to-float p4, p4

    mul-float p4, p4, v0

    div-float/2addr p4, v1

    iget v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->j:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_56

    const/4 v3, 0x2

    if-eq v1, v3, :cond_15

    return-void

    :cond_15
    sget-object v1, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v4, "set video scale mode as fit with cropping"

    invoke-static {v1, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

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

    invoke-static {v1, p1, v7}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {p1, v0, p2, p3, p4}, Landroid/graphics/Matrix;->setScale(FFFF)V

    :goto_50
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b:Landroid/view/TextureView;

    invoke-virtual {p2, p1}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    return-void

    :cond_56
    sget-object p1, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string p2, "set video scale mode as fit"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {p1, v0, v0, p3, p4}, Landroid/graphics/Matrix;->setScale(FFFF)V

    goto :goto_50
.end method

.method public Code(I)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->Code(I)V

    return-void
.end method

.method public Code(Landroid/content/Context;)V
    .registers 2

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fg;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fh;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fi;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fj;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->I(Lcom/huawei/hms/ads/fj;)V

    :cond_7
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fk;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fl;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fm;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->r:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fn;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/views/e;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Z)V
    .registers 9
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->t:Z

    if-eqz v0, :cond_c

    sget-object p1, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v0, "play action is not performed - view paused"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->d:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->v:Ljava/lang/String;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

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

    invoke-static {v0, v2, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->d:Z

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g:Landroid/view/Surface;

    if-eqz v0, :cond_45

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/view/Surface;)V

    :cond_45
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    if-eqz v0, :cond_4f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/media/b;->V()V

    return-void

    :cond_4f
    if-eqz p1, :cond_5b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->B:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->v:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-interface {p1, v0, v1}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/media/b;)V

    return-void

    :cond_5b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->B:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->v:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-interface {p1, v0, v1}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->V(Ljava/lang/String;Lcom/huawei/openalliance/ad/media/b;)V

    return-void

    :cond_65
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->i:Z

    return-void
.end method

.method public D()V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "stop standalone "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c:Z

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->Code()V

    return-void

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->B:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->v:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->I(Ljava/lang/String;Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

.method public F()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Z)V

    return-void
.end method

.method public I(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/media/b;->V(II)V

    return-void
.end method

.method public I(Lcom/huawei/hms/ads/fn;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public L()V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pause standalone "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c:Z

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->Z()V

    return-void

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->B:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->v:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->Z(Ljava/lang/String;Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

.method public S()V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v1, "resetVideoView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->d()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt v0, v1, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/view/Surface;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->b()V

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->f:Lcom/huawei/openalliance/ad/media/b;

    if-eqz v0, :cond_27

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/view/Surface;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->f:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->b()V

    :cond_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g:Landroid/view/Surface;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g:Landroid/view/Surface;

    :cond_30
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->h:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    :cond_37
    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->h:Landroid/graphics/SurfaceTexture;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c:Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fg;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fh;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fi;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fk;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fl;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fm;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->r:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fn;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->p:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/views/e;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public Z(Lcom/huawei/hms/ads/fn;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->q:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->A:Z

    return v0
.end method

.method public a()Z
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->S()Z

    move-result v0

    return v0
.end method

.method public b()V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v1, "mute"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->D()V

    return-void
.end method

.method public c()V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v1, "unmute"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->L()V

    return-void
.end method

.method public d()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->z:Lcom/huawei/openalliance/ad/views/BaseVideoView$g;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$g;->I()V

    :cond_7
    return-void
.end method

.method public destroyView()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->l:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/b;->I(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->B:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;->Code(Lcom/huawei/openalliance/ad/media/b;)V

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->a()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->f:Lcom/huawei/openalliance/ad/media/b;

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->a()V

    :cond_1e
    return-void
.end method

.method public e()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->I()V

    return-void
.end method

.method public f()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->a()V

    :cond_7
    return-void
.end method

.method public getContentId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->K:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentPosition()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->B()I

    move-result v0

    return v0
.end method

.method public getCurrentState()Lcom/huawei/openalliance/ad/media/c;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->C()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    return-object v0
.end method

.method public getMediaPlayerAgent()Lcom/huawei/openalliance/ad/media/b;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    return-object v0
.end method

.method public getMediaState()Lcom/huawei/openalliance/ad/media/c;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->C()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    return-object v0
.end method

.method public getVideoHeight()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->n:I

    return v0
.end method

.method public getVideoWidth()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->m:I

    return v0
.end method

.method public onAttachedToWindow()V
    .registers 4

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/view/View;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_10

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v1, "hardware acceleration is off"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->ab:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    :try_start_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->ab:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/BroadcastReceiver;)V
    :try_end_10
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_10} :catch_19
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_10} :catch_11

    return-void

    :catch_11
    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v1, "unregisterReceiver Exception"

    :goto_15
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1e

    :catch_19
    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v1, "unregisterReceiver IllegalArgumentException"

    goto :goto_15

    :goto_1e
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 6

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p1

    if-eqz p1, :cond_1e

    sget-object p1, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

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

    invoke-static {p1, p2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1e
    new-instance p1, Lcom/huawei/openalliance/ad/views/BaseVideoView$7;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$7;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    return-void
.end method

.method public pauseView()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->t:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->e()V

    return-void
.end method

.method public resumeView()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->t:Z

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->Z(I)V

    return-void
.end method

.method public setAutoScaleResizeLayoutOnVideoSizeChange(Z)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->E:Z

    return-void
.end method

.method public setContentId(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->K:Ljava/lang/String;

    return-void
.end method

.method public setDefaultDuration(I)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->V(I)V

    return-void
.end method

.method public setMediaPlayerAgent(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    goto :goto_f

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/media/b;->c()V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/b;

    move-result-object p1

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/media/b;->a()V

    :cond_f
    :goto_f
    return-void
.end method

.method public setMediaPlayerReleaseListener(Lcom/huawei/hms/ads/fj;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/hms/ads/fj;)V

    :cond_7
    return-void
.end method

.method public setMuteOnlyOnLostAudioFocus(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->H:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->Code(Z)V

    return-void
.end method

.method public setNeedPauseOnSurfaceDestory(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->k:Z

    return-void
.end method

.method public setPreferStartPlayTime(I)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->I(I)V

    return-void
.end method

.method public setRemediate(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->A:Z

    return-void
.end method

.method public setScreenOnWhilePlaying(Z)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->u:Z

    if-eqz p1, :cond_15

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object p1

    sget-object v0, Lcom/huawei/openalliance/ad/media/e;->S:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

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

.method public setSoundVolume(F)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->Code(F)V

    return-void
.end method

.method public setStandalone(Z)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->s:Z

    return-void
.end method

.method public setSurfaceListener(Lcom/huawei/openalliance/ad/views/BaseVideoView$g;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->z:Lcom/huawei/openalliance/ad/views/BaseVideoView$g;

    return-void
.end method

.method public setVideoFileUrl(Ljava/lang/String;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setVideoFileUrls([Ljava/lang/String;)V

    return-void
.end method

.method public setVideoFileUrls([Ljava/lang/String;)V
    .registers 6
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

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
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->w:[Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->y:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2}, Landroid/util/SparseBooleanArray;->clear()V

    if-eqz p1, :cond_38

    array-length v2, p1

    if-lez v2, :cond_38

    sget-object v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    array-length v2, p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v1

    const-string v1, "setVideoFileUrls - size: %d"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->x:I

    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->v:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->Z(Ljava/lang/String;)V

    return-void

    :cond_38
    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->v:Ljava/lang/String;

    sget-object p1, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V:Ljava/lang/String;

    const-string v0, "setVideoFileUrls - url array is empty"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setVideoScaleMode(I)V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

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
    iput p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->j:I

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.AnonymousClass1 (com.huawei.openalliance.ad.views.BaseVideoView$1)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.AnonymousClass2 (com.huawei.openalliance.ad.views.BaseVideoView$2)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Lcom/huawei/openalliance/ad/views/BaseVideoView;II)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Lcom/huawei/openalliance/ad/views/BaseVideoView;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setKeepScreenOn(Z)V

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;I)V

    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Z(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->I(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;I)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Z(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;I)V

    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Z(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->B(Lcom/huawei/openalliance/ad/views/BaseVideoView;)Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Z(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Z(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.AnonymousClass3 (com.huawei.openalliance.ad.views.BaseVideoView$3)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fg;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    return-void
.end method

.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->B(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V

    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.AnonymousClass4 (com.huawei.openalliance.ad.views.BaseVideoView$4)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Z(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;III)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;Lcom/huawei/openalliance/ad/media/b;III)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.AnonymousClass5 (com.huawei.openalliance.ad.views.BaseVideoView$5)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->F(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    return-void
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseVideoView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.AnonymousClass6 (com.huawei.openalliance.ad.views.BaseVideoView$6)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fi;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->C(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V

    return-void
.end method

.method public V(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->S(Lcom/huawei/openalliance/ad/views/BaseVideoView;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.AnonymousClass7 (com.huawei.openalliance.ad.views.BaseVideoView$7)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$7;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$7;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->o:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    iget v2, v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->m:I

    iget v0, v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->n:I

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->Code(II)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.AnonymousClass8 (com.huawei.openalliance.ad.views.BaseVideoView$8)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$8;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$8;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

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

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/al;->I(Landroid/content/Context;)Z

    move-result p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$8;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Lcom/huawei/openalliance/ad/views/BaseVideoView;Z)V

    return-void

    :cond_2c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$8;->Code:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V

    :cond_31
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.a (com.huawei.openalliance.ad.views.BaseVideoView$a)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fg;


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
            "Lcom/huawei/hms/ads/fg;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fg;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fg;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/hms/ads/fg;->Code()V

    :cond_d
    return-void
.end method

.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fg;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fg;->Code(I)V

    :cond_d
    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fg;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/hms/ads/fg;->V()V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.b (com.huawei.openalliance.ad.views.BaseVideoView$b)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fh;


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
            "Lcom/huawei/hms/ads/fh;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fh;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$b;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fh;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/fh;->Code(Lcom/huawei/openalliance/ad/media/b;III)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.c (com.huawei.openalliance.ad.views.BaseVideoView$c)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fi;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/fi;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fi;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$c;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$c;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fi;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fi;->Code(I)V

    :cond_d
    return-void
.end method

.method public V(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$c;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fi;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fi;->V(I)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.d (com.huawei.openalliance.ad.views.BaseVideoView$d)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/fk;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fk;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public Code(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fk;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fk;->Code(II)V

    :cond_d
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onMediaStart %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fk;

    if-eqz v0, :cond_20

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fk;->Code(Lcom/huawei/openalliance/ad/media/b;I)V

    :cond_20
    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onMediaStop %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fk;

    if-eqz v0, :cond_20

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fk;->I(Lcom/huawei/openalliance/ad/media/b;I)V

    :cond_20
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onMediaPause %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fk;

    if-eqz v0, :cond_20

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fk;->V(Lcom/huawei/openalliance/ad/media/b;I)V

    :cond_20
    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onMediaCompletion %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$d;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fk;

    if-eqz v0, :cond_20

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fk;->Z(Lcom/huawei/openalliance/ad/media/b;I)V

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.e (com.huawei.openalliance.ad.views.BaseVideoView$e)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/fl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fl;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$e;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$e;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fl;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/hms/ads/fl;->Code()V

    :cond_d
    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$e;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fl;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/hms/ads/fl;->V()V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.f (com.huawei.openalliance.ad.views.BaseVideoView$f)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$f;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# instance fields
.field Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/fm;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fm;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$f;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$f;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/fm;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/huawei/hms/ads/fm;->Code()V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.g (com.huawei.openalliance.ad.views.BaseVideoView$g)
.class public interface abstract Lcom/huawei/openalliance/ad/views/BaseVideoView$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/openalliance/ad/views/BaseVideoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "g"
.end annotation


# virtual methods
.method public abstract I()V
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.h (com.huawei.openalliance.ad.views.BaseVideoView$h)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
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

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$h;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$h;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2, p3}, Landroid/media/MediaPlayer$OnVideoSizeChangedListener;->onVideoSizeChanged(Landroid/media/MediaPlayer;II)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.i (com.huawei.openalliance.ad.views.BaseVideoView$i)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "i"
.end annotation


# instance fields
.field Code:F

.field final synthetic I:Lcom/huawei/openalliance/ad/views/BaseVideoView;

.field V:F


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->Code:F

    iput p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->V:F

    return-void
.end method


# virtual methods
.method public Code(II)V
    .registers 15

    invoke-static {}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g()Ljava/lang/String;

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

    invoke-static {v0, v2, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_e0

    if-nez p2, :cond_20

    goto/16 :goto_e0

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    iput p1, v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->m:I

    iput p2, v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->n:I

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p1, p1, v0

    int-to-float p2, p2

    div-float/2addr p1, p2

    iget p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->Code:F

    sub-float p2, p1, p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v2

    const/4 v4, 0x3

    if-eqz v2, :cond_5b

    invoke-static {}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget v7, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->Code:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    new-array v9, v4, [Ljava/lang/Object;

    aput-object v6, v9, v5

    aput-object v7, v9, v1

    aput-object v8, v9, v3

    const-string v6, "video ratio: %f oldRatio: %f diff: %f"

    invoke-static {v2, v6, v9}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5b
    iput p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->Code:F

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a(Lcom/huawei/openalliance/ad/views/BaseVideoView;)Z

    move-result v2

    const v6, 0x3c23d70a    # 0.01f

    if-eqz v2, :cond_7b

    cmpl-float p2, p2, v6

    if-lez p2, :cond_e0

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void

    :cond_7b
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-static {}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g()Ljava/lang/String;

    move-result-object v7

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v10, v3, [Ljava/lang/Object;

    aput-object v8, v10, v5

    aput-object v9, v10, v1

    const-string v8, "resizeVideo view width: %d height: %d"

    invoke-static {v7, v8, v10}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v2, :cond_e0

    if-nez p2, :cond_a3

    goto :goto_e0

    :cond_a3
    int-to-float v7, p2

    mul-float v7, v7, v0

    int-to-float v0, v2

    div-float/2addr v7, v0

    iget v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->V:F

    sub-float v0, v7, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v8

    if-eqz v8, :cond_d5

    invoke-static {}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    iget v10, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->V:F

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v9, v4, v5

    aput-object v10, v4, v1

    aput-object v11, v4, v3

    const-string v1, "view ratio: %f oldRatio: %f diff: %f"

    invoke-static {v8, v1, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_d5
    iput v7, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->V:F

    cmpl-float v0, v0, v6

    if-lez v0, :cond_e0

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView;

    invoke-virtual {v0, p1, v7, p2, v2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(FFII)V

    :cond_e0
    :goto_e0
    return-void
.end method

.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .registers 4

    new-instance p1, Lcom/huawei/openalliance/ad/views/BaseVideoView$i$1;

    invoke-direct {p1, p0, p2, p3}, Lcom/huawei/openalliance/ad/views/BaseVideoView$i$1;-><init>(Lcom/huawei/openalliance/ad/views/BaseVideoView$i;II)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseVideoView.i.AnonymousClass1 (com.huawei.openalliance.ad.views.BaseVideoView$i$1)
.class Lcom/huawei/openalliance/ad/views/BaseVideoView$i$1;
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

.field final synthetic I:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

.field final synthetic V:I


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseVideoView$i;II)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i$1;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    iput p2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i$1;->Code:I

    iput p3, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i$1;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i$1;->I:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i$1;->Code:I

    iget v2, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView$i$1;->V:I

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->Code(II)V

    return-void
.end method
