###### Class com.huawei.openalliance.ad.ppskit.constant.fy (com.huawei.openalliance.ad.ppskit.constant.fy)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/constant/fy;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

.field private static final synthetic d:[Lcom/huawei/openalliance/ad/ppskit/constant/fy;


# instance fields
.field private c:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    const-string v1, "2.0"

    const-string v2, "VAST_20"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/constant/fy;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    const-string v2, "3.0"

    const-string v4, "VAST_30"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/constant/fy;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->b:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->d:[Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->c:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/constant/fy;
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->values()[Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_18

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    return-object v3

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_18
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->b:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/constant/fy;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/constant/fy;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->d:[Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/constant/fy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    return-object v0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->c:Ljava/lang/String;

    return-object v0
.end method
