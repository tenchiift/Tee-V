###### Class com.unity3d.services.ads.operation.load.ILoadModule (com.unity3d.services.ads.operation.load.ILoadModule)
.class public interface abstract Lcom/unity3d/services/ads/operation/load/ILoadModule;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/services/ads/operation/IAdModule;


# virtual methods
.method public abstract onUnityAdsAdLoaded(Ljava/lang/String;)V
.end method

.method public abstract onUnityAdsFailedToLoad(Ljava/lang/String;Lcom/unity3d/ads/UnityAds$UnityAdsLoadError;Ljava/lang/String;)V
.end method
