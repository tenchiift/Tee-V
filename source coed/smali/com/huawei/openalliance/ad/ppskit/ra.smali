###### Class com.huawei.openalliance.ad.ppskit.ra (com.huawei.openalliance.ad.ppskit.ra)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/ra;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/ra;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/ra;

.field private static d:Z

.field private static final synthetic e:[Lcom/huawei/openalliance/ad/ppskit/ra;


# instance fields
.field c:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ra;

    const-string v1, "click"

    const-string v2, "CLICK"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/ra;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ra;->a:Lcom/huawei/openalliance/ad/ppskit/ra;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ra;

    const-string v2, "invitationAccept"

    const-string v4, "INVITATION_ACCEPTED"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/ra;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/ra;->b:Lcom/huawei/openalliance/ad/ppskit/ra;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/huawei/openalliance/ad/ppskit/ra;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/ra;->e:[Lcom/huawei/openalliance/ad/ppskit/ra;

    sput-boolean v3, Lcom/huawei/openalliance/ad/ppskit/ra;->d:Z

    const-string v0, "com.iab.omid.library.huawei.adsession.media.InteractionType"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/ra;->d:Z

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

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ra;->c:Ljava/lang/String;

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/ra;)Lcom/iab/omid/library/huawei/adsession/media/InteractionType;
    .registers 3

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/ra;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ra$1;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_17

    const/4 v0, 0x2

    if-eq p0, v0, :cond_14

    return-object v1

    :cond_14
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/InteractionType;->INVITATION_ACCEPTED:Lcom/iab/omid/library/huawei/adsession/media/InteractionType;

    return-object p0

    :cond_17
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/InteractionType;->CLICK:Lcom/iab/omid/library/huawei/adsession/media/InteractionType;

    return-object p0

    :cond_1a
    return-object v1
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/ra;->d:Z

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ra;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/ra;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/ra;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/ra;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ra;->e:[Lcom/huawei/openalliance/ad/ppskit/ra;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/ra;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/ra;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ra;->c:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.ra.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ra$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/ra$1;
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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/ra;->values()[Lcom/huawei/openalliance/ad/ppskit/ra;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ra$1;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ra;->a:Lcom/huawei/openalliance/ad/ppskit/ra;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ra$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ra;->b:Lcom/huawei/openalliance/ad/ppskit/ra;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method
