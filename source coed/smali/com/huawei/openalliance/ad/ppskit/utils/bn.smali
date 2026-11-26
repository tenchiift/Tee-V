###### Class com.huawei.openalliance.ad.ppskit.utils.bn (com.huawei.openalliance.ad.ppskit.utils.bn)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bn;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(I)Z
    .registers 5

    const/4 v0, 0x5

    const/16 v1, 0x8

    const/4 v2, 0x2

    const/4 v3, 0x3

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/q;->a([II)Z

    move-result p0

    return p0
.end method

.method public static b(I)Z
    .registers 6

    const/16 v0, 0x8

    const/16 v1, 0x9

    const/4 v2, 0x1

    const/4 v3, 0x4

    const/4 v4, 0x3

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/q;->a([II)Z

    move-result p0

    return p0
.end method

.method public static c(I)Z
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x9

    const/4 v2, 0x1

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/q;->a([II)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0
.end method

.method public static d(I)Z
    .registers 3

    const/4 v0, 0x2

    const/4 v1, 0x5

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/q;->a([II)Z

    move-result p0

    return p0
.end method

.method public static e(I)Z
    .registers 3

    const/4 v0, 0x1

    const/16 v1, 0x9

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/q;->a([II)Z

    move-result p0

    return p0
.end method
