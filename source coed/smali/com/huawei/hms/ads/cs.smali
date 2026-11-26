###### Class com.huawei.hms.ads.cs (com.huawei.hms.ads.cs)
.class public Lcom/huawei/hms/ads/cs;
.super Lcom/huawei/hms/ads/cp;


# static fields
.field private static final Code:Ljava/lang/String; = "HnSysApiImpl"

.field private static final I:[B

.field private static V:Lcom/huawei/hms/ads/cx;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/cs;->I:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/cp;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/cs;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;

    move-result-object p0

    return-object p0
.end method

.method private static V(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/cs;->I:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/cs;->V:Lcom/huawei/hms/ads/cx;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/cs;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/cs;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/cs;->V:Lcom/huawei/hms/ads/cx;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/cs;->V:Lcom/huawei/hms/ads/cx;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public B()Ljava/lang/String;
    .registers 2

    const-string v0, "com.hihonor.android.os.Build"

    return-object v0
.end method

.method public C()Ljava/lang/String;
    .registers 2

    const-string v0, "com.hihonor.android.os.SystemPropertiesEx"

    return-object v0
.end method

.method public Code(Landroid/content/pm/ApplicationInfo;)I
    .registers 3

    new-instance v0, Lcom/hihonor/android/content/pm/ApplicationInfoEx;

    invoke-direct {v0, p1}, Lcom/hihonor/android/content/pm/ApplicationInfoEx;-><init>(Landroid/content/pm/ApplicationInfo;)V

    invoke-virtual {v0}, Lcom/hihonor/android/content/pm/ApplicationInfoEx;->getHwFlags()I

    move-result p1

    return p1
.end method

.method public Code(Landroid/view/WindowInsets;)Landroid/graphics/Rect;
    .registers 2

    invoke-static {p1}, Lcom/hihonor/android/view/WindowManagerEx$LayoutParamsEx;->getDisplaySideRegion(Landroid/view/WindowInsets;)Lcom/hihonor/android/view/DisplaySideRegionEx;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lcom/hihonor/android/view/DisplaySideRegionEx;->getSafeInsets()Landroid/graphics/Rect;

    move-result-object p1

    return-object p1

    :cond_b
    const/4 p1, 0x0

    return-object p1
.end method

.method public Code(Landroid/view/WindowManager$LayoutParams;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/hihonor/android/view/WindowManagerEx$LayoutParamsEx;

    invoke-direct {v0, p1}, Lcom/hihonor/android/view/WindowManagerEx$LayoutParamsEx;-><init>(Landroid/view/WindowManager$LayoutParams;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/hihonor/android/view/WindowManagerEx$LayoutParamsEx;->setDisplaySideMode(I)V

    return-void
.end method

.method public Code()Z
    .registers 2

    invoke-static {}, Lcom/hihonor/android/app/HwMultiWindowEx;->isInMultiWindowMode()Z

    move-result v0

    return v0
.end method

.method public Code(Landroid/app/Activity;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    :try_start_4
    invoke-static {p1}, Lcom/hihonor/android/app/ActivityManagerEx;->getActivityWindowMode(Landroid/app/Activity;)I

    move-result p1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_f

    const/16 v1, 0x66

    if-ne p1, v1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    return v0

    :catchall_f
    const-string p1, "HnSysApiImpl"

    const-string v1, "isFreedomWindowMode error"

    invoke-static {p1, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public I()Ljava/lang/String;
    .registers 2

    const-string v0, "com.hihonor.android.net.wifi.WifiManagerCommonEx"

    return-object v0
.end method

.method public S()I
    .registers 2

    invoke-static {}, Lcom/hihonor/android/fsm/HwFoldScreenManagerEx;->getDisplayMode()I

    move-result v0

    return v0
.end method

.method public V()Z
    .registers 2

    invoke-static {}, Lcom/hihonor/android/fsm/HwFoldScreenManagerEx;->isFoldable()Z

    move-result v0

    return v0
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    const-string v0, "com.hihonor.android.os.Build$VERSION"

    return-object v0
.end method
