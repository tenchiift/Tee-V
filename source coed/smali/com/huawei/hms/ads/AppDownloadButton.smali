###### Class com.huawei.hms.ads.AppDownloadButton (com.huawei.hms.ads.AppDownloadButton)
.class public Lcom/huawei/hms/ads/AppDownloadButton;
.super Lcom/huawei/openalliance/ad/views/AppDownloadButton;

# interfaces
.implements Lcom/huawei/hms/ads/IAppDownloadButton;
.implements Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;
.implements Lcom/huawei/openalliance/ad/views/AppDownloadButton$f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/AppDownloadButton$a;,
        Lcom/huawei/hms/ads/AppDownloadButton$OnNonWifiDownloadListener;,
        Lcom/huawei/hms/ads/AppDownloadButton$OnDownloadStatusChangedListener;
    }
.end annotation


# instance fields
.field private B:Lcom/huawei/hms/ads/AppDownloadButton$OnNonWifiDownloadListener;

.field private I:Lcom/huawei/hms/ads/AppDownloadButton$OnDownloadStatusChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/AppDownloadButton;Lcom/huawei/openalliance/ad/download/app/k;)Lcom/huawei/hms/ads/AppDownloadStatus;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/download/app/k;)Lcom/huawei/hms/ads/AppDownloadStatus;

    move-result-object p0

    return-object p0
.end method

.method private I(Lcom/huawei/openalliance/ad/download/app/k;)Lcom/huawei/hms/ads/AppDownloadStatus;
    .registers 3

    if-nez p1, :cond_5

    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->DOWNLOAD:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :cond_5
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_2e

    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->DOWNLOAD:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_13
    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->INSTALLED:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_16
    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->INSTALL:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_19
    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->INSTALLING:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_1c
    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->DOWNLOADFAILED:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_1f
    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->DOWNLOADED:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_22
    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->RESUME:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_25
    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->PAUSE:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_28
    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->DOWNLOADING:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_2b
    sget-object p1, Lcom/huawei/hms/ads/AppDownloadStatus;->WAITING:Lcom/huawei/hms/ads/AppDownloadStatus;

    return-object p1

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
    .end packed-switch
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/download/app/k;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButton;->I:Lcom/huawei/hms/ads/AppDownloadButton$OnDownloadStatusChangedListener;

    if-eqz v0, :cond_b

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/download/app/k;)Lcom/huawei/hms/ads/AppDownloadStatus;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/AppDownloadButton$OnDownloadStatusChangedListener;->onStatusChanged(Lcom/huawei/hms/ads/AppDownloadStatus;)V

    :cond_b
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButton;->I:Lcom/huawei/hms/ads/AppDownloadButton$OnDownloadStatusChangedListener;

    if-eqz v0, :cond_11

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/huawei/hms/ads/AppDownloadButton$OnDownloadStatusChangedListener;->onUserCancel(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;J)Z
    .registers 4

    iget-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButton;->B:Lcom/huawei/hms/ads/AppDownloadButton$OnNonWifiDownloadListener;

    if-eqz p1, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public cancel()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->cancel()V

    return-void
.end method

.method public continueDownload()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->continueDownload()V

    return-void
.end method

.method public refreshAppStatus()Lcom/huawei/hms/ads/AppDownloadStatus;
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/download/app/k;)Lcom/huawei/hms/ads/AppDownloadStatus;

    move-result-object v0

    return-object v0
.end method

.method public setAllowedNonWifiNetwork(Z)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setAllowedNonWifiNetwork(Z)V

    return-void
.end method

.method public setAppDownloadButtonStyle(Lcom/huawei/hms/ads/AppDownloadButtonStyle;)V
    .registers 4

    if-eqz p1, :cond_e

    new-instance v0, Lcom/huawei/hms/ads/AppDownloadButton$a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/huawei/hms/ads/AppDownloadButton$a;-><init>(Lcom/huawei/hms/ads/AppDownloadButton;Landroid/content/Context;Lcom/huawei/hms/ads/AppDownloadButtonStyle;)V

    invoke-super {p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/views/a;)V

    :cond_e
    return-void
.end method

.method public setOnDownloadStatusChangedListener(Lcom/huawei/hms/ads/AppDownloadButton$OnDownloadStatusChangedListener;)V
    .registers 2

    if-eqz p1, :cond_7

    iput-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButton;->I:Lcom/huawei/hms/ads/AppDownloadButton$OnDownloadStatusChangedListener;

    invoke-super {p0, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setOnDownloadStatusChangedListener(Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;)V

    :cond_7
    return-void
.end method

.method public setOnNonWifiDownloadListener(Lcom/huawei/hms/ads/AppDownloadButton$OnNonWifiDownloadListener;)V
    .registers 2

    if-eqz p1, :cond_7

    iput-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButton;->B:Lcom/huawei/hms/ads/AppDownloadButton$OnNonWifiDownloadListener;

    invoke-super {p0, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/views/AppDownloadButton$f;)V

    :cond_7
    return-void
.end method

.method public setShowPermissionDialog(Z)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setShowPermissionDialog(Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.AppDownloadButton.AnonymousClass1 (com.huawei.hms.ads.AppDownloadButton$1)
.class synthetic Lcom/huawei/hms/ads/AppDownloadButton$1;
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

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/k;->values()[Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->I:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->Z:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->C:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->S:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->F:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    :try_start_49
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->D:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_54} :catch_54

    :catch_54
    :try_start_54
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->L:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_54 .. :try_end_60} :catch_60

    :catch_60
    :try_start_60
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_6c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_6c} :catch_6c

    :catch_6c
    :try_start_6c
    sget-object v0, Lcom/huawei/hms/ads/AppDownloadButton$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_78
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6c .. :try_end_78} :catch_78

    :catch_78
    return-void
