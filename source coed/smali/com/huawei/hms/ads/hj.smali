###### Class com.huawei.hms.ads.hj (com.huawei.hms.ads.hj)
.class public final enum Lcom/huawei/hms/ads/hj;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/huawei/hms/ads/hm;


# static fields
.field private static final synthetic B:[Lcom/huawei/hms/ads/hj;

.field public static final enum Code:Lcom/huawei/hms/ads/hj;

.field private static final I:Z

.field public static final enum V:Lcom/huawei/hms/ads/hj;


# instance fields
.field private final Z:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lcom/huawei/hms/ads/hj;

    const-string v1, "generic"

    const-string v2, "GENERIC"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/hms/ads/hj;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/hms/ads/hj;->Code:Lcom/huawei/hms/ads/hj;

    new-instance v1, Lcom/huawei/hms/ads/hj;

    const-string v2, "video"

    const-string v4, "VIDEO"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/hms/ads/hj;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/hms/ads/hj;->V:Lcom/huawei/hms/ads/hj;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/huawei/hms/ads/hj;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Lcom/huawei/hms/ads/hj;->B:[Lcom/huawei/hms/ads/hj;

    const-string v0, "com.iab.omid.library.huawei.adsession.ErrorType"

    invoke-static {v0}, Lcom/huawei/hms/ads/hb;->Code(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/hms/ads/hj;->I:Z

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

    iput-object p3, p0, Lcom/huawei/hms/ads/hj;->Z:Ljava/lang/String;

    return-void
.end method

.method public static Code(Lcom/huawei/hms/ads/hj;)Lcom/iab/omid/library/huawei/adsession/ErrorType;
    .registers 3

    sget-boolean v0, Lcom/huawei/hms/ads/hj;->I:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/huawei/hms/ads/hj$1;->Code:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_17

    const/4 v0, 0x2

    if-eq p0, v0, :cond_14

    return-object v1

    :cond_14
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ErrorType;->VIDEO:Lcom/iab/omid/library/huawei/adsession/ErrorType;

    return-object p0

    :cond_17
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ErrorType;->GENERIC:Lcom/iab/omid/library/huawei/adsession/ErrorType;

    return-object p0

    :cond_1a
    return-object v1
.end method

.method public static Code()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/hms/ads/hj;->I:Z

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/hms/ads/hj;
    .registers 2

    const-class v0, Lcom/huawei/hms/ads/hj;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/hms/ads/hj;

    return-object p0
.end method

.method public static values()[Lcom/huawei/hms/ads/hj;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/hj;->B:[Lcom/huawei/hms/ads/hj;

    invoke-virtual {v0}, [Lcom/huawei/hms/ads/hj;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/hms/ads/hj;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/hj;->Z:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.hms.ads.hj.AnonymousClass1 (com.huawei.hms.ads.hj$1)
.class synthetic Lcom/huawei/hms/ads/hj$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic Code:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/hj;->values()[Lcom/huawei/hms/ads/hj;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/hms/ads/hj$1;->Code:[I

    :try_start_9
    sget-object v1, Lcom/huawei/hms/ads/hj;->Code:Lcom/huawei/hms/ads/hj;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/hms/ads/hj$1;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/hj;->V:Lcom/huawei/hms/ads/hj;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method
