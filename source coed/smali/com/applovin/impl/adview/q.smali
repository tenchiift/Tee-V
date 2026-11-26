###### Class com.applovin.impl.adview.q (com.applovin.impl.adview.q)
.class public final synthetic Lcom/applovin/impl/adview/q;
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

    iput p1, p0, Lcom/applovin/impl/adview/q;->a:I

    iput-object p2, p0, Lcom/applovin/impl/adview/q;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/adview/q;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/adview/q;->a:I

    packed-switch v0, :pswitch_data_52

    iget-object v0, p0, Lcom/applovin/impl/adview/q;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/b;

    iget-object v1, p0, Lcom/applovin/impl/adview/q;->c:Ljava/lang/Object;

    check-cast v1, Landroidx/fragment/app/h$c;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/h;->a(Landroidx/fragment/app/h$c;)V

    return-void

    :pswitch_11
    iget-object v0, p0, Lcom/applovin/impl/adview/q;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v1, p0, Lcom/applovin/impl/adview/q;->c:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/exoplayer2/drm/d;

    iget v2, v0, Lcom/google/android/exoplayer2/drm/d$a;->a:I

    iget-object v0, v0, Lcom/google/android/exoplayer2/drm/d$a;->b:Lg6/q$a;

    invoke-interface {v1, v2, v0}, Lcom/google/android/exoplayer2/drm/d;->s(ILg6/q$a;)V

    return-void

    :pswitch_21
    iget-object v0, p0, Lcom/applovin/impl/adview/q;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/services/ads/gmascar/managers/BiddingBaseManager;

    iget-object v1, p0, Lcom/applovin/impl/adview/q;->c:Ljava/lang/Object;

    check-cast v1, Lcom/unity3d/services/ads/gmascar/models/BiddingSignals;

    invoke-static {v0, v1}, Lcom/unity3d/services/ads/gmascar/managers/BiddingBaseManager;->a(Lcom/unity3d/services/ads/gmascar/managers/BiddingBaseManager;Lcom/unity3d/services/ads/gmascar/models/BiddingSignals;)V

    return-void

    :pswitch_2d
    iget-object v0, p0, Lcom/applovin/impl/adview/q;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/sdk/AppLovinPostbackListener;

    iget-object v1, p0, Lcom/applovin/impl/adview/q;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/applovin/impl/v2;->k(Lcom/applovin/sdk/AppLovinPostbackListener;Ljava/lang/String;)V

    return-void

    :pswitch_39
    iget-object v0, p0, Lcom/applovin/impl/adview/q;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/l;

    iget-object v1, p0, Lcom/applovin/impl/adview/q;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration;

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/l;->n(Lcom/applovin/impl/sdk/l;Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration;)V

    return-void

    :pswitch_45
    iget-object v0, p0, Lcom/applovin/impl/adview/q;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/adview/a;

    iget-object v1, p0, Lcom/applovin/impl/adview/q;->c:Ljava/lang/Object;

    check-cast v1, Landroid/view/MotionEvent;

    invoke-static {v0, v1}, Lcom/applovin/impl/adview/a;->a(Lcom/applovin/impl/adview/a;Landroid/view/MotionEvent;)V

    return-void

    nop

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_45
        :pswitch_39
        :pswitch_2d
        :pswitch_21
        :pswitch_11
    .end packed-switch
.end method
