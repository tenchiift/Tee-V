###### Class com.huawei.hms.ads.ek (com.huawei.hms.ads.ek)
.class public Lcom/huawei/hms/ads/ek;
.super Lcom/huawei/hms/ads/af;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.placement.request"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/af;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 12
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

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "slotId"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "mediaContent"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "deviceType"

    const/4 v4, 0x4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "maxCount"

    const/4 v5, 0x1

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "maxDuration"

    const/16 v6, 0x12c

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, p1, p2}, Lcom/huawei/hms/ads/af;->V(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v5

    new-instance v6, Lcom/huawei/openalliance/ad/inter/o$a;

    invoke-direct {v6, p1}, Lcom/huawei/openalliance/ad/inter/o$a;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(Z)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v6

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/huawei/openalliance/ad/inter/o$a;->Code([Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v6

    invoke-virtual {v6, v3}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(I)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v2

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v2

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/af;->I(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/o$a;->Code()Lcom/huawei/openalliance/ad/inter/o;

    move-result-object p2

    if-lez v0, :cond_6b

    new-instance v0, Lcom/huawei/hms/ads/ek$a;

    iget-object v2, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    invoke-direct {v0, p1, v1, p3, v2}, Lcom/huawei/hms/ads/ek$a;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/listeners/p;)V

    return-void

    :cond_6b
    new-instance v2, Lcom/huawei/hms/ads/ek$a;

    iget-object v3, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    if-lez v4, :cond_78

    invoke-direct {v2, p1, v1, p3, v3}, Lcom/huawei/hms/ads/ek$a;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V

    invoke-virtual {p2, v2, v0}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/listeners/p;I)V

    return-void

    :cond_78
    invoke-direct {v2, p1, v1, p3, v3}, Lcom/huawei/hms/ads/ek$a;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V

    invoke-virtual {p2, v2, v0, v4}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/listeners/p;II)V

    return-void
.end method

###### Class com.huawei.hms.ads.ek.a (com.huawei.hms.ads.ek$a)
.class Lcom/huawei/hms/ads/ek$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Ljava/lang/String;

.field private I:Ljava/lang/String;

.field private V:Landroid/content/Context;

.field private Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/hms/ads/ek$a;->Code:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/hms/ads/ek$a;->V:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/ek$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p4, p0, Lcom/huawei/hms/ads/ek$a;->I:Ljava/lang/String;

    return-void
.end method

.method private Code(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/h;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/jsb/inner/data/H5Ad;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    if-eqz p1, :cond_2f

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2f

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/data/h;

    if-eqz v1, :cond_12

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    if-eqz v1, :cond_12

    new-instance v2, Lcom/huawei/hms/ads/jsb/inner/data/H5Ad;

    invoke-direct {v2, v1}, Lcom/huawei/hms/ads/jsb/inner/data/H5Ad;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_2f
    return-object v0
.end method


# virtual methods
.method public Code(Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/h;",
            ">;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/16 v1, 0x3ed

    const-string v2, " ads map is empty."

    const-string v3, "JsbReqPlacementAd"

    const/4 v4, 0x1

    if-eqz p1, :cond_3b

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v5

    if-lez v5, :cond_3b

    iget-object v5, p0, Lcom/huawei/hms/ads/ek$a;->Code:Ljava/lang/String;

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ek$a;->Code(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_30

    iget-object v0, p0, Lcom/huawei/hms/ads/ek$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/ek$a;->I:Ljava/lang/String;

    const/16 v2, 0x3e8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, v2, p1, v4}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void

    :cond_30
    invoke-static {v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ek$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/ek$a;->I:Ljava/lang/String;

    invoke-static {p1, v2, v1, v0, v4}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void

    :cond_3b
    invoke-static {v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ek$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/ek$a;->I:Ljava/lang/String;

    invoke-static {p1, v2, v1, v0, v4}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

.method public I(I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ek$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/ek$a;->I:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/bs;->Code(I)I

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, p1, v2, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
