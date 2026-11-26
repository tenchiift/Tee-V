###### Class com.applovin.impl.ka (com.applovin.impl.ka)
.class public final synthetic Lcom/applovin/impl/ka;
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

    iput p1, p0, Lcom/applovin/impl/ka;->a:I

    iput-object p2, p0, Lcom/applovin/impl/ka;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/ka;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/ka;->a:I

    packed-switch v0, :pswitch_data_6a

    iget-object v0, p0, Lcom/applovin/impl/ka;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/h;

    iget-object v1, p0, Lcom/applovin/impl/ka;->c:Ljava/lang/Object;

    check-cast v1, Landroidx/fragment/app/h$b;

    iget-object v2, v0, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, v0, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void

    :pswitch_18
    iget-object v0, p0, Lcom/applovin/impl/ka;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v1, p0, Lcom/applovin/impl/ka;->c:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/exoplayer2/drm/d;

    iget v2, v0, Lcom/google/android/exoplayer2/drm/d$a;->a:I

    iget-object v0, v0, Lcom/google/android/exoplayer2/drm/d$a;->b:Lg6/q$a;

    invoke-interface {v1, v2, v0}, Lcom/google/android/exoplayer2/drm/d;->l(ILg6/q$a;)V

    return-void

    :pswitch_28
    iget-object v0, p0, Lcom/applovin/impl/ka;->b:Ljava/lang/Object;

    check-cast v0, Le5/l$a;

    iget-object v1, p0, Lcom/applovin/impl/ka;->c:Ljava/lang/Object;

    check-cast v1, Lf5/e;

    monitor-enter v1

    monitor-exit v1

    iget-object v0, v0, Le5/l$a;->b:Le5/l;

    sget v2, Ld7/j0;->a:I

    invoke-interface {v0, v1}, Le5/l;->T(Lf5/e;)V

    return-void

    :pswitch_3a
    iget-object v0, p0, Lcom/applovin/impl/ka;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/IUnityAdsInitializationListener;

    iget-object v1, p0, Lcom/applovin/impl/ka;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lcom/unity3d/ads/UnityAds;->e(Lcom/unity3d/ads/IUnityAdsInitializationListener;Ljava/lang/Throwable;)V

    return-void

    :pswitch_46
    iget-object v0, p0, Lcom/applovin/impl/ka;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/adview/g;

    iget-object v1, p0, Lcom/applovin/impl/ka;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Runnable;

    invoke-static {v0, v1}, Lcom/applovin/impl/y1;->k(Lcom/applovin/impl/adview/g;Ljava/lang/Runnable;)V

    return-void

    :pswitch_52
    iget-object v0, p0, Lcom/applovin/impl/ka;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/p2;

    iget-object v1, p0, Lcom/applovin/impl/ka;->c:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/applovin/impl/p2;->f(Lcom/applovin/impl/p2;Landroid/content/Context;)V

    return-void

    :pswitch_5e
    iget-object v0, p0, Lcom/applovin/impl/ka;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n5;

    iget-object v1, p0, Lcom/applovin/impl/ka;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinAdLoadListener;

    invoke-static {v0, v1}, Lcom/applovin/impl/n5;->e(Lcom/applovin/impl/n5;Lcom/applovin/sdk/AppLovinAdLoadListener;)V

    return-void

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_5e
        :pswitch_52
        :pswitch_46
        :pswitch_3a
        :pswitch_28
        :pswitch_18
    .end packed-switch
.end method
