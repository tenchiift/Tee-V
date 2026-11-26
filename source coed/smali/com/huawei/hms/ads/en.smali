###### Class com.huawei.hms.ads.en (com.huawei.hms.ads.en)
.class public Lcom/huawei/hms/ads/en;
.super Lcom/huawei/hms/ads/ag;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.activity.interstitial"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/en;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/en;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/hms/ads/ag;->V(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/en;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/en$1;

    invoke-direct {v0, p0, p3, p2, p1}, Lcom/huawei/hms/ads/en$1;-><init>(Lcom/huawei/hms/ads/en;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Landroid/content/Context;)V

    const/4 p3, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.en.AnonymousClass1 (com.huawei.hms.ads.en$1)
.class Lcom/huawei/hms/ads/en$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic I:Landroid/content/Context;

.field final synthetic V:Ljava/lang/String;

.field final synthetic Z:Lcom/huawei/hms/ads/en;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/en;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Landroid/content/Context;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/en$1;->Z:Lcom/huawei/hms/ads/en;

    iput-object p2, p0, Lcom/huawei/hms/ads/en$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p3, p0, Lcom/huawei/hms/ads/en$1;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/en$1;->I:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 7

    const-string v0, "JsbStartInterstitialAdActivity"

    if-nez p1, :cond_19

    iget-object p1, p0, Lcom/huawei/hms/ads/en$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/en$1;->Z:Lcom/huawei/hms/ads/en;

    invoke-static {v1}, Lcom/huawei/hms/ads/en;->Code(Lcom/huawei/hms/ads/en;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xbba

    invoke-static {p1, v1, v4, v2, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    const-string p1, "adContentData is null, start activity failed"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_19
    new-instance v1, Lcom/huawei/hms/ads/inter/data/a;

    invoke-direct {v1, p1}, Lcom/huawei/hms/ads/inter/data/a;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :try_start_1e
    new-instance p1, Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/huawei/hms/ads/en$1;->V:Ljava/lang/String;

    invoke-direct {p1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "customData"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "userId"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3a

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(Ljava/lang/String;)V

    :cond_3a
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_49

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/inter/data/c;->V(Ljava/lang/String;)V
    :try_end_43
    .catchall {:try_start_1e .. :try_end_43} :catchall_44

    goto :goto_49

    :catchall_44
    const-string p1, "content parse error"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_49
    :goto_49
    iget-object p1, p0, Lcom/huawei/hms/ads/en$1;->Z:Lcom/huawei/hms/ads/en;

    iget-object v0, p0, Lcom/huawei/hms/ads/en$1;->I:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lcom/huawei/hms/ads/en$a;

    iget-object v2, p0, Lcom/huawei/hms/ads/en$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v3, p0, Lcom/huawei/hms/ads/en$1;->Z:Lcom/huawei/hms/ads/en;

    invoke-static {v3}, Lcom/huawei/hms/ads/en;->V(Lcom/huawei/hms/ads/en;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/huawei/hms/ads/en$a;-><init>(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    iget-object p1, p0, Lcom/huawei/hms/ads/en$1;->Z:Lcom/huawei/hms/ads/en;

    iget-object v0, p0, Lcom/huawei/hms/ads/en$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/huawei/hms/ads/en;->Code(Lcom/huawei/hms/ads/en;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.en.a (com.huawei.hms.ads.en$a)
.class Lcom/huawei/hms/ads/en$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/inter/listeners/IInterstitialAdStatusListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Ljava/lang/String;

.field private V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/en$a;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p2, p0, Lcom/huawei/hms/ads/en$a;->Code:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onAdClicked()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 v1, 0x0

    const-string v2, "interstitial.cb.click"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/en$a;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/en$a;->Code:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public onAdClosed()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 v1, 0x0

    const-string v2, "interstitial.cb.close"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/en$a;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/en$a;->Code:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public onAdCompleted()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 v1, 0x0

    const-string v2, "interstitial.cb.completed"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/en$a;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/en$a;->Code:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public onAdError(II)V
    .registers 5

    new-instance p1, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 p2, 0x0

    const-string v0, "interstitial.cb.error"

    const/4 v1, 0x0

    invoke-direct {p1, v1, p2, v0}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/hms/ads/en$a;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v0, p0, Lcom/huawei/hms/ads/en$a;->Code:Ljava/lang/String;

    const/16 v1, 0x3e8

    invoke-static {p2, v0, v1, p1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public onAdShown()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 v1, 0x0

    const-string v2, "interstitial.cb.show"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/en$a;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/en$a;->Code:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public onLeftApp()V
    .registers 1

    return-void
.end method

.method public onRewarded()V
    .registers 1

    return-void
.end method
