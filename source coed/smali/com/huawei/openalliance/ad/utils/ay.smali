###### Class com.huawei.openalliance.ad.utils.ay (com.huawei.openalliance.ad.utils.ay)
.class public abstract Lcom/huawei/openalliance/ad/utils/ay;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "SwUt"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Ljava/lang/String;I)Ljava/lang/Integer;
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static Code(Ljava/lang/String;II)Ljava/lang/Integer;
    .registers 6

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1d

    if-gez p2, :cond_a

    goto :goto_1d

    :cond_a
    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    add-int/lit8 v2, p2, 0x1

    if-ge v0, v2, :cond_16

    return-object v1

    :cond_16
    aget-object p0, p0, p2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/ay;->V(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_1d
    :goto_1d
    return-object v1
.end method

.method private static V(Ljava/lang/String;I)Ljava/lang/Integer;
    .registers 6

    const-string v0, "getSwh "

    const-string v1, "SwUt"

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_33

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v2, p1, :cond_12

    goto :goto_33

    :cond_12
    add-int/lit8 v2, p1, 0x1

    :try_start_14
    invoke-virtual {p0, p1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_20
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_20} :catch_23
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_20} :catch_21

    return-object p0

    :catch_21
    move-exception p0

    goto :goto_24

    :catch_23
    move-exception p0

    :goto_24
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_33
    :goto_33
    return-object v3
.end method
