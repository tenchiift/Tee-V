###### Class com.huawei.openalliance.ad.views.NativeVideoView (com.huawei.openalliance.ad.views.NativeVideoView)
.class public Lcom/huawei/openalliance/ad/views/NativeVideoView;
.super Lcom/huawei/openalliance/ad/views/NativeMediaView;

# interfaces
.implements Lcom/huawei/hms/ads/gk;
.implements Lcom/huawei/hms/ads/jt;
.implements Lcom/huawei/hms/ads/km;


# static fields
.field private static final S:Ljava/lang/String; = "NativeVideoView"


# instance fields
.field private D:Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

.field private F:Lcom/huawei/hms/ads/ha;

.field private L:Z

.field private a:Lcom/huawei/openalliance/ad/views/j;

.field private b:Lcom/huawei/hms/ads/is;

.field private c:Lcom/huawei/openalliance/ad/inter/data/u;

.field private d:Lcom/huawei/openalliance/ad/inter/data/k;

.field private e:Z

.field private f:I

.field private g:Z

.field private h:J

.field private i:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

.field private j:Lcom/huawei/openalliance/ad/views/VideoView;

.field private k:Lcom/huawei/hms/ads/jy;

.field private l:Lcom/huawei/hms/ads/nativead/MediaContent;

.field private m:J

.field private n:J

.field private o:Z

.field private p:Lcom/huawei/hms/ads/fw;

.field private final q:Lcom/huawei/hms/ads/fg;

.field private final r:Lcom/huawei/hms/ads/fk;

.field private final s:Lcom/huawei/hms/ads/fh;

.field private t:Lcom/huawei/hms/ads/fi;

.field private u:Lcom/huawei/hms/ads/fl;

.field private v:Lcom/huawei/openalliance/ad/views/j$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeMediaView;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/hms/ads/go;

    invoke-direct {v0}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->L:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->e:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->f:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->g:Z

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->q:Lcom/huawei/hms/ads/fg;

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->r:Lcom/huawei/hms/ads/fk;

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->s:Lcom/huawei/hms/ads/fh;

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativeVideoView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->t:Lcom/huawei/hms/ads/fi;

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->u:Lcom/huawei/hms/ads/fl;

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->v:Lcom/huawei/openalliance/ad/views/j$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->L:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->e:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->f:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->g:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->q:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->r:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->s:Lcom/huawei/hms/ads/fh;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->t:Lcom/huawei/hms/ads/fi;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->u:Lcom/huawei/hms/ads/fl;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->v:Lcom/huawei/openalliance/ad/views/j$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/NativeMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->L:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->e:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->f:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->g:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->q:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->r:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->s:Lcom/huawei/hms/ads/fh;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->t:Lcom/huawei/hms/ads/fi;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->u:Lcom/huawei/hms/ads/fl;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;-><init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->v:Lcom/huawei/openalliance/ad/views/j$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->i()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->n:J

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/fw;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->p:Lcom/huawei/hms/ads/fw;

    return-object p0
.end method

