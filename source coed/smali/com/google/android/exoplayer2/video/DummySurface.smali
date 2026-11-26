###### Class com.google.android.exoplayer2.video.DummySurface (com.google.android.exoplayer2.video.DummySurface)
.class public final Lcom/google/android/exoplayer2/video/DummySurface;
.super Landroid/view/Surface;


# static fields
.field public static d:I

.field public static e:Z


# instance fields
.field public final a:Z

.field public final b:Lcom/google/android/exoplayer2/video/DummySurface$a;

.field public c:Z


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/video/DummySurface$a;Landroid/graphics/SurfaceTexture;Z)V
    .registers 4

    invoke-direct {p0, p2}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/video/DummySurface;->b:Lcom/google/android/exoplayer2/video/DummySurface$a;

    iput-boolean p3, p0, Lcom/google/android/exoplayer2/video/DummySurface;->a:Z

    return-void
.end method

.method public static a(Landroid/content/Context;)I
    .registers 6

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-ge v0, v1, :cond_8

    goto :goto_5f

    :cond_8
    const/16 v1, 0x1a

    if-ge v0, v1, :cond_21

    const-string v3, "samsung"

    sget-object v4, Ld7/j0;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5f

    const-string v3, "XT1650"

    sget-object v4, Ld7/j0;->d:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    goto :goto_5f

    :cond_21
    if-ge v0, v1, :cond_30

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "android.hardware.vr.high_performance"

    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_30

    goto :goto_5f

    :cond_30
    invoke-static {v2}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object p0

    const/16 v1, 0x3055

    invoke-static {p0, v1}, Landroid/opengl/EGL14;->eglQueryString(Landroid/opengl/EGLDisplay;I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5f

    const-string v3, "EGL_EXT_protected_content"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5f

    const/16 p0, 0x11

    if-ge v0, p0, :cond_49

    goto :goto_5d

    :cond_49
    invoke-static {v2}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/opengl/EGL14;->eglQueryString(Landroid/opengl/EGLDisplay;I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5d

    const-string v0, "EGL_KHR_surfaceless_context"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5d

    const/4 p0, 0x1

    return p0

    :cond_5d
    :goto_5d
    const/4 p0, 0x2

    return p0

    :cond_5f
    :goto_5f
    return v2
.end method

.method public static declared-synchronized c(Landroid/content/Context;)Z
    .registers 4

    const-class v0, Lcom/google/android/exoplayer2/video/DummySurface;

    monitor-enter v0

    :try_start_3
    sget-boolean v1, Lcom/google/android/exoplayer2/video/DummySurface;->e:Z

    const/4 v2, 0x1

    if-nez v1, :cond_13

    invoke-static {p0}, Lcom/google/android/exoplayer2/video/DummySurface;->a(Landroid/content/Context;)I

    move-result p0

    sput p0, Lcom/google/android/exoplayer2/video/DummySurface;->d:I

    sput-boolean v2, Lcom/google/android/exoplayer2/video/DummySurface;->e:Z

    goto :goto_13

    :catchall_11
    move-exception p0

    goto :goto_1b

    :cond_13
    :goto_13
    sget p0, Lcom/google/android/exoplayer2/video/DummySurface;->d:I
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_11

    if-eqz p0, :cond_18

    goto :goto_19

    :cond_18
    const/4 v2, 0x0

    :goto_19
    monitor-exit v0

    return v2

    :goto_1b
    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_11

    throw p0
.end method

.method public static e(Landroid/content/Context;Z)Lcom/google/android/exoplayer2/video/DummySurface;
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_d

    invoke-static {p0}, Lcom/google/android/exoplayer2/video/DummySurface;->c(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p0, 0x1

    :goto_e
    invoke-static {p0}, Ld7/a;->d(Z)V

    new-instance p0, Lcom/google/android/exoplayer2/video/DummySurface$a;

    const-string v2, "ExoPlayer:DummySurface"

    invoke-direct {p0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_1d

    sget p1, Lcom/google/android/exoplayer2/video/DummySurface;->d:I

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    new-instance v2, Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v2, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->b:Landroid/os/Handler;

    new-instance v3, Ld7/g;

    invoke-direct {v3, v2}, Ld7/g;-><init>(Landroid/os/Handler;)V

    iput-object v3, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->a:Ld7/g;

    monitor-enter p0

    :try_start_34
    iget-object v2, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->b:Landroid/os/Handler;

    invoke-virtual {v2, v0, p1, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :goto_3d
    iget-object p1, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->e:Lcom/google/android/exoplayer2/video/DummySurface;

    if-nez p1, :cond_51

    iget-object p1, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->d:Ljava/lang/RuntimeException;

    if-nez p1, :cond_51

    iget-object p1, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->c:Ljava/lang/Error;
    :try_end_47
    .catchall {:try_start_34 .. :try_end_47} :catchall_4d

    if-nez p1, :cond_51

    :try_start_49
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_4c
    .catch Ljava/lang/InterruptedException; {:try_start_49 .. :try_end_4c} :catch_4f
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    goto :goto_3d

    :catchall_4d
    move-exception p1

    goto :goto_6b

    :catch_4f
    const/4 v1, 0x1

    goto :goto_3d

    :cond_51
    :try_start_51
    monitor-exit p0
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_4d

    if-eqz v1, :cond_5b

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    :cond_5b
    iget-object p1, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->d:Ljava/lang/RuntimeException;

    if-nez p1, :cond_6a

    iget-object p1, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->c:Ljava/lang/Error;

    if-nez p1, :cond_69

    iget-object p0, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->e:Lcom/google/android/exoplayer2/video/DummySurface;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0

    :cond_69
    throw p1

    :cond_6a
    throw p1

    :goto_6b
    :try_start_6b
    monitor-exit p0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_4d

    throw p1
.end method


# virtual methods
.method public final release()V
    .registers 4

    invoke-super {p0}, Landroid/view/Surface;->release()V

    iget-object v0, p0, Lcom/google/android/exoplayer2/video/DummySurface;->b:Lcom/google/android/exoplayer2/video/DummySurface$a;

    monitor-enter v0

    :try_start_6
    iget-boolean v1, p0, Lcom/google/android/exoplayer2/video/DummySurface;->c:Z

    if-nez v1, :cond_1d

    iget-object v1, p0, Lcom/google/android/exoplayer2/video/DummySurface;->b:Lcom/google/android/exoplayer2/video/DummySurface$a;

    iget-object v2, v1, Lcom/google/android/exoplayer2/video/DummySurface$a;->b:Landroid/os/Handler;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Lcom/google/android/exoplayer2/video/DummySurface$a;->b:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/google/android/exoplayer2/video/DummySurface;->c:Z

    goto :goto_1d

    :catchall_1b
    move-exception v1

    goto :goto_1f

    :cond_1d
    :goto_1d
    monitor-exit v0

    return-void

    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_6 .. :try_end_20} :catchall_1b

    throw v1
.end method

###### Class com.google.android.exoplayer2.video.DummySurface.a (com.google.android.exoplayer2.video.DummySurface$a)
.class public final Lcom/google/android/exoplayer2/video/DummySurface$a;
.super Landroid/os/HandlerThread;

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Ld7/g;

.field public b:Landroid/os/Handler;

.field public c:Ljava/lang/Error;

.field public d:Ljava/lang/RuntimeException;

.field public e:Lcom/google/android/exoplayer2/video/DummySurface;


# virtual methods
.method public final a(I)V
    .registers 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/google/android/exoplayer2/video/DummySurface$a;->a:Ld7/g;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v0, Lcom/google/android/exoplayer2/video/DummySurface$a;->a:Ld7/g;

    iget-object v3, v2, Ld7/g;->b:[I

    const/4 v4, 0x0

    invoke-static {v4}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v5

    if-eqz v5, :cond_10a

    const/4 v13, 0x2

    new-array v6, v13, [I

    const/4 v14, 0x1

    invoke-static {v5, v6, v4, v6, v14}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v6

    if-eqz v6, :cond_102

    iput-object v5, v2, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    new-array v8, v14, [Landroid/opengl/EGLConfig;

    new-array v11, v14, [I

    const/4 v10, 0x1

    const/4 v12, 0x0

    sget-object v6, Ld7/g;->g:[I

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-static/range {v5 .. v12}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v5

    const/4 v6, 0x3

    if-eqz v5, :cond_de

    aget v7, v11, v4

    if-lez v7, :cond_de

    aget-object v7, v8, v4

    if-eqz v7, :cond_de

    iget-object v5, v2, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    const/4 v8, 0x4

    const/16 v9, 0x32c0

    const/4 v10, 0x5

    const/16 v11, 0x3038

    const/16 v12, 0x3098

    if-nez v1, :cond_4e

    new-array v15, v6, [I

    aput v12, v15, v4

    aput v13, v15, v14

    aput v11, v15, v13

    goto :goto_5a

    :cond_4e
    new-array v15, v10, [I

    aput v12, v15, v4

    aput v13, v15, v14

    aput v9, v15, v13

    aput v14, v15, v6

    aput v11, v15, v8

    :goto_5a
    sget-object v12, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v5, v7, v12, v15, v4}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v5

    if-eqz v5, :cond_d6

    iput-object v5, v2, Ld7/g;->d:Landroid/opengl/EGLContext;

    iget-object v12, v2, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    if-ne v1, v14, :cond_6b

    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    goto :goto_9a

    :cond_6b
    const/16 v15, 0x3056

    const/16 v16, 0x3057

    if-ne v1, v13, :cond_86

    const/16 v17, 0x4

    const/4 v8, 0x7

    new-array v8, v8, [I

    aput v16, v8, v4

    aput v14, v8, v14

    aput v15, v8, v13

    aput v14, v8, v6

    aput v9, v8, v17

    aput v14, v8, v10

    const/4 v6, 0x6

    aput v11, v8, v6

    goto :goto_94

    :cond_86
    const/16 v17, 0x4

    new-array v8, v10, [I

    aput v16, v8, v4

    aput v14, v8, v14

    aput v15, v8, v13

    aput v14, v8, v6

    aput v11, v8, v17

    :goto_94
    invoke-static {v12, v7, v8, v4}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v6

    if-eqz v6, :cond_ce

    :goto_9a
    invoke-static {v12, v6, v6, v5}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v5

    if-eqz v5, :cond_c6

    iput-object v6, v2, Ld7/g;->e:Landroid/opengl/EGLSurface;

    invoke-static {v14, v3, v4}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    invoke-static {}, Ld7/j;->c()V

    new-instance v5, Landroid/graphics/SurfaceTexture;

    aget v3, v3, v4

    invoke-direct {v5, v3}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v5, v2, Ld7/g;->f:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v5, v2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    new-instance v2, Lcom/google/android/exoplayer2/video/DummySurface;

    iget-object v3, v0, Lcom/google/android/exoplayer2/video/DummySurface$a;->a:Ld7/g;

    iget-object v3, v3, Ld7/g;->f:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v1, :cond_c0

    const/4 v4, 0x1

    :cond_c0
    invoke-direct {v2, v0, v3, v4}, Lcom/google/android/exoplayer2/video/DummySurface;-><init>(Lcom/google/android/exoplayer2/video/DummySurface$a;Landroid/graphics/SurfaceTexture;Z)V

    iput-object v2, v0, Lcom/google/android/exoplayer2/video/DummySurface$a;->e:Lcom/google/android/exoplayer2/video/DummySurface;

    return-void

    :cond_c6
    new-instance v1, Ld7/g$a;

    const-string v2, "eglMakeCurrent failed"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_ce
    new-instance v1, Ld7/g$a;

    const-string v2, "eglCreatePbufferSurface failed"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_d6
    new-instance v1, Ld7/g$a;

    const-string v2, "eglCreateContext failed"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_de
    new-instance v1, Ld7/g$a;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aget v3, v11, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aget-object v5, v8, v4

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v2, v6, v4

    aput-object v3, v6, v14

    aput-object v5, v6, v13

    sget v2, Ld7/j0;->a:I

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "eglChooseConfig failed: success=%b, numConfigs[0]=%d, configs[0]=%s"

    invoke-static {v2, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_102
    new-instance v1, Ld7/g$a;

    const-string v2, "eglInitialize failed"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_10a
    new-instance v1, Ld7/g$a;

    const-string v2, "eglGetDisplay failed"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final b()V
    .registers 8

    iget-object v0, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->a:Ld7/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->a:Ld7/g;

    iget-object v1, v0, Ld7/g;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/16 v1, 0x13

    const/4 v2, 0x0

    :try_start_f
    iget-object v3, v0, Ld7/g;->f:Landroid/graphics/SurfaceTexture;

    if-eqz v3, :cond_20

    invoke-virtual {v3}, Landroid/graphics/SurfaceTexture;->release()V

    iget-object v3, v0, Ld7/g;->b:[I

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v5, v3, v4}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V
    :try_end_1d
    .catchall {:try_start_f .. :try_end_1d} :catchall_1e

    goto :goto_20

    :catchall_1e
    move-exception v3

    goto :goto_72

    :cond_20
    :goto_20
    iget-object v3, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    if-eqz v3, :cond_35

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    invoke-virtual {v3, v4}, Landroid/opengl/EGLDisplay;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    iget-object v3, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v3, v4, v4, v5}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    :cond_35
    iget-object v3, v0, Ld7/g;->e:Landroid/opengl/EGLSurface;

    if-eqz v3, :cond_48

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    invoke-virtual {v3, v4}, Landroid/opengl/EGLSurface;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_48

    iget-object v3, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    iget-object v4, v0, Ld7/g;->e:Landroid/opengl/EGLSurface;

    invoke-static {v3, v4}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    :cond_48
    iget-object v3, v0, Ld7/g;->d:Landroid/opengl/EGLContext;

    if-eqz v3, :cond_51

    iget-object v4, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    invoke-static {v4, v3}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    :cond_51
    sget v3, Ld7/j0;->a:I

    if-lt v3, v1, :cond_58

    invoke-static {}, Landroid/opengl/EGL14;->eglReleaseThread()Z

    :cond_58
    iget-object v1, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    if-eqz v1, :cond_69

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    invoke-virtual {v1, v3}, Landroid/opengl/EGLDisplay;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_69

    iget-object v1, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    invoke-static {v1}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    :cond_69
    iput-object v2, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    iput-object v2, v0, Ld7/g;->d:Landroid/opengl/EGLContext;

    iput-object v2, v0, Ld7/g;->e:Landroid/opengl/EGLSurface;

    iput-object v2, v0, Ld7/g;->f:Landroid/graphics/SurfaceTexture;

    return-void

    :goto_72
    iget-object v4, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    if-eqz v4, :cond_87

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    invoke-virtual {v4, v5}, Landroid/opengl/EGLDisplay;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_87

    iget-object v4, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v4, v5, v5, v6}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    :cond_87
    iget-object v4, v0, Ld7/g;->e:Landroid/opengl/EGLSurface;

    if-eqz v4, :cond_9a

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    invoke-virtual {v4, v5}, Landroid/opengl/EGLSurface;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9a

    iget-object v4, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    iget-object v5, v0, Ld7/g;->e:Landroid/opengl/EGLSurface;

    invoke-static {v4, v5}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    :cond_9a
    iget-object v4, v0, Ld7/g;->d:Landroid/opengl/EGLContext;

    if-eqz v4, :cond_a3

    iget-object v5, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    invoke-static {v5, v4}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    :cond_a3
    sget v4, Ld7/j0;->a:I

    if-lt v4, v1, :cond_aa

    invoke-static {}, Landroid/opengl/EGL14;->eglReleaseThread()Z

    :cond_aa
    iget-object v1, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    if-eqz v1, :cond_bb

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    invoke-virtual {v1, v4}, Landroid/opengl/EGLDisplay;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bb

    iget-object v1, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    invoke-static {v1}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    :cond_bb
    iput-object v2, v0, Ld7/g;->c:Landroid/opengl/EGLDisplay;

    iput-object v2, v0, Ld7/g;->d:Landroid/opengl/EGLContext;

    iput-object v2, v0, Ld7/g;->e:Landroid/opengl/EGLSurface;

    iput-object v2, v0, Ld7/g;->f:Landroid/graphics/SurfaceTexture;

    throw v3
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 5

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_21

    const/4 p1, 0x2

    if-eq v0, p1, :cond_9

    goto :goto_55

    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/video/DummySurface$a;->b()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_10

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quit()Z

    return v1

    :catchall_10
    move-exception p1

    :try_start_11
    const-string v0, "DummySurface"

    const-string v2, "Failed to release dummy surface"

    invoke-static {v0, v2, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_1c

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quit()Z

    return v1

    :catchall_1c
    move-exception p1

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quit()Z

    throw p1

    :cond_21
    :try_start_21
    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/video/DummySurface$a;->a(I)V
    :try_end_26
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_26} :catch_33
    .catch Ljava/lang/Error; {:try_start_21 .. :try_end_26} :catch_31
    .catchall {:try_start_21 .. :try_end_26} :catchall_2f

    monitor-enter p0

    :try_start_27
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    monitor-exit p0

    return v1

    :catchall_2c
    move-exception p1

    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_27 .. :try_end_2e} :catchall_2c

    throw p1

    :catchall_2f
    move-exception p1

    goto :goto_59

    :catch_31
    move-exception p1

    goto :goto_35

    :catch_33
    move-exception p1

    goto :goto_47

    :goto_35
    :try_start_35
    const-string v0, "DummySurface"

    const-string v2, "Failed to initialize dummy surface"

    invoke-static {v0, v2, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->c:Ljava/lang/Error;
    :try_end_3e
    .catchall {:try_start_35 .. :try_end_3e} :catchall_2f

    monitor-enter p0

    :try_start_3f
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    monitor-exit p0

    goto :goto_55

    :catchall_44
    move-exception p1

    monitor-exit p0
    :try_end_46
    .catchall {:try_start_3f .. :try_end_46} :catchall_44

    throw p1

    :goto_47
    :try_start_47
    const-string v0, "DummySurface"

    const-string v2, "Failed to initialize dummy surface"

    invoke-static {v0, v2, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/video/DummySurface$a;->d:Ljava/lang/RuntimeException;
    :try_end_50
    .catchall {:try_start_47 .. :try_end_50} :catchall_2f

    monitor-enter p0

    :try_start_51
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    monitor-exit p0

    :goto_55
    return v1

    :catchall_56
    move-exception p1

    monitor-exit p0
    :try_end_58
    .catchall {:try_start_51 .. :try_end_58} :catchall_56

    throw p1

    :goto_59
    monitor-enter p0

    :try_start_5a
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    monitor-exit p0
    :try_end_5e
    .catchall {:try_start_5a .. :try_end_5e} :catchall_5f

    throw p1

    :catchall_5f
    move-exception p1

    :try_start_60
    monitor-exit p0
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_5f

    throw p1
.end method
