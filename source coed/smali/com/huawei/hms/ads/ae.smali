###### Class com.huawei.hms.ads.ae (com.huawei.hms.ads.ae)
.class public Lcom/huawei/hms/ads/ae;
.super Lcom/huawei/hms/ads/ag;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbAdClick"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.action.click"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ae;Lcom/huawei/openalliance/ad/uriaction/q;Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/Integer;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/huawei/hms/ads/ae;->Code(Lcom/huawei/openalliance/ad/uriaction/q;Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/Integer;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/uriaction/q;Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/Integer;)V
    .registers 15

    if-nez p5, :cond_7

    const/16 p5, 0xc

    const/16 v6, 0xc

    goto :goto_c

    :cond_7
    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    move v6, p5

    :goto_c
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p5, v0, v1

    const-string p5, "JsbAdClick"

    const-string v1, "source = %s"

    invoke-static {p5, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v5

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p2

    move-object v1, p3

    move-object v8, p4

    invoke-static/range {v0 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;IILjava/lang/String;ILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    return-void
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 13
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

    const-string v0, "JsbAdClick"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "adType"

    const/4 v1, -0x1

    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    new-instance v2, Lcom/huawei/hms/ads/ae$1;

    move-object v3, p0

    move-object v5, p1

    move-object v7, p2

    move-object v8, p3

    invoke-direct/range {v2 .. v8}, Lcom/huawei/hms/ads/ae$1;-><init>(Lcom/huawei/hms/ads/ae;ILandroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    const/4 p1, 0x1

    invoke-virtual {p0, v5, v7, p1, v2}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ae.AnonymousClass1 (com.huawei.hms.ads.ae$1)
.class Lcom/huawei/hms/ads/ae$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic B:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic C:Lcom/huawei/hms/ads/ae;

.field final synthetic Code:I

.field final synthetic I:Lorg/json/JSONObject;

.field final synthetic V:Landroid/content/Context;

.field final synthetic Z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ae;ILandroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/hms/ads/ae$1;->C:Lcom/huawei/hms/ads/ae;

    iput p2, p0, Lcom/huawei/hms/ads/ae$1;->Code:I

    iput-object p3, p0, Lcom/huawei/hms/ads/ae$1;->V:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/hms/ads/ae$1;->I:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/huawei/hms/ads/ae$1;->Z:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/hms/ads/ae$1;->B:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 11

    const-string v0, "JsbAdClick"

    if-eqz p1, :cond_b9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v1

    if-eqz v1, :cond_b6

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "appId"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "thirdId"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->L()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, p0, Lcom/huawei/hms/ads/ae$1;->Code:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_64

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v1

    if-eqz v1, :cond_64

    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/huawei/openalliance/ad/inter/data/u;-><init>(Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;)V

    const-string v3, "linked_custom_show_id"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->H()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "linked_custom_linked_video_mode"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->G()Z

    move-result v3

    if-eqz v3, :cond_54

    const-string v3, "true"

    goto :goto_56

    :cond_54
    const-string v3, "false"

    :goto_56
    const-string v4, "linked_custom_return_ad_direct"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "linked_custom_mute_state"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_64
    iget-object v1, p0, Lcom/huawei/hms/ads/ae$1;->C:Lcom/huawei/hms/ads/ae;

    iget-object v3, p0, Lcom/huawei/hms/ads/ae$1;->V:Landroid/content/Context;

    invoke-virtual {v1, v3}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1, v2}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v1

    if-eqz v1, :cond_ae

    iget-object v1, p0, Lcom/huawei/hms/ads/ae$1;->C:Lcom/huawei/hms/ads/ae;

    invoke-virtual {v1, p1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v1

    if-eqz v1, :cond_a6

    iget-object v0, p0, Lcom/huawei/hms/ads/ae$1;->C:Lcom/huawei/hms/ads/ae;

    iget-object v1, p0, Lcom/huawei/hms/ads/ae$1;->I:Lorg/json/JSONObject;

    const-string v2, "versionCode"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ag;->S(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Code(Z)V

    iget-object v3, p0, Lcom/huawei/hms/ads/ae$1;->C:Lcom/huawei/hms/ads/ae;

    iget-object v5, p0, Lcom/huawei/hms/ads/ae$1;->V:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/hms/ads/ae$1;->Z:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/huawei/hms/ads/ag;->C(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v7

    iget-object v0, p0, Lcom/huawei/hms/ads/ae$1;->C:Lcom/huawei/hms/ads/ae;

    iget-object v1, p0, Lcom/huawei/hms/ads/ae$1;->Z:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ag;->B(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    move-object v6, p1

    invoke-static/range {v3 .. v8}, Lcom/huawei/hms/ads/ae;->Code(Lcom/huawei/hms/ads/ae;Lcom/huawei/openalliance/ad/uriaction/q;Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/Integer;)V

    goto :goto_b6

    :cond_a6
    const-string p1, "ad is not in whitelist"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbbc

    goto :goto_c0

    :cond_ae
    const-string p1, "fail open land page"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbbb

    goto :goto_c0

    :cond_b6
    :goto_b6
    const/16 p1, 0x3e8

    goto :goto_c0

    :cond_b9
    const-string p1, "ad not exist"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbba

    :goto_c0
    iget-object v0, p0, Lcom/huawei/hms/ads/ae$1;->B:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/ae$1;->C:Lcom/huawei/hms/ads/ae;

    iget-object v1, v1, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, p1, v2, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
