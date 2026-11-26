###### Class com.huawei.openalliance.ad.views.SurfaceVideoView (com.huawei.openalliance.ad.views.SurfaceVideoView)
.class public Lcom/huawei/openalliance/ad/views/SurfaceVideoView;
.super Lcom/huawei/openalliance/ad/views/BaseGlVideoView;


# instance fields
.field private final q:I

.field private r:Landroid/view/SurfaceHolder$Callback;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->q:I

    new-instance v0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/SurfaceVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->r:Landroid/view/SurfaceHolder$Callback;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->V(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->q:I

    new-instance p2, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/SurfaceVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->r:Landroid/view/SurfaceHolder$Callback;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->V(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->q:I

    new-instance p2, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/SurfaceVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->r:Landroid/view/SurfaceHolder$Callback;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->V(Landroid/content/Context;)V

    return-void
.end method

.method private V(Landroid/content/Context;)V
    .registers 3

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_surfaceview_video:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_id_video_surface_view:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/SurfaceView;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->r:Landroid/view/SurfaceHolder$Callback;

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SurfaceVideoView"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->q:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.views.SurfaceVideoView.AnonymousClass1 (com.huawei.openalliance.ad.views.SurfaceVideoView$1)
.class Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/SurfaceVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/SurfaceVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/SurfaceVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/SurfaceVideoView;

    invoke-virtual {p1, p3, p4}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V(II)V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/SurfaceVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/SurfaceVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "surfaceCreated"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/SurfaceVideoView;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Landroid/view/Surface;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/SurfaceVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/SurfaceVideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->C()V

    return-void
.end method
