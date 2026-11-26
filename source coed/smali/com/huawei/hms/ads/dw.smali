###### Class com.huawei.hms.ads.dw (com.huawei.hms.ads.dw)
.class public final Lcom/huawei/hms/ads/dw;
.super Ljava/lang/Object;


# instance fields
.field private final B:[I

.field private I:Landroid/opengl/EGLContext;

.field private V:Landroid/opengl/EGLDisplay;

.field private Z:Landroid/opengl/EGLConfig;


# direct methods
.method public constructor <init>()V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_20

    iput-object v0, p0, Lcom/huawei/hms/ads/dw;->B:[I

    invoke-direct {p0}, Lcom/huawei/hms/ads/dw;->Z()V

    invoke-direct {p0}, Lcom/huawei/hms/ads/dw;->I()V

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/huawei/hms/ads/dw;->I:Landroid/opengl/EGLContext;

    const/4 v2, 0x1

    new-array v2, v2, [I

    const/16 v3, 0x3098

    const/4 v4, 0x0

    invoke-static {v0, v1, v3, v2, v4}, Landroid/opengl/EGL14;->eglQueryContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;I[II)Z

    return-void

    :array_20
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3040
        0x4
        0x3038
        0x0
        0x3038
    .end array-data
.end method

.method private B()Landroid/opengl/EGLConfig;
    .registers 9

    const/4 v5, 0x1

    new-array v3, v5, [Landroid/opengl/EGLConfig;

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/huawei/hms/ads/dw;->B:[I

    const/4 v2, 0x1

    new-array v6, v2, [I

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v7}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v0

    if-nez v0, :cond_1c

    const-string v0, "GlEngine"

    const-string v1, "fail to choose gl config"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0

    :cond_1c
    const/4 v0, 0x0

    aget-object v0, v3, v0

    return-object v0
.end method

.method private Code(Ljava/lang/String;)V
    .registers 5

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v0

    const/16 v1, 0x3000

    if-ne v0, v1, :cond_9

    return-void

    :cond_9
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, " err code "

    invoke-static {p1, v2}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private I()V
    .registers 7

    invoke-direct {p0}, Lcom/huawei/hms/ads/dw;->B()Landroid/opengl/EGLConfig;

    move-result-object v0

    if-eqz v0, :cond_22

    iget-object v1, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/4 v3, 0x2

    const/16 v4, 0x3038

    const/16 v5, 0x3098

    filled-new-array {v5, v3, v4}, [I

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v1, v0, v2, v3, v4}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/dw;->I:Landroid/opengl/EGLContext;

    const-string v1, "create context fail"

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/dw;->Code(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/dw;->Z:Landroid/opengl/EGLConfig;

    return-void

    :cond_22
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "fail to get config"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private Z()V
    .registers 5

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v1, v2, :cond_21

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x1

    invoke-static {v1, v2, v0, v2, v3}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v0

    if-eqz v0, :cond_16

    return-void

    :cond_16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "fail to init gl"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "fail to get gl display"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public Code(Landroid/opengl/EGLSurface;I)I
    .registers 6

    const/4 v0, 0x1

    new-array v0, v0, [I

    iget-object v1, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    const/4 v2, 0x0

    invoke-static {v1, p1, p2, v0, v2}, Landroid/opengl/EGL14;->eglQuerySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;I[II)Z

    aget p1, v0, v2

    return p1
.end method

.method public Code(Landroid/view/Surface;)Landroid/opengl/EGLSurface;
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/huawei/hms/ads/dw;->Z:Landroid/opengl/EGLConfig;

    const/16 v2, 0x3038

    filled-new-array {v2}, [I

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v1, p1, v2, v3}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object p1

    const-string v0, "create window surface fail"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/dw;->Code(Ljava/lang/String;)V

    if-eqz p1, :cond_17

    return-object p1

    :cond_17
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "gl surface is null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public Code()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_1c

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/huawei/hms/ads/dw;->I:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    invoke-static {}, Landroid/opengl/EGL14;->eglReleaseThread()Z

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    invoke-static {v0}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    :cond_1c
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/huawei/hms/ads/dw;->I:Landroid/opengl/EGLContext;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/dw;->Z:Landroid/opengl/EGLConfig;

    return-void
.end method

.method public Code(Landroid/opengl/EGLSurface;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    invoke-static {v0, p1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    return-void
.end method

.method public I(Landroid/opengl/EGLSurface;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    invoke-static {v0, p1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    move-result p1

    if-nez p1, :cond_f

    const-string p1, "GlEngine"

    const-string v0, "fail to update buffer"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method public V()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "set no current fail"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public V(Landroid/opengl/EGLSurface;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/huawei/hms/ads/dw;->I:Landroid/opengl/EGLContext;

    invoke-static {v0, p1, p1, v1}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result p1

    if-eqz p1, :cond_b

    return-void

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "set current fail"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public finalize()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/dw;->V:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_c

    invoke-virtual {p0}, Lcom/huawei/hms/ads/dw;->Code()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    goto :goto_c

    :catchall_a
    move-exception v0

    goto :goto_10

    :cond_c
    :goto_c
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :goto_10
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    throw v0
.end method
