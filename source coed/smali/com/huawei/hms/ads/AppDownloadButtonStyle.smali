###### Class com.huawei.hms.ads.AppDownloadButtonStyle (com.huawei.hms.ads.AppDownloadButtonStyle)
.class public Lcom/huawei/hms/ads/AppDownloadButtonStyle;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;
    }
.end annotation


# instance fields
.field protected installingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field protected normalStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field protected processingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-direct {v0}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->normalStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    new-instance v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-direct {v0}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->processingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    new-instance v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-direct {v0}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->installingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->normalStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_app_down_btn_normal:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->background:Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->normalStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/huawei/hms/ads/nativead/R$color;->hiad_down_normal_text:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iput v1, v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->textColor:I

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->processingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    sget v1, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_app_down_btn_processing:I

    invoke-virtual {p0, p1, v1}, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->Code(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->processingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/huawei/hms/ads/nativead/R$color;->hiad_app_down_processing_text:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->setTextColor(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->installingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_app_down_btn_installing:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->installingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/huawei/hms/ads/nativead/R$color;->hiad_app_down_installing_text:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public Code(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .registers 4

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p2, v0, :cond_1c

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1c

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setLayoutDirection(I)Z

    :cond_1c
    return-object p1
.end method

.method public Code()Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->normalStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    return-object v0
.end method

.method public getStyle(Landroid/content/Context;Lcom/huawei/hms/ads/AppDownloadStatus;)Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    sget-object p1, Lcom/huawei/hms/ads/AppDownloadButtonStyle$1;->Code:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const/4 p2, 0x1

    if-eq p1, p2, :cond_19

    const/4 p2, 0x2

    if-eq p1, p2, :cond_19

    const/4 p2, 0x3

    if-eq p1, p2, :cond_16

    invoke-virtual {p0}, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->Code()Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    move-result-object p1

    return-object p1

    :cond_16
    iget-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->installingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    return-object p1

    :cond_19
    iget-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->processingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    return-object p1
.end method

###### Class com.huawei.hms.ads.AppDownloadButtonStyle.AnonymousClass1 (com.huawei.hms.ads.AppDownloadButtonStyle$1)
.class synthetic Lcom/huawei/hms/ads/AppDownloadButtonStyle$1;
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

    invoke-static {}, Lcom/huawei/hms/ads/AppDownloadStatus;->values()[Lcom/huawei/hms/ads/AppDownloadStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$1;->Code:[I

    :try_start_9
    sget-object v1, Lcom/huawei/hms/ads/AppDownloadStatus;->PAUSE:Lcom/huawei/hms/ads/AppDownloadStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$1;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/AppDownloadStatus;->DOWNLOADING:Lcom/huawei/hms/ads/AppDownloadStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$1;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/AppDownloadStatus;->INSTALLING:Lcom/huawei/hms/ads/AppDownloadStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$1;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/AppDownloadStatus;->INSTALLED:Lcom/huawei/hms/ads/AppDownloadStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$1;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/AppDownloadStatus;->DOWNLOAD:Lcom/huawei/hms/ads/AppDownloadStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$1;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/AppDownloadStatus;->INSTALL:Lcom/huawei/hms/ads/AppDownloadStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    return-void
.end method

###### Class com.huawei.hms.ads.AppDownloadButtonStyle.Style (com.huawei.hms.ads.AppDownloadButtonStyle$Style)
.class public Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/AppDownloadButtonStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Style"
.end annotation


# instance fields
.field protected background:Landroid/graphics/drawable/Drawable;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field protected textColor:I
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field protected textSize:I
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field

.field protected tf:Landroid/graphics/Typeface;
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xc

    iput v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->textSize:I

    return-void
.end method


# virtual methods
.method public getBackground()Landroid/graphics/drawable/Drawable;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->background:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getTextColor()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->textColor:I

    return v0
.end method

.method public getTextSize()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->textSize:I

    return v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->tf:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public setBackground(Landroid/graphics/drawable/Drawable;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->background:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setTextColor(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput p1, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->textColor:I

    return-void
.end method

.method public setTextSize(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput p1, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->textSize:I

    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->tf:Landroid/graphics/Typeface;

    return-void
.end method
