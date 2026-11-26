###### Class com.huawei.openalliance.ad.ppskit.qr (com.huawei.openalliance.ad.ppskit.qr)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/qr;
.super Ljava/lang/Enum;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/qr;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/qr;

.field public static final enum c:Lcom/huawei/openalliance/ad/ppskit/qr;

.field public static final enum d:Lcom/huawei/openalliance/ad/ppskit/qr;

.field public static final enum e:Lcom/huawei/openalliance/ad/ppskit/qr;

.field public static final enum f:Lcom/huawei/openalliance/ad/ppskit/qr;

.field public static final enum g:Lcom/huawei/openalliance/ad/ppskit/qr;

.field public static final enum h:Lcom/huawei/openalliance/ad/ppskit/qr;

.field private static i:Z

.field private static final synthetic k:[Lcom/huawei/openalliance/ad/ppskit/qr;


# instance fields
.field private final j:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 18

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/qr;

    const-string v1, "definedByJavaScript"

    const-string v2, "DEFINED_BY_JAVASCRIPT"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/qr;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/qr;->a:Lcom/huawei/openalliance/ad/ppskit/qr;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/qr;

    const-string v2, "unspecified"

    const-string v4, "UNSPECIFIED"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/qr;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/qr;->b:Lcom/huawei/openalliance/ad/ppskit/qr;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/qr;

    const-string v4, "loaded"

    const-string v6, "LOADED"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/huawei/openalliance/ad/ppskit/qr;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/qr;->c:Lcom/huawei/openalliance/ad/ppskit/qr;

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/qr;

    const-string v6, "beginToRender"

    const-string v8, "BEGIN_TO_RENDER"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/huawei/openalliance/ad/ppskit/qr;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/huawei/openalliance/ad/ppskit/qr;->d:Lcom/huawei/openalliance/ad/ppskit/qr;

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/qr;

    const-string v8, "onePixel"

    const-string v10, "ONE_PIXEL"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/huawei/openalliance/ad/ppskit/qr;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcom/huawei/openalliance/ad/ppskit/qr;->e:Lcom/huawei/openalliance/ad/ppskit/qr;

    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/qr;

    const-string v10, "viewable"

    const-string v12, "VIEWABLE"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/huawei/openalliance/ad/ppskit/qr;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lcom/huawei/openalliance/ad/ppskit/qr;->f:Lcom/huawei/openalliance/ad/ppskit/qr;

    new-instance v10, Lcom/huawei/openalliance/ad/ppskit/qr;

    const-string v12, "audible"

    const-string v14, "AUDIBLE"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lcom/huawei/openalliance/ad/ppskit/qr;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v10, Lcom/huawei/openalliance/ad/ppskit/qr;->g:Lcom/huawei/openalliance/ad/ppskit/qr;

    new-instance v12, Lcom/huawei/openalliance/ad/ppskit/qr;

    const-string v14, "other"

    const/16 v16, 0x0

    const-string v3, "OTHER"

    const/16 v17, 0x1

    const/4 v5, 0x7

    invoke-direct {v12, v3, v5, v14}, Lcom/huawei/openalliance/ad/ppskit/qr;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v12, Lcom/huawei/openalliance/ad/ppskit/qr;->h:Lcom/huawei/openalliance/ad/ppskit/qr;

    const/16 v3, 0x8

    new-array v3, v3, [Lcom/huawei/openalliance/ad/ppskit/qr;

    aput-object v0, v3, v16

    aput-object v1, v3, v17

    aput-object v2, v3, v7

    aput-object v4, v3, v9

    aput-object v6, v3, v11

    aput-object v8, v3, v13

    aput-object v10, v3, v15

    aput-object v12, v3, v5

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/qr;->k:[Lcom/huawei/openalliance/ad/ppskit/qr;

    sput-boolean v16, Lcom/huawei/openalliance/ad/ppskit/qr;->i:Z

    const-string v0, "com.iab.omid.library.huawei.adsession.ImpressionType"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qr;->i:Z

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

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/qr;->j:Ljava/lang/String;

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/qr;)Lcom/iab/omid/library/huawei/adsession/ImpressionType;
    .registers 3

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qr;->i:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qr$1;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_2a

    return-object v1

    :pswitch_11
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ImpressionType;->OTHER:Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    return-object p0

    :pswitch_14
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ImpressionType;->AUDIBLE:Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    return-object p0

    :pswitch_17
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ImpressionType;->VIEWABLE:Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    return-object p0

    :pswitch_1a
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ImpressionType;->ONE_PIXEL:Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    return-object p0

    :pswitch_1d
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ImpressionType;->BEGIN_TO_RENDER:Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    return-object p0

    :pswitch_20
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ImpressionType;->LOADED:Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    return-object p0

    :pswitch_23
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ImpressionType;->UNSPECIFIED:Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    return-object p0

    :pswitch_26
    sget-object p0, Lcom/iab/omid/library/huawei/adsession/ImpressionType;->DEFINED_BY_JAVASCRIPT:Lcom/iab/omid/library/huawei/adsession/ImpressionType;

    return-object p0

    :cond_29
    return-object v1

    :pswitch_data_2a
    .packed-switch 0x1
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
    .end packed-switch
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qr;->i:Z

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/qr;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/qr;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/qr;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qr;->k:[Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/qr;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/qr;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qr;->j:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.qr.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.qr$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/qr$1;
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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qr;->values()[Lcom/huawei/openalliance/ad/ppskit/qr;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/qr$1;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qr;->a:Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qr$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qr;->b:Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qr$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qr;->c:Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qr$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qr;->d:Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qr$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qr;->e:Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qr$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qr;->f:Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    :try_start_49
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qr$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qr;->g:Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_54} :catch_54

    :catch_54
    :try_start_54
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/qr$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/qr;->h:Lcom/huawei/openalliance/ad/ppskit/qr;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_54 .. :try_end_60} :catch_60

    :catch_60
    return-void
.end method
