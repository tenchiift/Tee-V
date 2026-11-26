###### Class com.huawei.openalliance.ad.ppskit.rc (com.huawei.openalliance.ad.ppskit.rc)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/rc;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/rc;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/rc;

.field public static final enum c:Lcom/huawei/openalliance/ad/ppskit/rc;

.field public static final enum d:Lcom/huawei/openalliance/ad/ppskit/rc;

.field private static e:Z

.field private static final synthetic g:[Lcom/huawei/openalliance/ad/ppskit/rc;


# instance fields
.field private final f:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/rc;

    const-string v1, "preroll"

    const-string v2, "PREROLL"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/rc;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/rc;->a:Lcom/huawei/openalliance/ad/ppskit/rc;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/rc;

    const-string v2, "midroll"

    const-string v4, "MIDROLL"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/rc;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/rc;->b:Lcom/huawei/openalliance/ad/ppskit/rc;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/rc;

    const-string v4, "postroll"

    const-string v6, "POSTROLL"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/huawei/openalliance/ad/ppskit/rc;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/rc;->c:Lcom/huawei/openalliance/ad/ppskit/rc;

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/rc;

    const-string v6, "standalone"

    const-string v8, "STANDALONE"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/huawei/openalliance/ad/ppskit/rc;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/huawei/openalliance/ad/ppskit/rc;->d:Lcom/huawei/openalliance/ad/ppskit/rc;

    const/4 v6, 0x4

    new-array v6, v6, [Lcom/huawei/openalliance/ad/ppskit/rc;

    aput-object v0, v6, v3

    aput-object v1, v6, v5

    aput-object v2, v6, v7

    aput-object v4, v6, v9

    sput-object v6, Lcom/huawei/openalliance/ad/ppskit/rc;->g:[Lcom/huawei/openalliance/ad/ppskit/rc;

    sput-boolean v3, Lcom/huawei/openalliance/ad/ppskit/rc;->e:Z

    const-string v0, "com.iab.omid.library.huawei.adsession.media.Position"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/rc;->e:Z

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

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/rc;->f:Ljava/lang/String;

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/rc;)Lcom/iab/omid/library/huawei/adsession/media/Position;
    .registers 3

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/rc;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rc$1;->a:[I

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
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/Position;->STANDALONE:Lcom/iab/omid/library/huawei/adsession/media/Position;

    return-object p0

    :cond_1d
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/Position;->POSTROLL:Lcom/iab/omid/library/huawei/adsession/media/Position;

    return-object p0

    :cond_20
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/Position;->PREROLL:Lcom/iab/omid/library/huawei/adsession/media/Position;

    return-object p0

    :cond_23
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/Position;->PREROLL:Lcom/iab/omid/library/huawei/adsession/media/Position;

    return-object p0

    :cond_26
    return-object v1
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/rc;->e:Z

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/rc;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/rc;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/rc;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/rc;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rc;->g:[Lcom/huawei/openalliance/ad/ppskit/rc;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/rc;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/rc;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rc;->f:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.rc.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.rc$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/rc$1;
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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/rc;->values()[Lcom/huawei/openalliance/ad/ppskit/rc;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/rc$1;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rc;->a:Lcom/huawei/openalliance/ad/ppskit/rc;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rc$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rc;->b:Lcom/huawei/openalliance/ad/ppskit/rc;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rc$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rc;->c:Lcom/huawei/openalliance/ad/ppskit/rc;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rc$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rc;->d:Lcom/huawei/openalliance/ad/ppskit/rc;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method
