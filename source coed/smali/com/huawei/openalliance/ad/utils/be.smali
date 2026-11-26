###### Class com.huawei.openalliance.ad.utils.be (com.huawei.openalliance.ad.utils.be)
.class public Lcom/huawei/openalliance/ad/utils/be;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "HUAApi"

.field private static final V:Ljava/lang/String; = "handleUriAction"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ILjava/lang/Class;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            "I",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_b

    const-string p0, "HUAApi"

    const-string p1, "contentRecord is null"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_b
    new-instance v1, Lcom/huawei/openalliance/ad/utils/be$1;

    invoke-direct {v1, p1, p2, p0, p3}, Lcom/huawei/openalliance/ad/utils/be$1;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;ILandroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lorg/json/JSONObject;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/be;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lorg/json/JSONObject;
    .registers 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "show_id_ext"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "user_id_key"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->at()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "custom_data_key"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->as()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_21

    return-object v0

    :catchall_21
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "HUAApi"

    const-string v2, "getParamContent ex:%s"

    invoke-static {p0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.utils.be.AnonymousClass1 (com.huawei.openalliance.ad.utils.be$1)
.class final Lcom/huawei/openalliance/ad/utils/be$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field final synthetic I:Landroid/content/Context;

.field final synthetic V:I

.field final synthetic Z:Ljava/lang/Class;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;ILandroid/content/Context;Ljava/lang/Class;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/be$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput p2, p0, Lcom/huawei/openalliance/ad/utils/be$1;->V:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/utils/be$1;->I:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/utils/be$1;->Z:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "content_id"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/be$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "templateId"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/be$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "slotid"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/be$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "apiVer"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/be$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "click_action_type"

    iget v2, p0, Lcom/huawei/openalliance/ad/utils/be$1;->V:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "param_content_ext"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/be$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/be;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/be$1;->I:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/b;

    move-result-object v1

    const-string v2, "handleUriAction"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/utils/be$1;->Z:Ljava/lang/Class;

    invoke-virtual {v1, v2, v0, v3}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ipc/CallResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v0
    :try_end_59
    .catchall {:try_start_0 .. :try_end_59} :catchall_5a

    return-object v0

    :catchall_5a
    const-string v0, "HUAApi"

    const-string v1, "handle harmony service enter action fail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method
