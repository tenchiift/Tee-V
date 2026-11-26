###### Class com.unity3d.services.ads.a (com.unity3d.services.ads.a)
.class public final synthetic Lcom/unity3d/services/ads/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/unity3d/ads/IUnityAdsInitializationListener;


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/ads/IUnityAdsInitializationListener;I)V
    .registers 3

    iput p2, p0, Lcom/unity3d/services/ads/a;->a:I

    iput-object p1, p0, Lcom/unity3d/services/ads/a;->b:Lcom/unity3d/ads/IUnityAdsInitializationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Lcom/unity3d/services/ads/a;->a:I

    packed-switch v0, :pswitch_data_10

    iget-object v0, p0, Lcom/unity3d/services/ads/a;->b:Lcom/unity3d/ads/IUnityAdsInitializationListener;

    nop

    return-void

    :pswitch_9
    iget-object v0, p0, Lcom/unity3d/services/ads/a;->b:Lcom/unity3d/ads/IUnityAdsInitializationListener;

    invoke-static {v0}, Lcom/unity3d/services/ads/UnityAdsImplementation;->d(Lcom/unity3d/ads/IUnityAdsInitializationListener;)V

    return-void

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_9
    .end packed-switch
.end method
