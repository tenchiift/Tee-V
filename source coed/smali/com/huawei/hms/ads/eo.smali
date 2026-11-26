###### Class com.huawei.hms.ads.eo (com.huawei.hms.ads.eo)
.class public Lcom/huawei/hms/ads/eo;
.super Lcom/huawei/hms/ads/ag;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.activity.reward"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/eo;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/eo;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/hms/ads/ag;->V(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/eo;)Ljava/lang/String;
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

    new-instance v0, Lcom/huawei/hms/ads/eo$1;

    invoke-direct {v0, p0, p3, p2, p1}, Lcom/huawei/hms/ads/eo$1;-><init>(Lcom/huawei/hms/ads/eo;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Landroid/content/Context;)V

    const/4 p3, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.eo.AnonymousClass1 (com.huawei.hms.ads.eo$1)
.class Lcom/huawei/hms/ads/eo$1;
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

.field final synthetic Z:Lcom/huawei/hms/ads/eo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/eo;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Landroid/content/Context;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/eo$1;->Z:Lcom/huawei/hms/ads/eo;

    iput-object p2, p0, Lcom/huawei/hms/ads/eo$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p3, p0, Lcom/huawei/hms/ads/eo$1;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/eo$1;->I:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 10

    const-string v0, "JsbStartRewardAdActivity"

    const/4 v1, 0x1

    if-nez p1, :cond_19

    const-string p1, "adContentData is null, start activity failed"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/eo$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v0, p0, Lcom/huawei/hms/ads/eo$1;->Z:Lcom/huawei/hms/ads/eo;

    invoke-static {v0}, Lcom/huawei/hms/ads/eo;->Code(Lcom/huawei/hms/ads/eo;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xbba

    const/4 v3, 0x0

    invoke-static {p1, v0, v2, v3, v1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void

    :cond_19
    new-instance v2, Lcom/huawei/openalliance/ad/inter/data/r;

    invoke-direct {v2, p1}, Lcom/huawei/openalliance/ad/inter/data/r;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    const/4 p1, 0x0

    :try_start_1f
    new-instance v3, Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/huawei/hms/ads/eo$1;->V:Ljava/lang/String;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "customData"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "userId"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "muted"

    invoke-virtual {v3, v6, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v7, "audioFocusType"

    invoke-virtual {v3, v7, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_47

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(Ljava/lang/String;)V

    :cond_47
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_50

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/inter/data/c;->V(Ljava/lang/String;)V

    :cond_50
    if-eq v3, v1, :cond_57

    const/4 v1, 0x2

    if-eq v3, v1, :cond_57

    if-nez v3, :cond_5a

    :cond_57
    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(I)V

    :cond_5a
    invoke-virtual {v2, v6}, Lcom/huawei/openalliance/ad/inter/data/r;->a_(Z)V
    :try_end_5d
    .catchall {:try_start_1f .. :try_end_5d} :catchall_5e

    goto :goto_63

    :catchall_5e
    const-string v1, "content parse error"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_63
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/r;->B()Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/eo$1;->Z:Lcom/huawei/hms/ads/eo;

    iget-object v3, p0, Lcom/huawei/hms/ads/eo$1;->I:Landroid/content/Context;

    invoke-virtual {v1, v3}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    new-instance v3, Lcom/huawei/hms/ads/eo$a;

    iget-object v4, p0, Lcom/huawei/hms/ads/eo$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v5, p0, Lcom/huawei/hms/ads/eo$1;->Z:Lcom/huawei/hms/ads/eo;

    invoke-static {v5}, Lcom/huawei/hms/ads/eo;->V(Lcom/huawei/hms/ads/eo;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5, v0}, Lcom/huawei/hms/ads/eo$a;-><init>(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/RewardItem;)V

    invoke-virtual {v2, v1, v3}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/listeners/g;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/eo$1;->Z:Lcom/huawei/hms/ads/eo;

    iget-object v1, p0, Lcom/huawei/hms/ads/eo$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-static {v0, v1, p1}, Lcom/huawei/hms/ads/eo;->Code(Lcom/huawei/hms/ads/eo;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.eo.a (com.huawei.hms.ads.eo$a)
.class Lcom/huawei/hms/ads/eo$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/g;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field Code:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

.field private I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private V:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/RewardItem;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/inter/data/RewardItem;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/huawei/hms/ads/eo$a;->Code:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    iput-object p1, p0, Lcom/huawei/hms/ads/eo$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p2, p0, Lcom/huawei/hms/ads/eo$a;->V:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public B()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    iget-object v1, p0, Lcom/huawei/hms/ads/eo$a;->Code:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    const/4 v2, 0x0

    const-string v3, "reward.cb.reward"

    invoke-direct {v0, v1, v2, v3}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/eo$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/eo$a;->V:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public Code()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 v1, 0x0

    const-string v2, "reward.cb.show"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/eo$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/eo$a;->V:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public Code(II)V
    .registers 5

    new-instance p1, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 p2, 0x0

    const-string v0, "reward.cb.error"

    const/4 v1, 0x0

    invoke-direct {p1, v1, p2, v0}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/hms/ads/eo$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v0, p0, Lcom/huawei/hms/ads/eo$a;->V:Ljava/lang/String;

    const/16 v1, 0x3e8

    invoke-static {p2, v0, v1, p1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public I()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 v1, 0x0

    const-string v2, "reward.cb.completed"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/eo$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/eo$a;->V:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public V()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 v1, 0x0

    const-string v2, "reward.cb.click"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/eo$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/eo$a;->V:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method

.method public Z()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    const/4 v1, 0x0

    const-string v2, "reward.cb.close"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/eo$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/eo$a;->V:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method
