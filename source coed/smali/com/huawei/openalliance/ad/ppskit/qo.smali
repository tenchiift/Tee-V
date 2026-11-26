###### Class com.huawei.openalliance.ad.ppskit.qo (com.huawei.openalliance.ad.ppskit.qo)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/qo;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/qo;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/qo;

.field public static final enum c:Lcom/huawei/openalliance/ad/ppskit/qo;

.field public static final enum d:Lcom/huawei/openalliance/ad/ppskit/qo;

.field private static e:Z

.field private static final synthetic f:[Lcom/huawei/openalliance/ad/ppskit/qo;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/qo;

    const-string v1, "VIDEO_CONTROLS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/qo;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/qo;->a:Lcom/huawei/openalliance/ad/ppskit/qo;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/qo;

    const-string v3, "CLOSE_AD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/qo;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/qo;->b:Lcom/huawei/openalliance/ad/ppskit/qo;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/qo;

    const-string v5, "NOT_VISIBLE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/qo;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/qo;->c:Lcom/huawei/openalliance/ad/ppskit/qo;

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/qo;

    const-string v7, "OTHER"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/huawei/openalliance/ad/ppskit/qo;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/huawei/openalliance/ad/ppskit/qo;->d:Lcom/huawei/openalliance/ad/ppskit/qo;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/huawei/openalliance/ad/ppskit/qo;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/huawei/openalliance/ad/ppskit/qo;->f:[Lcom/huawei/openalliance/ad/ppskit/qo;

    sput-boolean v2, Lcom/huawei/openalliance/ad/ppskit/qo;->e:Z

    const-string v0, "com.iab.omid.library.huawei.adsession.FriendlyObstructionPurpose"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qo;->e:Z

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

.method public static a(Lcom/huawei/openalliance/ad/ppskit/qo;)Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;
    .registers 3

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qo;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qo$1;->a:[I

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

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qo;->e:Z

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/qo;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/qo;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/qo;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/qo;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qo;->f:[Lcom/huawei/openalliance/ad/ppskit/qo;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/qo;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/qo;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.qo.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.qo$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/qo$1;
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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qo;->values()[Lcom/huawei/openalliance/ad/ppskit/qo;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/qo$1;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qo;->a:Lcom/huawei/openalliance/ad/ppskit/qo;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qo$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qo;->b:Lcom/huawei/openalliance/ad/ppskit/qo;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qo$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qo;->c:Lcom/huawei/openalliance/ad/ppskit/qo;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qo$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qo;->d:Lcom/huawei/openalliance/ad/ppskit/qo;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method
