###### Class com.huawei.openalliance.ad.ppskit.utils.dk (com.huawei.openalliance.ad.ppskit.utils.dk)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/dk;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cg;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/dk;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dk;->a:Ljava/lang/String;

    return-object p0

    :cond_f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/dk;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dk;->a:Ljava/lang/String;

    return-object p0

    :cond_1e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dq;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dk;->a:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2d

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dk;->a:Ljava/lang/String;

    return-object p0

    :cond_2d
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dk;->a:Ljava/lang/String;

    return-object p0
.end method
