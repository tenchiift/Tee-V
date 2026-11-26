###### Class com.huawei.openalliance.ad.ppskit.oz (com.huawei.openalliance.ad.ppskit.oz)
.class public Lcom/huawei/openalliance/ad/ppskit/oz;
.super Lcom/huawei/openalliance/ad/ppskit/ox;


# static fields
.field private static final a:Ljava/lang/String; = "JsonBeanConverter"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ox;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "application/json"

    return-object v0
.end method

.method public a(Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_7

    :try_start_2
    const-string p1, ""

    return-object p1

    :catch_5
    move-exception p1

    goto :goto_c

    :cond_7
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_b} :catch_5

    return-object p1

    :goto_c
    const-string v0, "JsonBeanConverter"

    const-string v1, "convert json JSONException!"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    throw p1
.end method
