###### Class ab.d (ab.d)
.class public final synthetic Lab/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lab/d;->a:I

    iput-object p1, p0, Lab/d;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget v0, p0, Lab/d;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lab/d;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_82

    check-cast v2, Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v2, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    if-eqz v0, :cond_39

    iget-wide v3, v0, Lng/f;->b:J

    const-wide/16 v5, 0x3e8

    add-long/2addr v3, v5

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v7, v3, v5

    if-gez v7, :cond_39

    iget-object v3, v2, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v3, :cond_30

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/f;->c()J

    move-result-wide v4

    invoke-static {v0}, Lng/g;->a(Lng/f;)J

    move-result-wide v6

    add-long/2addr v6, v4

    invoke-virtual {v3, v6, v7}, Lc5/e;->s(J)V

    :cond_30
    iput-object v1, v2, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    const/4 v0, 0x0

    iput-boolean v0, v2, Lstudio/scillarium/ottnavigator/f;->h:Z

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    :cond_39
    return-void

    :pswitch_3a
    check-cast v2, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    iget-object v0, v2, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->h:Landroid/view/Surface;

    if-eqz v0, :cond_56

    iget-object v3, v2, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_46
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_56

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView$b;

    invoke-interface {v4}, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView$b;->c()V

    goto :goto_46

    :cond_56
    iget-object v3, v2, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->g:Landroid/graphics/SurfaceTexture;

    if-eqz v3, :cond_5d

    invoke-virtual {v3}, Landroid/graphics/SurfaceTexture;->release()V

    :cond_5d
    if-eqz v0, :cond_62

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    :cond_62
    iput-object v1, v2, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->g:Landroid/graphics/SurfaceTexture;

    iput-object v1, v2, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->h:Landroid/view/Surface;

    return-void

    :pswitch_67
    check-cast v2, Lcom/applovin/impl/o5;

    invoke-virtual {v2}, Lcom/applovin/impl/n5;->e()V

    return-void

    :pswitch_6d
    check-cast v2, Lcom/applovin/impl/n4;

    invoke-static {v2}, Lcom/applovin/impl/n4;->j(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_73
    check-cast v2, Lcom/applovin/impl/c2;

    invoke-static {v2}, Lcom/applovin/impl/c2;->I(Lcom/applovin/impl/c2;)V

    return-void

    :pswitch_79
    check-cast v2, Lab/e;

    iget-object v0, v2, Lab/e;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    return-void

    nop

    :pswitch_data_82
    .packed-switch 0x0
        :pswitch_79
        :pswitch_73
        :pswitch_6d
        :pswitch_67
        :pswitch_3a
    .end packed-switch
.end method
