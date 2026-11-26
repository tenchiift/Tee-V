###### Class com.huawei.openalliance.ad.uriaction.l (com.huawei.openalliance.ad.uriaction.l)
.class public Lcom/huawei/openalliance/ad/uriaction/l;
.super Lcom/huawei/openalliance/ad/uriaction/q;


# static fields
.field private static final C:Ljava/lang/String; = "arContentVertify"

.field private static final S:Ljava/lang/String; = "1"

.field private static final V:Ljava/lang/String; = "OpenArAction"


# instance fields
.field Code:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/uriaction/q;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/uriaction/l;->Code:Ljava/util/Map;

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 8

    const-string v0, "OpenArAction"

    const-string v1, "result:"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_9
    const-string v3, "content"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "templateId"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "slotid"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "apiVer"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/b;

    move-result-object v3

    const-string v4, "arContentVertify"

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-class v5, Ljava/lang/String;

    invoke-virtual {v3, v4, v2, v5}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ipc/CallResult;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_64

    const-string v1, "1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_64

    const/4 p1, 0x1

    return p1

    :cond_64
    iget-object v1, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, p1, v2}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    :try_end_6d
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_6d} :catch_6e

    goto :goto_73

    :catch_6e
    const-string p1, "isArContentPrepared JSONException"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_73
    const/4 p1, 0x0

    return p1
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/uriaction/l;->Code:Ljava/util/Map;

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ck;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Z

    move-result p1

    if-eqz p1, :cond_11

    const-string p1, "arDetail"

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/uriaction/q;->Code(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_11
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public Code()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v1, "OpenArAction"

    if-nez v0, :cond_1a

    const-string v0, "contentRecord is null"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "contentNull"

    const-string v3, ""

    invoke-static {v0, v3, v1, v2}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/uriaction/q;->V()Z

    move-result v0

    return v0

    :cond_1a
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/uriaction/l;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, "ar content is not prepared"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/uriaction/q;->V()Z

    move-result v0

    return v0

    :cond_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/uriaction/l;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v0

    return v0
.end method
