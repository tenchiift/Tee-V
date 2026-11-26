###### Class com.huawei.openalliance.ad.ppskit.rb (com.huawei.openalliance.ad.ppskit.rb)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/rb;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/rb;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/rb;

.field public static final enum c:Lcom/huawei/openalliance/ad/ppskit/rb;

.field public static final enum d:Lcom/huawei/openalliance/ad/ppskit/rb;

.field public static final enum e:Lcom/huawei/openalliance/ad/ppskit/rb;

.field private static f:Z

.field private static final synthetic h:[Lcom/huawei/openalliance/ad/ppskit/rb;


# instance fields
.field private final g:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/rb;

    const-string v1, "minimized"

    const-string v2, "MINIMIZED"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/rb;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/rb;->a:Lcom/huawei/openalliance/ad/ppskit/rb;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/rb;

    const-string v2, "collapsed"

    const-string v4, "COLLAPSED"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/rb;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/rb;->b:Lcom/huawei/openalliance/ad/ppskit/rb;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/rb;

    const-string v4, "normal"

    const-string v6, "NORMAL"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/huawei/openalliance/ad/ppskit/rb;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/rb;->c:Lcom/huawei/openalliance/ad/ppskit/rb;

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/rb;

    const-string v6, "expanded"

    const-string v8, "EXPANDED"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/huawei/openalliance/ad/ppskit/rb;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/huawei/openalliance/ad/ppskit/rb;->d:Lcom/huawei/openalliance/ad/ppskit/rb;

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/rb;

    const-string v8, "fullscreen"

    const-string v10, "FULLSCREEN"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/huawei/openalliance/ad/ppskit/rb;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcom/huawei/openalliance/ad/ppskit/rb;->e:Lcom/huawei/openalliance/ad/ppskit/rb;

    const/4 v8, 0x5

    new-array v8, v8, [Lcom/huawei/openalliance/ad/ppskit/rb;

    aput-object v0, v8, v3

    aput-object v1, v8, v5

    aput-object v2, v8, v7

    aput-object v4, v8, v9

    aput-object v6, v8, v11

    sput-object v8, Lcom/huawei/openalliance/ad/ppskit/rb;->h:[Lcom/huawei/openalliance/ad/ppskit/rb;

    sput-boolean v3, Lcom/huawei/openalliance/ad/ppskit/rb;->f:Z

    const-string v0, "com.iab.omid.library.huawei.adsession.media.PlayerState"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/rb;->f:Z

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

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/rb;->g:Ljava/lang/String;

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/rb;)Lcom/iab/omid/library/huawei/adsession/media/PlayerState;
    .registers 3

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/rb;->f:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rb$1;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_29

    const/4 v0, 0x2

    if-eq p0, v0, :cond_26

    const/4 v0, 0x3

    if-eq p0, v0, :cond_23

    const/4 v0, 0x4

    if-eq p0, v0, :cond_20

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1d

    return-object v1

    :cond_1d
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/PlayerState;->FULLSCREEN:Lcom/iab/omid/library/huawei/adsession/media/PlayerState;

    return-object p0

    :cond_20
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/PlayerState;->EXPANDED:Lcom/iab/omid/library/huawei/adsession/media/PlayerState;

    return-object p0

    :cond_23
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/PlayerState;->NORMAL:Lcom/iab/omid/library/huawei/adsession/media/PlayerState;

    return-object p0

    :cond_26
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/PlayerState;->COLLAPSED:Lcom/iab/omid/library/huawei/adsession/media/PlayerState;

    return-object p0

    :cond_29
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/media/PlayerState;->MINIMIZED:Lcom/iab/omid/library/huawei/adsession/media/PlayerState;

    return-object p0

    :cond_2c
    return-object v1
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/rb;->f:Z

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/rb;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/rb;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/rb;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/rb;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rb;->h:[Lcom/huawei/openalliance/ad/ppskit/rb;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/rb;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/rb;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rb;->g:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.rb.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.rb$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/rb$1;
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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/rb;->values()[Lcom/huawei/openalliance/ad/ppskit/rb;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/rb$1;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rb;->a:Lcom/huawei/openalliance/ad/ppskit/rb;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rb$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rb;->b:Lcom/huawei/openalliance/ad/ppskit/rb;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rb$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rb;->c:Lcom/huawei/openalliance/ad/ppskit/rb;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rb$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rb;->d:Lcom/huawei/openalliance/ad/ppskit/rb;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rb$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rb;->e:Lcom/huawei/openalliance/ad/ppskit/rb;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    return-void
.end method
