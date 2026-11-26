###### Class com.applovin.sdk.AppLovinCmpService (com.applovin.sdk.AppLovinCmpService)
.class public interface abstract Lcom/applovin/sdk/AppLovinCmpService;
.super Ljava/lang/Object;


# virtual methods
.method public abstract hasSupportedCmp()Z
.end method

.method public abstract showCmpForExistingUser(Landroid/app/Activity;Lcom/applovin/sdk/AppLovinCmpService$OnCompletedListener;)V
.end method

###### Class com.applovin.sdk.AppLovinCmpService.OnCompletedListener (com.applovin.sdk.AppLovinCmpService$OnCompletedListener)
.class public interface abstract Lcom/applovin/sdk/AppLovinCmpService$OnCompletedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnCompletedListener"
.end annotation


# virtual methods
.method public abstract onCompleted(Lcom/applovin/sdk/AppLovinCmpError;)V
.end method
