###### Class com.huawei.hms.ads.hk (com.huawei.hms.ads.hk)
.class public final enum Lcom/huawei/hms/ads/hk;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/huawei/hms/ads/hm;


# static fields
.field private static B:Z

.field private static final synthetic C:[Lcom/huawei/hms/ads/hk;

.field public static final enum Code:Lcom/huawei/hms/ads/hk;

.field public static final enum I:Lcom/huawei/hms/ads/hk;

.field public static final enum V:Lcom/huawei/hms/ads/hk;

.field public static final enum Z:Lcom/huawei/hms/ads/hk;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/huawei/hms/ads/hk;

    const-string v1, "VIDEO_CONTROLS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/hk;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/hms/ads/hk;->Code:Lcom/huawei/hms/ads/hk;

    new-instance v1, Lcom/huawei/hms/ads/hk;

    const-string v3, "CLOSE_AD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/hms/ads/hk;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/hms/ads/hk;->V:Lcom/huawei/hms/ads/hk;

    new-instance v3, Lcom/huawei/hms/ads/hk;

    const-string v5, "NOT_VISIBLE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/hms/ads/hk;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/hms/ads/hk;->I:Lcom/huawei/hms/ads/hk;

    new-instance v5, Lcom/huawei/hms/ads/hk;

    const-string v7, "OTHER"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/huawei/hms/ads/hk;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/huawei/hms/ads/hk;->Z:Lcom/huawei/hms/ads/hk;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/huawei/hms/ads/hk;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/huawei/hms/ads/hk;->C:[Lcom/huawei/hms/ads/hk;

    sput-boolean v2, Lcom/huawei/hms/ads/hk;->B:Z

    const-string v0, "com.iab.omid.library.huawei.adsession.FriendlyObstructionPurpose"

    invoke-static {v0}, Lcom/huawei/hms/ads/hb;->Code(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/hms/ads/hk;->B:Z

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static Code(Lcom/huawei/hms/ads/hk;)Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;
    .registers 3

    sget-boolean v0, Lcom/huawei/hms/ads/hk;->B:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    sget-object v0, Lcom/huawei/hms/ads/hk$1;->Code:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_23

    const/4 v0, 0x2

    if-eq p0, v0, :cond_20

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1a

    return-object v1

    :cond_1a
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;->OTHER:Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;

    return-object p0

    :cond_1d
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;->NOT_VISIBLE:Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;

    return-object p0

    :cond_20
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;->CLOSE_AD:Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;

    return-object p0

    :cond_23
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;->VIDEO_CONTROLS:Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;

    return-object p0

    :cond_26
    return-object v1
.end method

.method public static Code()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/hms/ads/hk;->B:Z

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/hms/ads/hk;
    .registers 2

    const-class v0, Lcom/huawei/hms/ads/hk;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/hms/ads/hk;

    return-object p0
.end method

.method public static values()[Lcom/huawei/hms/ads/hk;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/hk;->C:[Lcom/huawei/hms/ads/hk;

    invoke-virtual {v0}, [Lcom/huawei/hms/ads/hk;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/hms/ads/hk;

    return-object v0
.end method

###### Class com.huawei.hms.ads.hk.AnonymousClass1 (com.huawei.hms.ads.hk$1)
.class synthetic Lcom/huawei/hms/ads/hk$1;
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

    invoke-static {}, Lcom/huawei/hms/ads/hk;->values()[Lcom/huawei/hms/ads/hk;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/hms/ads/hk$1;->Code:[I

    :try_start_9
    sget-object v1, Lcom/huawei/hms/ads/hk;->Code:Lcom/huawei/hms/ads/hk;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/hms/ads/hk$1;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/hk;->V:Lcom/huawei/hms/ads/hk;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/hms/ads/hk$1;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/hk;->I:Lcom/huawei/hms/ads/hk;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/hms/ads/hk$1;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/hk;->Z:Lcom/huawei/hms/ads/hk;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method