.end method

###### Class com.huawei.hms.ads.AppDownloadButton.OnDownloadStatusChangedListener (com.huawei.hms.ads.AppDownloadButton$OnDownloadStatusChangedListener)
.class public interface abstract Lcom/huawei/hms/ads/AppDownloadButton$OnDownloadStatusChangedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/AppDownloadButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnDownloadStatusChangedListener"
.end annotation


# virtual methods
.method public abstract onStatusChanged(Lcom/huawei/hms/ads/AppDownloadStatus;)V
.end method

.method public abstract onUserCancel(Ljava/lang/String;Ljava/lang/String;)V
.end method

###### Class com.huawei.hms.ads.AppDownloadButton.OnNonWifiDownloadListener (com.huawei.hms.ads.AppDownloadButton$OnNonWifiDownloadListener)
.class public interface abstract Lcom/huawei/hms/ads/AppDownloadButton$OnNonWifiDownloadListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/AppDownloadButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnNonWifiDownloadListener"
.end annotation


# virtual methods
.method public abstract onNonWifiDownload(J)Z
.end method

###### Class com.huawei.hms.ads.AppDownloadButton.a (com.huawei.hms.ads.AppDownloadButton$a)
.class Lcom/huawei/hms/ads/AppDownloadButton$a;
.super Lcom/huawei/openalliance/ad/views/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field private C:Lcom/huawei/hms/ads/AppDownloadButtonStyle;

.field final synthetic Code:Lcom/huawei/hms/ads/AppDownloadButton;

.field private S:Lcom/huawei/openalliance/ad/views/a$a;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/AppDownloadButton;Landroid/content/Context;Lcom/huawei/hms/ads/AppDownloadButtonStyle;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->Code:Lcom/huawei/hms/ads/AppDownloadButton;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/a;-><init>(Landroid/content/Context;)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/a$a;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/views/a$a;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->S:Lcom/huawei/openalliance/ad/views/a$a;

    iput-object p3, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->C:Lcom/huawei/hms/ads/AppDownloadButtonStyle;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/a;->V:Lcom/huawei/openalliance/ad/views/a$a;

    iget-object p2, p3, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->normalStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/AppDownloadButton$a;->Code(Lcom/huawei/openalliance/ad/views/a$a;Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/a;->I:Lcom/huawei/openalliance/ad/views/a$a;

    iget-object p2, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->C:Lcom/huawei/hms/ads/AppDownloadButtonStyle;

    iget-object p2, p2, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->processingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/AppDownloadButton$a;->Code(Lcom/huawei/openalliance/ad/views/a$a;Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/a;->Z:Lcom/huawei/openalliance/ad/views/a$a;

    iget-object p2, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->C:Lcom/huawei/hms/ads/AppDownloadButtonStyle;

    iget-object p2, p2, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->installingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/AppDownloadButton$a;->Code(Lcom/huawei/openalliance/ad/views/a$a;Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/views/a$a;Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;)V
    .registers 4

    invoke-virtual {p2}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/a$a;->Code(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p2}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->getTextColor()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/a$a;->Code(I)V

    invoke-virtual {p2}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->getTextSize()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/a$a;->V(I)V

    invoke-virtual {p2}, Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/views/a$a;->Code(Landroid/graphics/Typeface;)V

    return-void
.end method


# virtual methods
.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/k;)Lcom/huawei/openalliance/ad/views/a$a;
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->Code:Lcom/huawei/hms/ads/AppDownloadButton;

    invoke-static {v0, p2}, Lcom/huawei/hms/ads/AppDownloadButton;->Code(Lcom/huawei/hms/ads/AppDownloadButton;Lcom/huawei/openalliance/ad/download/app/k;)Lcom/huawei/hms/ads/AppDownloadStatus;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->C:Lcom/huawei/hms/ads/AppDownloadButtonStyle;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->getStyle(Landroid/content/Context;Lcom/huawei/hms/ads/AppDownloadStatus;)Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->C:Lcom/huawei/hms/ads/AppDownloadButtonStyle;

    iget-object v0, p2, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->processingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    if-ne p1, v0, :cond_15

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/a;->I:Lcom/huawei/openalliance/ad/views/a$a;

    return-object p1

    :cond_15
    iget-object v0, p2, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->installingStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    if-ne p1, v0, :cond_1c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/a;->Z:Lcom/huawei/openalliance/ad/views/a$a;

    return-object p1

    :cond_1c
    iget-object p2, p2, Lcom/huawei/hms/ads/AppDownloadButtonStyle;->normalStyle:Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;

    if-ne p1, p2, :cond_23

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/a;->V:Lcom/huawei/openalliance/ad/views/a$a;

    return-object p1

    :cond_23
    iget-object p2, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->S:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-direct {p0, p2, p1}, Lcom/huawei/hms/ads/AppDownloadButton$a;->Code(Lcom/huawei/openalliance/ad/views/a$a;Lcom/huawei/hms/ads/AppDownloadButtonStyle$Style;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/AppDownloadButton$a;->S:Lcom/huawei/openalliance/ad/views/a$a;

    return-object p1
.end method
