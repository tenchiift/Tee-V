###### Class com.applovin.impl.mediation.r (com.applovin.impl.mediation.r)
.class public final synthetic Lcom/applovin/impl/mediation/r;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lcom/applovin/impl/mediation/r;->a:I

    iput-object p2, p0, Lcom/applovin/impl/mediation/r;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/r;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget v0, p0, Lcom/applovin/impl/mediation/r;->a:I

    packed-switch v0, :pswitch_data_54

    iget-object v0, p0, Lcom/applovin/impl/mediation/r;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    iget-object v1, p0, Lcom/applovin/impl/mediation/r;->c:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/SurfaceTexture;

    iget-object v2, v0, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->g:Landroid/graphics/SurfaceTexture;

    iget-object v3, v0, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->h:Landroid/view/Surface;

    new-instance v4, Landroid/view/Surface;

    invoke-direct {v4, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v1, v0, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->g:Landroid/graphics/SurfaceTexture;

    iput-object v4, v0, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->h:Landroid/view/Surface;

    iget-object v0, v0, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView$b;

    invoke-interface {v1, v4}, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView$b;->b(Landroid/view/Surface;)V

    goto :goto_20

    :cond_30
    if-eqz v2, :cond_35

    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->release()V

    :cond_35
    if-eqz v3, :cond_3a

    invoke-virtual {v3}, Landroid/view/Surface;->release()V

    :cond_3a
    return-void

    :pswitch_3b
    iget-object v0, p0, Lcom/applovin/impl/mediation/r;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/o3;

    iget-object v1, p0, Lcom/applovin/impl/mediation/r;->c:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/applovin/impl/o3;->b(Lcom/applovin/impl/o3;Landroid/content/Context;)V

    return-void

    :pswitch_47
    iget-object v0, p0, Lcom/applovin/impl/mediation/r;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/c;

    iget-object v1, p0, Lcom/applovin/impl/mediation/r;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/e3;

    invoke-static {v0, v1}, Lcom/applovin/impl/mediation/c;->a(Lcom/applovin/impl/mediation/c;Lcom/applovin/impl/e3;)V

    return-void

    nop

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_47
        :pswitch_3b
    .end packed-switch
.end method