.method private Code(IZ)V
    .registers 14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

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
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->p:Lcom/huawei/hms/ads/fw;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fw;->I()V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->L:Z

    if-eqz v0, :cond_41

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->L:Z

    if-eqz p2, :cond_2e

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b:Lcom/huawei/hms/ads/is;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->m:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->n:J

    int-to-long v9, p1

    invoke-interface/range {v2 .. v10}, Lcom/huawei/hms/ads/jc;->Code(JJJJ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->a()V

    return-void

    :cond_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b:Lcom/huawei/hms/ads/is;

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->m:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->n:J

    int-to-long v7, p1

    invoke-interface/range {v0 .. v8}, Lcom/huawei/hms/ads/jc;->V(JJJJ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->e()V

    :cond_41
    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    new-instance v0, Lcom/huawei/hms/ads/if;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/if;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/jt;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b:Lcom/huawei/hms/ads/is;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_native_video_view:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_id_video_view:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/VideoView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_native_video_ctrl_panel:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->i:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setStandalone(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setScreenOnWhilePlaying(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/j;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->i:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-direct {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/j;-><init>(Lcom/huawei/openalliance/ad/views/VideoView;Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->v:Lcom/huawei/openalliance/ad/views/j$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/j;->Code(Lcom/huawei/openalliance/ad/views/j$a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->r:Lcom/huawei/hms/ads/fk;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fk;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->q:Lcom/huawei/hms/ads/fg;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fg;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->s:Lcom/huawei/hms/ads/fh;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fh;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->u:Lcom/huawei/hms/ads/fl;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fl;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->t:Lcom/huawei/hms/ads/fi;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fi;)V

    new-instance p1, Lcom/huawei/hms/ads/fw;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/hms/ads/fw;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->p:Lcom/huawei/hms/ads/fw;

    return-void
.end method

.method private Code(Lcom/huawei/hms/ads/nativead/MediaContent;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-interface {p1}, Lcom/huawei/hms/ads/nativead/MediaContent;->getImage()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->Code(Landroid/graphics/drawable/Drawable;)V

    invoke-interface {p1}, Lcom/huawei/hms/ads/nativead/MediaContent;->getAspectRatio()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1d

    invoke-interface {p1}, Lcom/huawei/hms/ads/nativead/MediaContent;->getAspectRatio()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    :cond_1d
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/k;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->B()I

    move-result v0

    if-lez v0, :cond_1c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->C()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->B()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    :cond_1c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b:Lcom/huawei/hms/ads/is;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/is;->Code(Lcom/huawei/openalliance/ad/inter/data/k;)V

    :cond_27
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/m;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/m;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    if-eqz p1, :cond_16

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->m()Z

    move-result p1

    sget-object v0, Lcom/huawei/hms/ads/hy;->Z:Lcom/huawei/hms/ads/hy;

    const/4 v1, 0x0

    invoke-static {v1, p1, v0}, Lcom/huawei/hms/ads/hz;->Code(FZLcom/huawei/hms/ads/hy;)Lcom/huawei/hms/ads/hz;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hz;)V

    :cond_16
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/u;)V
    .registers 5

    invoke-static {}, Lcom/huawei/hms/ads/eq;->Code()Lcom/huawei/hms/ads/ep;

    move-result-object v0

    if-eqz v0, :cond_25

    if-eqz p1, :cond_25

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ep;->Code()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(I)V

    sget-object p1, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "obtain progress from linked view "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->n()V

    :cond_25
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(IZ)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(ZI)V

    return-void
.end method

.method private Code(ZI)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D:Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView$a;->Code(ZI)V

    :cond_7
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->L:Z

    return p1
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j()V

    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->k()V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->L:Z

    return p0
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l()V

    return-void
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/NativeVideoView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->m:J

    return-wide v0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/NativeVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->m:J

    return-wide p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/ha;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/NativeVideoView;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(ZI)V

    return-void
.end method

.method private V(ZI)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D:Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView$a;->V(ZI)V

    :cond_7
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/NativeVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->o:Z

    return p1
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b:Lcom/huawei/hms/ads/is;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/views/j;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    return-object p0
.end method

.method public static synthetic a()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    return-object v0
.end method

.method private b()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    const-string v1, "setInnerListener"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->s:Lcom/huawei/hms/ads/fh;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fh;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->u:Lcom/huawei/hms/ads/fl;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fl;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->g()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->Z(Z)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->o:Z

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/views/NativeVideoView$a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D:Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    return-object p0
.end method

.method private c()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->aj()Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    move-result-object v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/jy;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->k:Lcom/huawei/hms/ads/jy;

    return-object p0
.end method

.method private d()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->aj()Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->aj()Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->getVideoConfiguration()Lcom/huawei/hms/ads/VideoConfiguration;

    move-result-object v0

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Lcom/huawei/hms/ads/VideoConfiguration;->isStartMuted()Z

    move-result v2

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Z)V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/VideoConfiguration;->getAudioFocusType()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->setAudioFocusType(I)V

    goto :goto_32

    :cond_2f
    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Z)V

    :cond_32
    :goto_32
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_cc

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/j;->Code(Lcom/huawei/openalliance/ad/views/VideoView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ap()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->f:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/j;->Code(Lcom/huawei/openalliance/ad/inter/data/u;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->g()Ljava/lang/Float;

    move-result-object v0

    if-nez v0, :cond_5b

    const v0, 0x3fe38e39

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    :cond_5b
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    iget v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->f:I

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/j;->B(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->g()Z

    move-result v2

    xor-int/2addr v2, v1

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/j;->Z(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->getContinuePlayTime()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/j;->V(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/j;->I(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/u;->f()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/j;->Z(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b:Lcom/huawei/hms/ads/is;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/is;->Code(Lcom/huawei/openalliance/ad/inter/data/u;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->Z()I

    move-result v0

    if-lez v0, :cond_bc

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/huawei/hms/ads/nativead/R$string;->hiad_consume_data_to_play_video:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/u;->Z()I

    move-result v4

    int-to-long v4, v4

    invoke-static {v3, v4, v5}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-virtual {v0, v2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c6

    :cond_bc
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/nativead/R$string;->hiad_consume_data_to_play_video_no_data_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_c6
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->i:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->setNonWifiAlertMsg(Ljava/lang/String;)V

    return-void

    :cond_cc
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/j;->B()V

    return-void
.end method

.method private e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    goto :goto_65

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    if-eqz v0, :cond_19

    invoke-interface {v0}, Lcom/huawei/hms/ads/nativead/MediaContent;->getImage()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    instance-of v1, v0, Lcom/huawei/hms/ads/bv;

    if-nez v1, :cond_19

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/hms/ads/nativead/MediaContent;)V

    return-void

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->Z()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_65

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_65

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/k;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->d:Lcom/huawei/openalliance/ad/inter/data/k;

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    if-eqz v0, :cond_60

    invoke-interface {v0}, Lcom/huawei/hms/ads/nativead/MediaContent;->getImage()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    instance-of v1, v0, Lcom/huawei/hms/ads/bv;

    if-eqz v1, :cond_5c

    check-cast v0, Lcom/huawei/hms/ads/bv;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->d:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/bv;->Code(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/hms/ads/nativead/MediaContent;)V

    return-void

    :cond_56
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->d:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/inter/data/k;)V

    return-void

    :cond_5c
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/hms/ads/nativead/MediaContent;)V

    return-void

    :cond_60
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->d:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/inter/data/k;)V

    :cond_65
    :goto_65
    return-void
.end method

.method private f()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->e:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->S(Z)V

    return-void
.end method

.method private g()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "y"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method private getContinuePlayTime()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->L()I

    move-result v0

    const/16 v2, 0x1388

    if-lt v0, v2, :cond_e

    return v0

    :cond_e
    return v1

    :cond_f
    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    const-string v2, "getContinuePlayTime other"

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method private getTAG()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private h()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->L()I

    move-result v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result v2

    if-lt v0, v2, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(I)V

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    const-string v2, "play progress bigger than video duration, skip autoPlay."

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->B()Ljava/lang/String;

    move-result-object v0

    const-string v1, "y"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method private i()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D:Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$a;->Code()V

    :cond_7
    return-void
.end method

.method private j()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D:Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$a;->Z()V

    :cond_7
    return-void
.end method

.method private k()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D:Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$a;->V()V

    :cond_7
    return-void
.end method

.method private l()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D:Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView$a;->I()V

    :cond_7
    return-void
.end method

.method private m()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/al;->Z(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    :cond_11
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->h()Z

    move-result v0

    if-nez v0, :cond_18

    return v1

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->f()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_22

    return v2

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->f()I

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/al;->I(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_35

    return v2

    :cond_35
    return v1
.end method

.method private n()V
    .registers 2

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/huawei/hms/ads/eq;->Code(Lcom/huawei/hms/ads/ep;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/er;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/er;->V()V

    return-void
.end method


# virtual methods
.method public B()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    const-string v1, "onViewShownBetweenFullAndPartial"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->C(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b()V

    return-void
.end method

.method public C()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b()V

    return-void
.end method

.method public Code()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->Code()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setNeedPauseOnSurfaceDestory(Z)V

    return-void
.end method

.method public Code(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b:Lcom/huawei/hms/ads/is;

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/jc;->Code(J)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/ha;Lcom/huawei/openalliance/ad/inter/data/m;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/k;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->d:Lcom/huawei/openalliance/ad/inter/data/k;

    if-eqz v0, :cond_2b

    if-eqz p1, :cond_2b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2b

    new-instance p1, Lcom/huawei/hms/ads/u;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->d:Lcom/huawei/openalliance/ad/inter/data/k;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/huawei/hms/ads/u;-><init>(Lcom/huawei/openalliance/ad/inter/data/k;Z)V

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/u;->Code(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Lcom/huawei/hms/ads/bv;

    invoke-direct {v0, p1}, Lcom/huawei/hms/ads/bv;-><init>(Lcom/huawei/hms/ads/Image;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/views/j;->Code(Landroid/graphics/drawable/Drawable;)V

    :cond_2b
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/u;Z)V
    .registers 8

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "onCheckVideoResult: %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_74

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz p2, :cond_74

    if-eqz p1, :cond_74

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_74

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->e:Z

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/views/j;->Code(Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V:Z

    if-eqz p2, :cond_74

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->getContinuePlayTime()I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/views/j;->V(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->h()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v4

    const-string v1, "onCheckVideoResult - full shown, autoPlay: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/views/j;->I(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->m()Z

    move-result p2

    if-eqz p2, :cond_74

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->h:J

    sub-long/2addr v0, v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->S()I

    move-result p1

    int-to-long p1, p1

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_6f

    move-wide p1, v0

    :cond_6f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/j;->Code(J)V

    :cond_74
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b:Lcom/huawei/hms/ads/is;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/jc;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public Code(Z)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "customToggleVideoMute, customMuteState is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_21

    if-eqz p1, :cond_1c

    const-string p1, "n"

    goto :goto_1e

    :cond_1c
    const-string p1, "y"

    :goto_1e
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/String;)V

    :cond_21
    return-void
.end method

.method public D()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->V(Z)V

    return-void
.end method

.method public F()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c()V

    return-void
.end method

.method public I()V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    const-string v1, "onViewPartialHidden"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->g:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->s:Lcom/huawei/hms/ads/fh;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Lcom/huawei/hms/ads/fh;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->u:Lcom/huawei/hms/ads/fl;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->V(Lcom/huawei/hms/ads/fl;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/j;->C(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/j;->I(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/j;->C()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/j;->S()V

    :cond_30
    return-void
.end method

.method public L()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/j;->D()V

    return-void
.end method

.method public S()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/j;->S()V

    return-void
.end method

.method public V()V
    .registers 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->h:J

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->C(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/inter/data/u;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b()V

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->e:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "onViewFullShown hashCheckSuccess: %s"

    invoke-static {v0, v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->e:Z

    if-eqz v2, :cond_5b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->h()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v4

    const-string v3, "onViewFullShown autoplay: %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/views/j;->I(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->getContinuePlayTime()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->V(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->m()Z

    move-result v0

    if-eqz v0, :cond_5b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->S()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/j;->Code(J)V

    :cond_5b
    return-void
.end method

.method public destroyView()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->destroyView()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    return-void
.end method

.method public getAspectRatio()F
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->g()Ljava/lang/Float;

    move-result-object v0

    if-nez v0, :cond_d

    return v1

    :cond_d
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public getAutoPlayAreaPercentageThresshold()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->c()I

    move-result v0

    return v0

    :cond_9
    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->getAutoPlayAreaPercentageThresshold()I

    move-result v0

    return v0
.end method

.method public getHiddenAreaPercentageThreshhold()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->d()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x64

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_10
    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->getHiddenAreaPercentageThreshhold()I

    move-result v0

    return v0
.end method

.method public getMediaContent()Lcom/huawei/hms/ads/nativead/MediaContent;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    return-object v0
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public getPreviewImageView()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->i:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->S()Landroid/widget/ImageView;

    move-result-object v0

    return-object v0
.end method

.method public getVideoView()Lcom/huawei/openalliance/ad/views/VideoView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    return-object v0
.end method

.method public onAttachedToWindow()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->onAttachedToWindow()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    return-void
.end method

.method public pauseView()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/j;->L()V

    return-void
.end method

.method public resumeView()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/j;->a()V

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    const-string v1, "resumeView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->C:Lcom/huawei/hms/ads/fx;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->onGlobalLayout()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setNeedPauseOnSurfaceDestory(Z)V

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAudioFocusType(I)V

    return-void
.end method

.method public setCoverClickListener(Landroid/view/View$OnClickListener;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/j;->Code(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setMediaContent(Lcom/huawei/hms/ads/nativead/MediaContent;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    return-void
.end method

.method public setNativeAd(Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setNativeAd "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_10

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v2

    goto :goto_12

    :cond_10
    const-string v2, "null"

    :goto_12
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    if-nez p1, :cond_21

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    :cond_21
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->j:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-ne v3, p1, :cond_41

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v3

    if-eqz v3, :cond_41

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v2

    if-eqz v2, :cond_41

    const-string p1, "setNativeAd - has the same ad"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_41
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->setNativeAd(Lcom/huawei/openalliance/ad/inter/data/g;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->f()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b:Lcom/huawei/hms/ads/is;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/is;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    const/4 v0, 0x1

    if-eqz p1, :cond_60

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->e()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->d()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/views/j;->C(Z)V

    goto :goto_69

    :cond_60
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/j;->Z(Z)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/u;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->l:Lcom/huawei/hms/ads/nativead/MediaContent;

    :goto_69
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->h()Z

    move-result p1

    if-eqz p1, :cond_77

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->g()Z

    move-result p1

    if-nez p1, :cond_77

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->o:Z

    :cond_77
    return-void
.end method

.method public setNotShowDataUsageAlert(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/j;->F(Z)V

    return-void
.end method

.method public setPpsNativeView(Lcom/huawei/hms/ads/jy;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->k:Lcom/huawei/hms/ads/jy;

    return-void
.end method

.method public setVideoEventListener(Lcom/huawei/openalliance/ad/views/NativeVideoView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D:Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeVideoView.AnonymousClass1 (com.huawei.openalliance.ad.views.NativeVideoView$1)
.class Lcom/huawei/openalliance/ad/views/NativeVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fg;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onBufferingStart"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fw;->V()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/ha;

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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->c()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeVideoView.AnonymousClass2 (com.huawei.openalliance.ad.views.NativeVideoView$2)
.class Lcom/huawei/openalliance/ad/views/NativeVideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(II)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->I(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    int-to-float p1, p1

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/hv;->Code(F)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object p1

    if-eqz p1, :cond_42

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    if-nez p1, :cond_26

    const-wide/16 v0, 0x0

    :goto_24
    move-wide v6, v0

    goto :goto_32

    :cond_26
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result p1

    int-to-long v0, p1

    goto :goto_24

    :goto_32
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object v2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    int-to-long v4, p2

    invoke-interface/range {v2 .. v7}, Lcom/huawei/hms/ads/jc;->Code(Landroid/content/Context;JJ)V

    :cond_42
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 10

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_19

    invoke-static {}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onMediaStart: %s"

    invoke-static {p1, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_19
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->I(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Z

    move-result p1

    if-eqz p1, :cond_22

    return-void

    :cond_22
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    int-to-long v1, p2

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->C(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object p1

    if-lez p2, :cond_50

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->f()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/jc;->V()V

    return-void

    :cond_50
    if-eqz p1, :cond_7f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    if-eqz p1, :cond_7f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->a()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object p2

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result v1

    int-to-float v1, v1

    const-string v2, "y"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v0

    invoke-interface {p2, v1, p1}, Lcom/huawei/hms/ads/hv;->Code(FZ)V

    :cond_7f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/jc;->Code()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fw;->B()J

    move-result-wide v1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fw;->Z()J

    move-result-wide v3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->S(Lcom/huawei/openalliance/ad/views/NativeVideoView;)J

    move-result-wide v5

    invoke-interface/range {v0 .. v6}, Lcom/huawei/hms/ads/jc;->Code(JJJ)V

    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->D(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->F(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 9

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->L(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object p1

    if-eqz p1, :cond_24

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    int-to-long v2, p2

    move-wide v4, v2

    invoke-interface/range {v0 .. v5}, Lcom/huawei/hms/ads/jc;->Code(Landroid/content/Context;JJ)V

    :cond_24
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeVideoView.AnonymousClass3 (com.huawei.openalliance.ad.views.NativeVideoView$3)
.class Lcom/huawei/openalliance/ad/views/NativeVideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    iget-boolean p2, p1, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I:Z

    if-nez p2, :cond_2a

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/al;->Z(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2a

    sget p1, Lcom/huawei/hms/ads/nativead/R$string;->hiad_network_error:I

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    const/16 p2, 0x11

    invoke-virtual {p1, p2, p3, p3}, Landroid/widget/Toast;->setGravity(III)V

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_2a
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeVideoView.AnonymousClass4 (com.huawei.openalliance.ad.views.NativeVideoView$4)
.class Lcom/huawei/openalliance/ad/views/NativeVideoView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fi;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/views/j;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/j;->I(I)V

    return-void
.end method

.method public V(I)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeVideoView.AnonymousClass5 (com.huawei.openalliance.ad.views.NativeVideoView$5)
.class Lcom/huawei/openalliance/ad/views/NativeVideoView$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onMute"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_48

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    const-string v2, "n"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->b(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Z

    move-result v0

    if-nez v0, :cond_38

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->I(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_38

    :cond_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/is;->Code(Z)V

    goto :goto_3e

    :cond_38
    :goto_38
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;Z)Z

    :goto_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/hv;->V(F)V

    :cond_48
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/views/j;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->B(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    move-result-object v0

    if-eqz v0, :cond_62

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/views/NativeVideoView$a;->Code(Z)V

    :cond_62
    return-void
.end method

.method public V()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onUnmute"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->B(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    const-string v2, "y"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/is;->Code(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/ha;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/hv;->V(F)V

    :cond_36
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/views/j;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->B(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    move-result-object v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$5;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->c(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/openalliance/ad/views/NativeVideoView$a;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/views/NativeVideoView$a;->Code(Z)V

    :cond_50
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeVideoView.AnonymousClass6 (com.huawei.openalliance.ad.views.NativeVideoView$6)
.class Lcom/huawei/openalliance/ad/views/NativeVideoView$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/j$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->d(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/jy;

    move-result-object v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->d(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/jy;

    move-result-object v0

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/jy;->Code(Ljava/lang/Integer;Z)V

    :cond_17
    return-void
.end method

.method public Code(Z)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->a()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "doRealPlay, auto:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fw;->Code()V

    return-void
.end method

.method public Code(ZI)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoView;ZI)V

    return-void
.end method

.method public V(ZI)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeVideoView$6;->Code:Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->V(Lcom/huawei/openalliance/ad/views/NativeVideoView;ZI)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeVideoView.a (com.huawei.openalliance.ad.views.NativeVideoView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/views/NativeVideoView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code()V
.end method

.method public abstract Code(Z)V
.end method

.method public abstract Code(ZI)V
.end method

.method public abstract I()V
.end method

.method public abstract V()V
.end method

.method public abstract V(ZI)V
.end method

.method public abstract Z()V
.end method
