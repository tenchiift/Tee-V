###### Class com.huawei.openalliance.ad.views.NativePureVideoView (com.huawei.openalliance.ad.views.NativePureVideoView)
.class public Lcom/huawei/openalliance/ad/views/NativePureVideoView;
.super Lcom/huawei/openalliance/ad/views/NativeMediaView;

# interfaces
.implements Lcom/huawei/hms/ads/jt;
.implements Lcom/huawei/hms/ads/km;


# static fields
.field private static final S:Ljava/lang/String; = "NativePureVideoView"


# instance fields
.field private D:Lcom/huawei/openalliance/ad/views/VideoView;

.field private F:Lcom/huawei/hms/ads/is;

.field private L:Landroid/widget/ImageView;

.field private a:Z

.field private b:Lcom/huawei/openalliance/ad/inter/data/u;

.field private c:Lcom/huawei/openalliance/ad/inter/data/k;

.field private d:Z

.field private e:J

.field private f:J

.field private g:Z

.field private h:Lcom/huawei/hms/ads/jy;

.field private i:Lcom/huawei/hms/ads/fw;

.field private j:Lcom/huawei/hms/ads/fg;

.field private k:Lcom/huawei/hms/ads/fk;

.field private l:Lcom/huawei/hms/ads/fh;

.field private m:Lcom/huawei/hms/ads/fl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeMediaView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->g:Z

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->j:Lcom/huawei/hms/ads/fg;

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->k:Lcom/huawei/hms/ads/fk;

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->l:Lcom/huawei/hms/ads/fh;

    new-instance v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->m:Lcom/huawei/hms/ads/fl;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->g:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativePureVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->j:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->k:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->l:Lcom/huawei/hms/ads/fh;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->m:Lcom/huawei/hms/ads/fl;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/NativeMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->g:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativePureVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->j:Lcom/huawei/hms/ads/fg;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->k:Lcom/huawei/hms/ads/fk;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->l:Lcom/huawei/hms/ads/fh;

    new-instance p2, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->m:Lcom/huawei/hms/ads/fl;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->e:J

    return-wide v0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->e()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->f:J

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/hms/ads/fw;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->i:Lcom/huawei/hms/ads/fw;

    return-object p0
.end method

