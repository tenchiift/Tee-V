###### Class com.huawei.openalliance.ad.ppskit.qn (com.huawei.openalliance.ad.ppskit.qn)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/qn;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/qn;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/qn;

.field private static final c:Z

.field private static final synthetic e:[Lcom/huawei/openalliance/ad/ppskit/qn;


# instance fields
.field private final d:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/qn;

    const-string v1, "generic"

    const-string v2, "GENERIC"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/qn;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/qn;->a:Lcom/huawei/openalliance/ad/ppskit/qn;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/qn;

    const-string v2, "video"

    const-string v4, "VIDEO"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/qn;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/qn;->b:Lcom/huawei/openalliance/ad/ppskit/qn;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/huawei/openalliance/ad/ppskit/qn;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/qn;->e:[Lcom/huawei/openalliance/ad/ppskit/qn;

    const-string v0, "com.iab.omid.library.huawei.adsession.ErrorType"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qn;->c:Z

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

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/qn;->d:Ljava/lang/String;

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/qn;)Lcom/iab/omid/library/huawei/adsession/ErrorType;
    .registers 3

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qn;->c:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qn$1;->a:[I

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

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qn;->c:Z

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/qn;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/qn;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/qn;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/qn;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qn;->e:[Lcom/huawei/openalliance/ad/ppskit/qn;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/qn;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/qn;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qn;->d:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.qn.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.qn$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/qn$1;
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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qn;->values()[Lcom/huawei/openalliance/ad/ppskit/qn;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/qn$1;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qn;->a:Lcom/huawei/openalliance/ad/ppskit/qn;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qn$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qn;->b:Lcom/huawei/openalliance/ad/ppskit/qn;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method
