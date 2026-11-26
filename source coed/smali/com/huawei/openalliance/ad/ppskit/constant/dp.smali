###### Class com.huawei.openalliance.ad.ppskit.constant.dp (com.huawei.openalliance.ad.ppskit.constant.dp)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/constant/dp;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/constant/dp;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/constant/dp;

.field private static final synthetic d:[Lcom/huawei/openalliance/ad/ppskit/constant/dp;


# instance fields
.field private final c:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    const-string v1, "NEED_CONSENT"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/constant/dp;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/dp;->a:Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    const-string v4, "NOT_NEED_CONSENT"

    const/4 v5, 0x2

    invoke-direct {v1, v4, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/constant/dp;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/dp;->b:Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    new-array v4, v5, [Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    aput-object v0, v4, v2

    aput-object v1, v4, v3

    sput-object v4, Lcom/huawei/openalliance/ad/ppskit/constant/dp;->d:[Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/constant/dp;->c:I

    return-void
.end method

.method public static a(I)Lcom/huawei/openalliance/ad/ppskit/constant/dp;
    .registers 2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_6

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/constant/dp;->a:Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    return-object p0

    :cond_6
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/constant/dp;->b:Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/constant/dp;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/constant/dp;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/dp;->d:[Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/constant/dp;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/constant/dp;

    return-object v0
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/constant/dp;->c:I

    return v0
.end method