.method private Code(IZ)V
    .registers 24

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->i:Lcom/huawei/hms/ads/fw;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/fw;->I()V

    iget-boolean v2, v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->g:Z

    if-eqz v2, :cond_33

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->g:Z

    if-eqz p2, :cond_21

    iget-object v3, v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->F:Lcom/huawei/hms/ads/is;

    iget-wide v4, v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->e:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->f:J

    int-to-long v10, v1

    invoke-interface/range {v3 .. v11}, Lcom/huawei/hms/ads/jc;->Code(JJJJ)V

    return-void

    :cond_21
    iget-object v12, v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->F:Lcom/huawei/hms/ads/is;

    iget-wide v13, v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->e:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    iget-wide v2, v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->f:J

    int-to-long v4, v1

    move-wide/from16 v17, v2

    move-wide/from16 v19, v4

    invoke-interface/range {v12 .. v20}, Lcom/huawei/hms/ads/jc;->V(JJJJ)V

    :cond_33
    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_native_pure_video_view:I

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    new-instance v0, Lcom/huawei/hms/ads/if;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/if;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/jt;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->F:Lcom/huawei/hms/ads/is;

    new-instance p1, Lcom/huawei/hms/ads/fw;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->getTAG()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/hms/ads/fw;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->i:Lcom/huawei/hms/ads/fw;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_id_video_view:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/VideoView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_iv_preview_video:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->L:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setScreenOnWhilePlaying(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->k:Lcom/huawei/hms/ads/fk;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fk;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->j:Lcom/huawei/hms/ads/fg;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fg;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->l:Lcom/huawei/hms/ads/fh;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fh;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->m:Lcom/huawei/hms/ads/fl;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fl;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(IZ)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->g:Z

    return p1
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->g:Z

    return p0
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/u;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/NativePureVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->e:J

    return-wide p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->f()V

    return-void
.end method

.method private V(Z)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "doRealPlay, auto:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->i:Lcom/huawei/hms/ads/fw;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fw;->Code()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Z)V

    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/hms/ads/is;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->F:Lcom/huawei/hms/ads/is;

    return-object p0
.end method

.method public static synthetic a()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S:Ljava/lang/String;

    return-object v0
.end method

.method private b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    goto :goto_57

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->Z()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_57

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_57

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/k;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/k;

    if-eqz v0, :cond_57

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->B(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S:Ljava/lang/String;

    const-string v1, "don\'t load preview image with http url"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->B()I

    move-result v0

    if-lez v0, :cond_50

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->C()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/k;->B()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    :cond_50
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->F:Lcom/huawei/hms/ads/is;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/is;->Code(Lcom/huawei/openalliance/ad/inter/data/k;)V

    :cond_57
    :goto_57
    return-void
.end method

.method private c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    goto :goto_2f

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->g()Ljava/lang/Float;

    move-result-object v0

    if-nez v0, :cond_1a

    const v0, 0x3fe38e39

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    :cond_1a
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setDefaultDuration(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->F:Lcom/huawei/hms/ads/is;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/is;->Code(Lcom/huawei/openalliance/ad/inter/data/u;)V

    :cond_2f
    :goto_2f
    return-void
.end method

.method private d()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->e()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->a:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->d:Z

    return-void
.end method

.method private e()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S:Ljava/lang/String;

    const-string v1, "showPreviewView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->L:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->L:Landroid/widget/ImageView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method private f()V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S:Ljava/lang/String;

    const-string v1, "hidePreviewView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->L:Landroid/widget/ImageView;

    const/16 v1, 0x8

    const/16 v2, 0x12c

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;III)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method private getTAG()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S:Ljava/lang/String;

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


# virtual methods
.method public Code(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->F:Lcom/huawei/hms/ads/is;

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/jc;->Code(J)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/k;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->c:Lcom/huawei/openalliance/ad/inter/data/k;

    if-eqz v0, :cond_19

    if-eqz p1, :cond_19

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->L:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_19
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/u;Z)V
    .registers 8

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "onCheckVideoHashResult sucess: %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_39

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz p2, :cond_39

    if-eqz p1, :cond_39

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_39

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->a:Z

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setVideoFileUrl(Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->d:Z

    if-eqz p1, :cond_39

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->V(Z)V

    :cond_39
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->F:Lcom/huawei/hms/ads/is;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/jc;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public S()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D()V

    return-void
.end method

.method public destroyView()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->destroyView()V

    return-void
.end method

.method public getCurrentState()Lcom/huawei/openalliance/ad/media/c;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    return-object v0
.end method

.method public getPreviewImageView()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->L:Landroid/widget/ImageView;

    return-object v0
.end method

.method public pauseView()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->pauseView()V

    return-void
.end method

.method public resumeView()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->resumeView()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setNeedPauseOnSurfaceDestory(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->C:Lcom/huawei/hms/ads/fx;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->onGlobalLayout()V

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setAudioFocusType(I)V

    return-void
.end method

.method public setNativeAd(Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-ne v1, p1, :cond_22

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_22

    sget-object p1, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S:Ljava/lang/String;

    const-string v0, "setNativeAd - has the same ad"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_22
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->setNativeAd(Lcom/huawei/openalliance/ad/inter/data/g;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->d()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->F:Lcom/huawei/hms/ads/is;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/is;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz p1, :cond_3a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->b()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->c()V

    return-void

    :cond_3a
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->b:Lcom/huawei/openalliance/ad/inter/data/u;

    return-void
.end method

.method public setPpsNativeView(Lcom/huawei/hms/ads/jy;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->h:Lcom/huawei/hms/ads/jy;

    return-void
.end method

.method public setPreferStartPlayTime(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setPreferStartPlayTime(I)V

    return-void
.end method

.method public setStandalone(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->D:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setStandalone(Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativePureVideoView.AnonymousClass1 (com.huawei.openalliance.ad.views.NativePureVideoView$1)
.class Lcom/huawei/openalliance/ad/views/NativePureVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fg;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onBufferingStart"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fw;->V()V

    return-void
.end method

.method public Code(I)V
    .registers 2

    return-void
.end method

.method public V()V
    .registers 1

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativePureVideoView.AnonymousClass2 (com.huawei.openalliance.ad.views.NativePureVideoView$2)
.class Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(II)V
    .registers 3

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 10

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_19

    invoke-static {}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->a()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onMediaStart: %s"

    invoke-static {p1, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_19
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->V(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->I(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Z

    move-result p1

    if-eqz p1, :cond_27

    return-void

    :cond_27
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    int-to-long v0, p2

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->V(Lcom/huawei/openalliance/ad/views/NativePureVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object p1

    if-lez p2, :cond_47

    invoke-interface {p1}, Lcom/huawei/hms/ads/jc;->V()V

    return-void

    :cond_47
    invoke-interface {p1}, Lcom/huawei/hms/ads/jc;->Code()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Z(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/hms/ads/is;

    move-result-object v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fw;->B()J

    move-result-wide v1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/hms/ads/fw;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fw;->Z()J

    move-result-wide v3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->B(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)J

    move-result-wide v5

    invoke-interface/range {v0 .. v6}, Lcom/huawei/hms/ads/jc;->Code(JJJ)V

    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->C(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;IZ)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;IZ)V

    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->C(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativePureVideoView.AnonymousClass3 (com.huawei.openalliance.ad.views.NativePureVideoView$3)
.class Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->C(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->Code(Lcom/huawei/openalliance/ad/views/NativePureVideoView;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativePureVideoView.AnonymousClass4 (com.huawei.openalliance.ad.views.NativePureVideoView$4)
.class Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    const-string v1, "n"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/String;)V

    :cond_13
    return-void
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativePureVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/NativePureVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativePureVideoView;->S(Lcom/huawei/openalliance/ad/views/NativePureVideoView;)Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    const-string v1, "y"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/String;)V

    :cond_13
    return-void
.end method
