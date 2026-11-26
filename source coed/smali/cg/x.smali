###### Class cg.x (cg.x)
.class public final Lcg/x;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/e;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lah/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lcg/x;->a:Lcc/n;

    return-void
.end method

.method public static a([B)[B
    .registers 7

    array-length v0, p0

    new-array v0, v0, [B

    sget-object v1, Lcg/x;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[B

    array-length v3, p0

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[B

    array-length v1, v1

    rem-int/2addr v3, v1

    aget-object v1, v2, v3

    array-length v2, p0

    const/4 v3, 0x0

    :goto_20
    if-ge v3, v2, :cond_30

    aget-byte v4, p0, v3

    array-length v5, v1

    rem-int v5, v3, v5

    aget-byte v5, v1, v5

    xor-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_30
    return-object v0
.end method
