###### Class com.huawei.openalliance.ad.ppskit.ac (com.huawei.openalliance.ad.ppskit.ac)
.class public Lcom/huawei/openalliance/ad/ppskit/ac;
.super Lcom/huawei/openalliance/ad/ppskit/z;


# static fields
.field private static final b:Ljava/lang/String; = "HnSysApiImpl"

.field private static c:Lcom/huawei/openalliance/ad/ppskit/al;

.field private static final d:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ac;->d:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/z;-><init>()V

    return-void
.end method

.method public static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ac;->c(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    return-object p0
.end method

.method private static c(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ac;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ac;->c:Lcom/huawei/openalliance/ad/ppskit/al;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ac;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ac;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/ac;->c:Lcom/huawei/openalliance/ad/ppskit/al;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/ac;->c:Lcom/huawei/openalliance/ad/ppskit/al;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public a(Landroid/content/Context;)I
    .registers 5

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 v0, -0x1

    invoke-static {}, Lcom/hihonor/android/app/ActivityManagerEx;->getCurrentUser()I

    move-result v1

    const-string v2, "accessibility_screenreader_enabled"

    invoke-static {p1, v2, v0, v1}, Lcom/hihonor/android/provider/SettingsEx;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result p1

    return p1
.end method

.method public a(Landroid/content/pm/ApplicationInfo;)I
    .registers 3

    new-instance v0, Lcom/hihonor/android/content/pm/ApplicationInfoEx;

    invoke-direct {v0, p1}, Lcom/hihonor/android/content/pm/ApplicationInfoEx;-><init>(Landroid/content/pm/ApplicationInfo;)V

    invoke-virtual {v0}, Lcom/hihonor/android/content/pm/ApplicationInfoEx;->getHwFlags()I

    move-result p1

    return p1
.end method

.method public a(Landroid/view/WindowInsets;)Landroid/graphics/Rect;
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

.method public a()Lcom/huawei/openalliance/ad/ppskit/utils/bz;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/cb;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cb;-><init>()V

    return-object v0
.end method

.method public a(Landroid/app/ActionBar;ZLandroid/graphics/drawable/Drawable;Landroid/view/View$OnClickListener;)V
    .registers 5

    const/4 p2, 0x1

    const/4 p3, 0x0

    invoke-static {p1, p2, p3, p4}, Lcom/hihonor/android/widget/ActionBarEx;->setStartIcon(Landroid/app/ActionBar;ZLandroid/graphics/drawable/Drawable;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public a(Landroid/view/WindowManager$LayoutParams;)V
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

.method public a(Landroid/app/Activity;)Z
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

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public b()Z
    .registers 2

    invoke-static {}, Lcom/hihonor/android/app/HwMultiWindowEx;->isInMultiWindowMode()Z

    move-result v0

    return v0
.end method

.method public c()I
    .registers 2

    invoke-static {}, Lcom/hihonor/android/fsm/HwFoldScreenManagerEx;->getDisplayMode()I

    move-result v0

    return v0
.end method

.method public d()Z
    .registers 2

    invoke-static {}, Lcom/hihonor/android/fsm/HwFoldScreenManagerEx;->isFoldable()Z

    move-result v0

    return v0
.end method

.method public e()Ljava/lang/String;
    .registers 2

    const-string v0, "com.hihonor.android.net.wifi.WifiManagerCommonEx"

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .registers 2

    const-string v0, "com.hihonor.android.os.Build$VERSION"

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    const-string v0, "com.hihonor.android.os.Build"

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    const-string v0, "com.hihonor.android.os.SystemPropertiesEx"

    return-object v0
.end method

.method public i()I
    .registers 2

    invoke-static {}, Lcom/hihonor/android/app/ActivityManagerEx;->getCurrentUser()I

    move-result v0

    return v0
.end method

.method public j()Z
    .registers 2

    const-string v0, "com.huawei.hardware.screen.type.eink"

    invoke-static {v0}, Lcom/hihonor/android/app/PackageManagerEx;->hasHwSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
