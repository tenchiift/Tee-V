###### Class com.huawei.openalliance.ad.ppskit.pd (com.huawei.openalliance.ad.ppskit.pd)
.class public Lcom/huawei/openalliance/ad/ppskit/pd;
.super Lcom/huawei/openalliance/ad/ppskit/pc;


# static fields
.field private static final a:Ljava/lang/String; = "DoubleDataConverter"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/pc;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic a(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/pd;->b(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/String;)Ljava/lang/Double;
    .registers 6

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-string v1, "DoubleDataConverter"

    :try_start_8
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1
    :try_end_10
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_10} :catch_17
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_10} :catch_11

    return-object p1

    :catch_11
    const-string p1, "convertStringToData Exception"

    :goto_13
    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :catch_17
    const-string p1, "convertStringToData NumberFormatException"

    goto :goto_13
.end method
