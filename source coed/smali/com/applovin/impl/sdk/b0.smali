###### Class com.applovin.impl.sdk.b0 (com.applovin.impl.sdk.b0)
.class public final synthetic Lcom/applovin/impl/sdk/b0;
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

    iput p1, p0, Lcom/applovin/impl/sdk/b0;->a:I

    iput-object p2, p0, Lcom/applovin/impl/sdk/b0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/sdk/b0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/g$e;[BLq9/l0;)V
    .registers 4

    const/4 p3, 0x3

    iput p3, p0, Lcom/applovin/impl/sdk/b0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/sdk/b0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/sdk/b0;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget v0, p0, Lcom/applovin/impl/sdk/b0;->a:I

    packed-switch v0, :pswitch_data_6c

    iget-object v0, p0, Lcom/applovin/impl/sdk/b0;->b:Ljava/lang/Object;

    check-cast v0, Lwb/p;

    iget-object v1, p0, Lcom/applovin/impl/sdk/b0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_10
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_17

    invoke-virtual {v0}, Lwb/p;->a()V

    return-void

    :catchall_17
    move-exception v1

    invoke-virtual {v0}, Lwb/p;->a()V

    throw v1

    :pswitch_1c
    iget-object v0, p0, Lcom/applovin/impl/sdk/b0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/source/rtsp/g$e;

    iget-object v1, p0, Lcom/applovin/impl/sdk/b0;->c:Ljava/lang/Object;

    check-cast v1, [B

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_27
    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/g$e;->a:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2c} :catch_2c

    :catch_2c
    return-void

    :pswitch_2d
    iget-object v0, p0, Lcom/applovin/impl/sdk/b0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/drm/b$d;

    iget-object v1, p0, Lcom/applovin/impl/sdk/b0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/exoplayer2/Format;

    iget-object v2, v0, Lcom/google/android/exoplayer2/drm/b$d;->d:Lcom/google/android/exoplayer2/drm/b;

    iget v3, v2, Lcom/google/android/exoplayer2/drm/b;->p:I

    if-eqz v3, :cond_53

    iget-boolean v3, v0, Lcom/google/android/exoplayer2/drm/b$d;->c:Z

    if-eqz v3, :cond_40

    goto :goto_53

    :cond_40
    iget-object v3, v2, Lcom/google/android/exoplayer2/drm/b;->t:Landroid/os/Looper;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v0, Lcom/google/android/exoplayer2/drm/b$d;->a:Lcom/google/android/exoplayer2/drm/d$a;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v1, v5}, Lcom/google/android/exoplayer2/drm/b;->d(Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/d$a;Lcom/google/android/exoplayer2/Format;Z)Lcom/google/android/exoplayer2/drm/c;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/exoplayer2/drm/b$d;->b:Lcom/google/android/exoplayer2/drm/c;

    iget-object v1, v2, Lcom/google/android/exoplayer2/drm/b;->n:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_53
    :goto_53
    return-void

    :pswitch_54
    iget-object v0, p0, Lcom/applovin/impl/sdk/b0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/b;

    iget-object v1, p0, Lcom/applovin/impl/sdk/b0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/nativeAd/b;->e(Lcom/applovin/impl/sdk/nativeAd/b;Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;)V

    return-void

    :pswitch_60
    iget-object v0, p0, Lcom/applovin/impl/sdk/b0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/m;

    iget-object v1, p0, Lcom/applovin/impl/sdk/b0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinBidTokenCollectionListener;

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/m;->d(Lcom/applovin/impl/sdk/m;Lcom/applovin/sdk/AppLovinBidTokenCollectionListener;)V

    return-void

    :pswitch_data_6c
    .packed-switch 0x0
        :pswitch_60
        :pswitch_54
        :pswitch_2d
        :pswitch_1c
    .end packed-switch
.end method
