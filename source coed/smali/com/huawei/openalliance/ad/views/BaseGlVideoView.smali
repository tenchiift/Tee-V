###### Class com.huawei.openalliance.ad.views.BaseGlVideoView (com.huawei.openalliance.ad.views.BaseGlVideoView)
.class public abstract Lcom/huawei/openalliance/ad/views/BaseGlVideoView;
.super Lcom/huawei/openalliance/ad/views/BaseVideoView;

# interfaces
.implements Lcom/huawei/hms/ads/kl;


# instance fields
.field protected B:I

.field protected C:I

.field protected final Code:Lcom/huawei/hms/ads/dz;

.field protected D:Ljava/lang/Integer;

.field protected F:Ljava/lang/Integer;

.field protected I:Lcom/huawei/hms/ads/ea;

.field protected volatile L:Ljava/lang/Float;

.field protected S:Lcom/huawei/openalliance/ad/views/d;

.field protected V:Lcom/huawei/hms/ads/dx;

.field protected volatile a:Z

.field private final q:Lcom/huawei/hms/ads/dy;

.field private r:[F

.field private volatile s:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;-><init>(Landroid/content/Context;)V

    new-instance p1, Lcom/huawei/hms/ads/dy;

    invoke-direct {p1}, Lcom/huawei/hms/ads/dy;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->q:Lcom/huawei/hms/ads/dy;

    new-instance v0, Lcom/huawei/hms/ads/dz;

    invoke-direct {v0, p1}, Lcom/huawei/hms/ads/dz;-><init>(Lcom/huawei/hms/ads/dy;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code:Lcom/huawei/hms/ads/dz;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->a:Z

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->r:[F

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->s:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseVideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Lcom/huawei/hms/ads/dy;

    invoke-direct {p1}, Lcom/huawei/hms/ads/dy;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->q:Lcom/huawei/hms/ads/dy;

    new-instance p2, Lcom/huawei/hms/ads/dz;

    invoke-direct {p2, p1}, Lcom/huawei/hms/ads/dz;-><init>(Lcom/huawei/hms/ads/dy;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code:Lcom/huawei/hms/ads/dz;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->a:Z

    const/16 p2, 0x10

    new-array p2, p2, [F

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->r:[F

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->s:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/BaseVideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Lcom/huawei/hms/ads/dy;

    invoke-direct {p1}, Lcom/huawei/hms/ads/dy;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->q:Lcom/huawei/hms/ads/dy;

    new-instance p2, Lcom/huawei/hms/ads/dz;

    invoke-direct {p2, p1}, Lcom/huawei/hms/ads/dz;-><init>(Lcom/huawei/hms/ads/dy;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code:Lcom/huawei/hms/ads/dz;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->a:Z

    const/16 p2, 0x10

    new-array p2, p2, [F

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->r:[F

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->s:Z

    return-void
.end method

.method private B(II)V
    .registers 6

    iput p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->B:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->C:I

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->L:Ljava/lang/Float;

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->L:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->B:I

    int-to-float v0, p2

    iget v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->C:I

    int-to-float v2, v1

    div-float/2addr v0, v2

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(FFII)V

    :cond_1b
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->h()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Z(II)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;Landroid/view/Surface;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V(Landroid/view/Surface;)V

    return-void
.end method

.method private V(Landroid/view/Surface;)V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onSurfaceAvailable"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->d:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->S:Lcom/huawei/openalliance/ad/views/d;

    if-eqz v1, :cond_a0

    if-eqz p1, :cond_a0

    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-eqz v1, :cond_a0

    :try_start_18
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->S:Lcom/huawei/openalliance/ad/views/d;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/d;->V()V

    new-instance v1, Lcom/huawei/hms/ads/dx;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->S:Lcom/huawei/openalliance/ad/views/d;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/views/d;->S()Lcom/huawei/hms/ads/dw;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lcom/huawei/hms/ads/dx;-><init>(Lcom/huawei/hms/ads/dw;Landroid/view/Surface;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/dx;->I()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->S:Lcom/huawei/openalliance/ad/views/d;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/d;->Code()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->S:Lcom/huawei/openalliance/ad/views/d;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/d;->I()Landroid/view/Surface;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g:Landroid/view/Surface;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->S:Lcom/huawei/openalliance/ad/views/d;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/d;->C()Lcom/huawei/hms/ads/ea;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->I:Lcom/huawei/hms/ads/ea;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code:Lcom/huawei/hms/ads/dz;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->S:Lcom/huawei/openalliance/ad/views/d;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/d;->Z()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/huawei/hms/ads/dz;->Code(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->S:Lcom/huawei/openalliance/ad/views/d;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/d;->B()Landroid/graphics/SurfaceTexture;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->h:Landroid/graphics/SurfaceTexture;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->g:Landroid/view/Surface;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/view/Surface;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/dx;->Code()I

    move-result p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/dx;->V()I

    move-result v1

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->B(II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->l:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    if-nez p1, :cond_80

    new-instance p1, Lcom/huawei/openalliance/ad/views/BaseVideoView$h;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->o:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    invoke-direct {p1, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView$h;-><init>(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->l:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    goto :goto_80

    :catchall_7e
    move-exception p1

    goto :goto_8a

    :cond_80
    :goto_80
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c:Z

    if-eqz p1, :cond_a0

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->i:Z

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Z)V
    :try_end_89
    .catchall {:try_start_18 .. :try_end_89} :catchall_7e

    goto :goto_a0

    :goto_8a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const-string p1, "exception: %s"

    invoke-static {v1, p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_a0
    :goto_a0
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->I()V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->i()V

    return-void
.end method

.method private Z(II)V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onSurfaceChanged"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->B(II)V

    return-void
.end method

.method private h()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->I:Lcom/huawei/hms/ads/ea;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    if-nez v0, :cond_9

    goto :goto_27

    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-static {v1, v1, v1, v0}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 v0, 0x4000

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->s:Z

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code:Lcom/huawei/hms/ads/dz;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->I:Lcom/huawei/hms/ads/ea;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->r:[F

    invoke-virtual {v0, v1, v2}, Lcom/huawei/hms/ads/dz;->Code(Lcom/huawei/hms/ads/ea;[F)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/dx;->Z()V

    :cond_26
    return-void

    :cond_27
    :goto_27
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->I:Lcom/huawei/hms/ads/ea;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const-string v1, "render failed, textureProgram:%s, windowSurface:%s"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private i()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onSurfaceDestroyed"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->d:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code()V

    return-void
.end method


# virtual methods
.method public B()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$3;-><init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public C()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$4;-><init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$1;-><init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(FFII)V
    .registers 7

    iget v0, p0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->j:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_41

    const/4 v1, 0x2

    if-eq v0, v1, :cond_9

    return-void

    :cond_9
    cmpg-float p2, p2, p1

    if-gez p2, :cond_1e

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->D:Ljava/lang/Integer;

    int-to-float p2, p4

    mul-float p2, p2, p1

    float-to-int p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->F:Ljava/lang/Integer;

    goto :goto_2d

    :cond_1e
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->F:Ljava/lang/Integer;

    int-to-float p2, p3

    div-float/2addr p2, p1

    float-to-int p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->D:Ljava/lang/Integer;

    :goto_2d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code:Lcom/huawei/hms/ads/dz;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->F:Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    int-to-float p2, p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->D:Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1, p2, p3}, Lcom/huawei/hms/ads/dz;->Code(FF)V

    return-void

    :cond_41
    iget p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->B:I

    iget p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->C:I

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(II)V

    return-void
.end method

.method public Code(II)V
    .registers 12

    const/4 v0, 0x0

    invoke-static {v0, v0, p1, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->r:[F

    int-to-float v4, p1

    int-to-float v6, p2

    const/high16 v7, -0x40800000    # -1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v8}, Landroid/opengl/Matrix;->orthoM([FIFFFFFF)V

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v4, v0

    div-float/2addr v6, v0

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->F:Ljava/lang/Integer;

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :cond_1e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->D:Ljava/lang/Integer;

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code:Lcom/huawei/hms/ads/dz;

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/ads/dz;->Code(FF)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code:Lcom/huawei/hms/ads/dz;

    invoke-virtual {p1, v4, v6}, Lcom/huawei/hms/ads/dz;->V(FF)V

    return-void
.end method

.method public Code(Landroid/view/Surface;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$6;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$6;-><init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;Landroid/view/Surface;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Ljava/lang/Runnable;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->S:Lcom/huawei/openalliance/ad/views/d;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/d;->Code(Ljava/lang/Runnable;)V

    :cond_7
    return-void
.end method

.method public I()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->a:Z

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "renderVideo, destroyed"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;-><init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public V(II)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;-><init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;II)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public destroyView()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->destroyView()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->a:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->s:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code()V

    return-void
.end method

.method public abstract getLogTag()Ljava/lang/String;
.end method

.method public setVideoRatio(Ljava/lang/Float;)V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "setVideoRatio %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->L:Ljava/lang/Float;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseGlVideoView.AnonymousClass1 (com.huawei.openalliance.ad.views.BaseGlVideoView$1)
.class Lcom/huawei/openalliance/ad/views/BaseGlVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/huawei/hms/ads/dx;->B()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$1;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    :cond_e
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseGlVideoView.AnonymousClass2 (com.huawei.openalliance.ad.views.BaseGlVideoView$2)
.class Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iget-boolean v0, v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->a:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "renderVideo, destroyed"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_12
    move-exception v0

    goto :goto_38

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->h:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    if-eqz v1, :cond_37

    iget v1, v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->B:I

    iget v0, v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->C:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v1, v0}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V:Lcom/huawei/hms/ads/dx;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/dx;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_12

    :cond_37
    return-void

    :goto_38
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$2;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->getLogTag()Ljava/lang/String;

    move-result-object v1

    const-string v2, "render exception"

    const/4 v3, 0x3

    invoke-static {v3, v1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseGlVideoView.AnonymousClass3 (com.huawei.openalliance.ad.views.BaseGlVideoView$3)
.class Lcom/huawei/openalliance/ad/views/BaseGlVideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$3;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v0, v0, v1}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 v0, 0x4000

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseGlVideoView.AnonymousClass4 (com.huawei.openalliance.ad.views.BaseGlVideoView$4)
.class Lcom/huawei/openalliance/ad/views/BaseGlVideoView$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$4;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->V(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseGlVideoView.AnonymousClass5 (com.huawei.openalliance.ad.views.BaseGlVideoView$5)
.class Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;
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

.field final synthetic I:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

.field final synthetic V:I


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;II)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;->I:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iput p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;->Code:I

    iput p3, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;->I:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;->Code:I

    iget v2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;->V:I

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;II)V

    new-instance v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5$1;-><init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseGlVideoView.AnonymousClass5.AnonymousClass1 (com.huawei.openalliance.ad.views.BaseGlVideoView$5$1)
.class Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5$1;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5$1;->Code:Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$5;->I:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->o:Lcom/huawei/openalliance/ad/views/BaseVideoView$i;

    iget v2, v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->m:I

    iget v0, v0, Lcom/huawei/openalliance/ad/views/BaseVideoView;->n:I

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView$i;->Code(II)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.BaseGlVideoView.AnonymousClass6 (com.huawei.openalliance.ad.views.BaseGlVideoView$6)
.class Lcom/huawei/openalliance/ad/views/BaseGlVideoView$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/view/Surface;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;Landroid/view/Surface;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$6;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$6;->Code:Landroid/view/Surface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$6;->V:Lcom/huawei/openalliance/ad/views/BaseGlVideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/BaseGlVideoView$6;->Code:Landroid/view/Surface;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseGlVideoView;->Code(Lcom/huawei/openalliance/ad/views/BaseGlVideoView;Landroid/view/Surface;)V

    return-void
.end method
