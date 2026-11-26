###### Class com.unity3d.services.ads.operation.show.IShowModule (com.unity3d.services.ads.operation.show.IShowModule)
.class public interface abstract Lcom/unity3d/services/ads/operation/show/IShowModule;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/services/ads/operation/IAdModule;


# virtual methods
.method public abstract onUnityAdsShowClick(Ljava/lang/String;)V
.end method

.method public abstract onUnityAdsShowComplete(Ljava/lang/String;Lcom/unity3d/ads/UnityAds$UnityAdsShowCompletionState;)V
.end method

.method public abstract onUnityAdsShowConsent(Ljava/lang/String;)V
.end method

.method public abstract onUnityAdsShowFailure(Ljava/lang/String;Lcom/unity3d/ads/UnityAds$UnityAdsShowError;Ljava/lang/String;)V
.end method

.method public abstract onUnityAdsShowStart(Ljava/lang/String;)V
.end method
