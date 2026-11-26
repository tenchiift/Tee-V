###### Class com.huawei.hms.ads.BannerAdSize (com.huawei.hms.ads.BannerAdSize)
.class public Lcom/huawei/hms/ads/BannerAdSize;
.super Lcom/huawei/hms/ads/AdSize;


# static fields
.field public static final BANNER_SIZE_160_600:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_300_250:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_320_100:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_320_50:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_360_144:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_360_57:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_468_60:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_728_90:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_ADVANCED:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_DYNAMIC:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_INVALID:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field public static final BANNER_SIZE_SMART:Lcom/huawei/hms/ads/BannerAdSize;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/16 v1, 0x39

    const/16 v2, 0x168

    invoke-direct {v0, v2, v1}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_360_57:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/16 v1, 0x90

    invoke-direct {v0, v2, v1}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_360_144:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/16 v1, 0x32

    const/16 v2, 0x140

    invoke-direct {v0, v2, v1}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_320_50:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/4 v1, -0x3

    const/4 v3, -0x4

    invoke-direct {v0, v1, v3}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_DYNAMIC:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/16 v1, 0x1d4

    const/16 v3, 0x3c

    invoke-direct {v0, v1, v3}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_468_60:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_INVALID:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/16 v1, 0x64

    invoke-direct {v0, v2, v1}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_320_100:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/16 v1, 0x2d8

    const/16 v2, 0x5a

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_728_90:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/16 v1, 0x12c

    const/16 v2, 0xfa

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_300_250:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_SMART:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/16 v1, 0xa0

    const/16 v3, 0x258

    invoke-direct {v0, v1, v3}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(II)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_160_600:Lcom/huawei/hms/ads/BannerAdSize;

    new-instance v0, Lcom/huawei/hms/ads/BannerAdSize;

    const/4 v1, -0x5

    const/4 v3, 0x1

    invoke-direct {v0, v2, v1, v3}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(III)V

    sput-object v0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_ADVANCED:Lcom/huawei/hms/ads/BannerAdSize;

    return-void
.end method

.method public constructor <init>(II)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/AdSize;-><init>(II)V

    return-void
.end method

.method private constructor <init>(III)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/AdSize;-><init>(II)V

    iput p3, p0, Lcom/huawei/hms/ads/AdSize;->F:I

    return-void
.end method

.method private static Code(Landroid/content/Context;II)Lcom/huawei/hms/ads/BannerAdSize;
    .registers 4

    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;I)I

    move-result p0

    if-nez p0, :cond_9

    sget-object p0, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_INVALID:Lcom/huawei/hms/ads/BannerAdSize;

    return-object p0

    :cond_9
    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/utils/d;->Code(II)I

    move-result p0

    new-instance p2, Lcom/huawei/hms/ads/BannerAdSize;

    const/4 v0, 0x1

    invoke-direct {p2, p1, p0, v0}, Lcom/huawei/hms/ads/BannerAdSize;-><init>(III)V

    return-object p2
.end method

.method private Code()Z
    .registers 3

    iget v0, p0, Lcom/huawei/hms/ads/AdSize;->C:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    iget v0, p0, Lcom/huawei/hms/ads/AdSize;->S:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private V()Z
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/AdSize;->C:I

    if-nez v0, :cond_a

    iget v0, p0, Lcom/huawei/hms/ads/AdSize;->S:I

    if-nez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public static getCurrentDirectionBannerSize(Landroid/content/Context;I)Lcom/huawei/hms/ads/BannerAdSize;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/huawei/hms/ads/BannerAdSize;->Code(Landroid/content/Context;II)Lcom/huawei/hms/ads/BannerAdSize;

    move-result-object p0

    return-object p0
.end method

.method public static getLandscapeBannerSize(Landroid/content/Context;I)Lcom/huawei/hms/ads/BannerAdSize;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    const/4 v0, 0x2

    invoke-static {p0, p1, v0}, Lcom/huawei/hms/ads/BannerAdSize;->Code(Landroid/content/Context;II)Lcom/huawei/hms/ads/BannerAdSize;

    move-result-object p0

    return-object p0
.end method

.method public static getPortraitBannerSize(Landroid/content/Context;I)Lcom/huawei/hms/ads/BannerAdSize;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/huawei/hms/ads/BannerAdSize;->Code(Landroid/content/Context;II)Lcom/huawei/hms/ads/BannerAdSize;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/hms/ads/AdSize;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final getHeight()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/hms/ads/AdSize;->getHeight()I

    move-result v0

    return v0
.end method

.method public final getHeightPx(Landroid/content/Context;)I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/hms/ads/AdSize;->getHeightPx(Landroid/content/Context;)I

    move-result p1

    return p1
.end method

.method public final getWidth()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/hms/ads/AdSize;->getWidth()I

    move-result v0

    return v0
.end method

.method public final getWidthPx(Landroid/content/Context;)I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/hms/ads/AdSize;->getWidthPx(Landroid/content/Context;)I

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/BannerAdSize;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final isAutoHeightSize()Z
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/AdSize;->S:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public final isDynamicSize()Z
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/AdSize;->C:I

    const/4 v1, -0x3

    if-ne v0, v1, :cond_c

    iget v0, p0, Lcom/huawei/hms/ads/AdSize;->S:I

    const/4 v1, -0x4

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final isFullWidthSize()Z
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/AdSize;->C:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/hms/ads/BannerAdSize;->isDynamicSize()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "fluid"

    return-object v0

    :cond_9
    invoke-direct {p0}, Lcom/huawei/hms/ads/BannerAdSize;->Code()Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "smart_banner"

    return-object v0

    :cond_12
    invoke-direct {p0}, Lcom/huawei/hms/ads/BannerAdSize;->V()Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "invalid"

    return-object v0

    :cond_1b
    invoke-virtual {p0}, Lcom/huawei/hms/ads/BannerAdSize;->isFullWidthSize()Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "FULL_WIDTH"

    goto :goto_2a

    :cond_24
    iget v0, p0, Lcom/huawei/hms/ads/AdSize;->C:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_2a
    invoke-virtual {p0}, Lcom/huawei/hms/ads/BannerAdSize;->isAutoHeightSize()Z

    move-result v1

    if-eqz v1, :cond_33

    const-string v1, "AUTO_HEIGHT"

    goto :goto_39

    :cond_33
    iget v1, p0, Lcom/huawei/hms/ads/AdSize;->S:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_39
    const-string v2, "x"

    invoke-static {v0, v2, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
