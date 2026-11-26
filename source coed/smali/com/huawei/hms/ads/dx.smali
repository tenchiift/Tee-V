###### Class com.huawei.hms.ads.dx (com.huawei.hms.ads.dx)
.class public Lcom/huawei/hms/ads/dx;
.super Ljava/lang/Object;


# instance fields
.field private final Code:Lcom/huawei/hms/ads/dw;

.field private V:Landroid/opengl/EGLSurface;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/dw;Landroid/view/Surface;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/dx;->Code:Lcom/huawei/hms/ads/dw;

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/dw;->Code(Landroid/view/Surface;)Landroid/opengl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/dx;->V:Landroid/opengl/EGLSurface;

    return-void
.end method


# virtual methods
.method public B()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/dx;->Code:Lcom/huawei/hms/ads/dw;

    iget-object v1, p0, Lcom/huawei/hms/ads/dx;->V:Landroid/opengl/EGLSurface;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dw;->Code(Landroid/opengl/EGLSurface;)V

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/huawei/hms/ads/dx;->V:Landroid/opengl/EGLSurface;

    return-void
.end method

.method public Code()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/dx;->Code:Lcom/huawei/hms/ads/dw;

    iget-object v1, p0, Lcom/huawei/hms/ads/dx;->V:Landroid/opengl/EGLSurface;

    const/16 v2, 0x3057

    invoke-virtual {v0, v1, v2}, Lcom/huawei/hms/ads/dw;->Code(Landroid/opengl/EGLSurface;I)I

    move-result v0

    return v0
.end method

.method public I()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/dx;->Code:Lcom/huawei/hms/ads/dw;

    iget-object v1, p0, Lcom/huawei/hms/ads/dx;->V:Landroid/opengl/EGLSurface;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dw;->V(Landroid/opengl/EGLSurface;)V

    return-void
.end method

.method public V()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/dx;->Code:Lcom/huawei/hms/ads/dw;

    iget-object v1, p0, Lcom/huawei/hms/ads/dx;->V:Landroid/opengl/EGLSurface;

    const/16 v2, 0x3056

    invoke-virtual {v0, v1, v2}, Lcom/huawei/hms/ads/dw;->Code(Landroid/opengl/EGLSurface;I)I

    move-result v0

    return v0
.end method

.method public Z()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/dx;->Code:Lcom/huawei/hms/ads/dw;

    iget-object v1, p0, Lcom/huawei/hms/ads/dx;->V:Landroid/opengl/EGLSurface;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dw;->I(Landroid/opengl/EGLSurface;)V

    return-void
.end method
