###### Class com.huawei.openalliance.ad.ppskit.qs (com.huawei.openalliance.ad.ppskit.qs)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/qs;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/qs;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/qs;

.field public static final enum c:Lcom/huawei/openalliance/ad/ppskit/qs;

.field private static d:Z

.field private static final synthetic f:[Lcom/huawei/openalliance/ad/ppskit/qs;


# instance fields
.field private final e:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/qs;

    const-string v1, "native"

    const-string v2, "NATIVE"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/qs;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/qs;->a:Lcom/huawei/openalliance/ad/ppskit/qs;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/qs;

    const-string v2, "javascript"

    const-string v4, "JAVASCRIPT"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/qs;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/qs;->b:Lcom/huawei/openalliance/ad/ppskit/qs;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/qs;

    const-string v4, "none"

    const-string v6, "NONE"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/huawei/openalliance/ad/ppskit/qs;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/qs;->c:Lcom/huawei/openalliance/ad/ppskit/qs;

    const/4 v4, 0x3

    new-array v4, v4, [Lcom/huawei/openalliance/ad/ppskit/qs;

    aput-object v0, v4, v3

    aput-object v1, v4, v5

    aput-object v2, v4, v7

    sput-object v4, Lcom/huawei/openalliance/ad/ppskit/qs;->f:[Lcom/huawei/openalliance/ad/ppskit/qs;

    sput-boolean v3, Lcom/huawei/openalliance/ad/ppskit/qs;->d:Z

    const-string v0, "com.iab.omid.library.huawei.adsession.Owner"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qs;->d:Z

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

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/qs;->e:Ljava/lang/String;

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/qs;)Lcom/iab/omid/library/huawei/adsession/Owner;
    .registers 3

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qs;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qs$1;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x3

    if-eq p0, v0, :cond_17

    return-object v1

    :cond_17
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/Owner;->NONE:Lcom/iab/omid/library/huawei/adsession/Owner;

    return-object p0

    :cond_1a
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/Owner;->JAVASCRIPT:Lcom/iab/omid/library/huawei/adsession/Owner;

    return-object p0

    :cond_1d
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/Owner;->NATIVE:Lcom/iab/omid/library/huawei/adsession/Owner;

    return-object p0

    :cond_20
    return-object v1
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qs;->d:Z

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/qs;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/qs;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/qs;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/qs;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qs;->f:[Lcom/huawei/openalliance/ad/ppskit/qs;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/qs;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/qs;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qs;->e:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.qs.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.qs$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/qs$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qs;->values()[Lcom/huawei/openalliance/ad/ppskit/qs;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/qs$1;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qs;->a:Lcom/huawei/openalliance/ad/ppskit/qs;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qs$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qs;->b:Lcom/huawei/openalliance/ad/ppskit/qs;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qs$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qs;->c:Lcom/huawei/openalliance/ad/ppskit/qs;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method
