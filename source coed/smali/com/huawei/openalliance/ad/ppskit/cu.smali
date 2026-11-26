###### Class com.huawei.openalliance.ad.ppskit.cu (com.huawei.openalliance.ad.ppskit.cu)
.class Lcom/huawei/openalliance/ad/ppskit/cu;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdPreRequest"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "preRequest"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 12

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p5

    if-eqz p5, :cond_e

    const-string p1, "CmdPreRequest"

    const-string p2, "in hms process, skip pre request."

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p4, "preReqType"

    invoke-virtual {p5, p4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p4

    const-string v0, "isTv"

    invoke-virtual {p5, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p5

    const/4 v0, 0x1

    if-eq p4, v0, :cond_24

    if-eqz p5, :cond_26

    :cond_24
    move-object v1, p2

    goto :goto_4e

    :cond_26
    const/4 p3, 0x2

    if-ne p4, p3, :cond_4d

    const-string p3, "preRequest"

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;-><init>()V

    invoke-virtual {p3}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Ljava/util/List;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p2

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;ILjava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    :cond_4d
    return-void

    :goto_4e
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p1

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdPreReq;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdPreReq;-><init>()V

    invoke-interface {p1, v1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdPreReq;)V

    return-void
.end method
