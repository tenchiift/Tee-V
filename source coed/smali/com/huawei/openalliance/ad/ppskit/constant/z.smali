###### Class com.huawei.openalliance.ad.ppskit.constant.z (com.huawei.openalliance.ad.ppskit.constant.z)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/constant/z;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/constant/z;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/constant/z;

.field private static final synthetic d:[Lcom/huawei/openalliance/ad/ppskit/constant/z;


# instance fields
.field private c:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/constant/z;

    const-string v1, ".glb"

    const-string v2, "AR_GLB"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/constant/z;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/z;->a:Lcom/huawei/openalliance/ad/ppskit/constant/z;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/constant/z;

    const-string v2, ".gltf"

    const-string v4, "AR_GLTF"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/constant/z;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/z;->b:Lcom/huawei/openalliance/ad/ppskit/constant/z;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/huawei/openalliance/ad/ppskit/constant/z;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/constant/z;->d:[Lcom/huawei/openalliance/ad/ppskit/constant/z;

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

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/constant/z;->c:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Z
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/z;->a:Lcom/huawei/openalliance/ad/ppskit/constant/z;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/constant/z;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/z;->b:Lcom/huawei/openalliance/ad/ppskit/constant/z;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/constant/z;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_2a

    :cond_29
    return v1

    :cond_2a
    :goto_2a
    const/4 p0, 0x1

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/constant/z;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/constant/z;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/constant/z;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/constant/z;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/z;->d:[Lcom/huawei/openalliance/ad/ppskit/constant/z;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/constant/z;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/constant/z;

    return-object v0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/constant/z;->c:Ljava/lang/String;

    return-object v0
.end method
