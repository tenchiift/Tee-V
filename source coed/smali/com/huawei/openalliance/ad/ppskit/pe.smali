###### Class com.huawei.openalliance.ad.ppskit.pe (com.huawei.openalliance.ad.ppskit.pe)
.class public Lcom/huawei/openalliance/ad/ppskit/pe;
.super Lcom/huawei/openalliance/ad/ppskit/pc;


# static fields
.field private static final a:Ljava/lang/String; = "FloatDataConverter"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/pc;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic a(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/pe;->b(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/String;)Ljava/lang/Float;
    .registers 4

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-string v1, "FloatDataConverter"

    :try_start_7
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1
    :try_end_f
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_f} :catch_16
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_f} :catch_10

    return-object p1

    :catch_10
    const-string p1, "convertStringToData Exception"

    :goto_12
    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :catch_16
    const-string p1, "convertStringToData NumberFormatException"

    goto :goto_12
.end method
