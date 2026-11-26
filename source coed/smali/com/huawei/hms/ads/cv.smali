###### Class com.huawei.hms.ads.cv (com.huawei.hms.ads.cv)
.class public Lcom/huawei/hms/ads/cv;
.super Lcom/huawei/hms/ads/cn;


# static fields
.field private static final B:I = 0x20

.field private static final C:I = 0x8

.field private static final F:[B

.field public static final I:Ljava/lang/String; = "CN"

.field private static S:Lcom/huawei/hms/ads/cw; = null

.field private static final Z:Ljava/lang/String; = "ThirdDeviceImpl"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/cv;->F:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/cn;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private static I(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/cv;->F:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/cv;->S:Lcom/huawei/hms/ads/cw;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/cv;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/cv;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/cv;->S:Lcom/huawei/hms/ads/cw;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/cv;->S:Lcom/huawei/hms/ads/cw;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static V(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/cv;->I(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public Code(Landroid/view/View;)I
    .registers 7

    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    :try_start_5
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_32

    invoke-virtual {p1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v2

    if-eqz v2, :cond_32

    invoke-virtual {p1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p1

    if-eqz p1, :cond_32

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getBoundingRects()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_32

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_30

    goto :goto_32

    :catchall_30
    move-exception p1

    goto :goto_70

    :cond_32
    :goto_32
    const-string p1, "android"

    const-string v2, "dimen"

    if-gez v0, :cond_50

    :try_start_38
    iget-object v3, p0, Lcom/huawei/hms/ads/cn;->Code:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "notch_height"

    invoke-virtual {v3, v4, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_50

    iget-object v4, p0, Lcom/huawei/hms/ads/cn;->Code:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    :cond_50
    if-gez v0, :cond_6f

    iget-object v3, p0, Lcom/huawei/hms/ads/cn;->Code:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "status_bar_height"

    invoke-virtual {v3, v4, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_6a

    iget-object v2, p0, Lcom/huawei/hms/ads/cn;->Code:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0
    :try_end_6a
    .catchall {:try_start_38 .. :try_end_6a} :catchall_30

    :cond_6a
    if-nez v0, :cond_6f

    const/16 p1, 0x6e

    return p1

    :cond_6f
    return v0

    :goto_70
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    const-string p1, "ThirdDeviceImpl"

    const-string v1, "getNotchHeight err: %s"

    invoke-static {p1, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method public Code()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cn;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->W()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CN"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public Code(Landroid/content/Context;)Z
    .registers 12

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-string v1, "Notch"

    const-string v2, "ThirdDeviceImpl"

    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_8
    const-string v5, "android.os.SystemProperties"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "getInt"

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v4

    aput-object v0, v8, v3

    invoke-virtual {v5, v6, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v7, v7, [Ljava/lang/Object;

    const-string v9, "ro.miui.notch"

    aput-object v9, v7, v4

    aput-object v8, v7, v3

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_38

    if-nez v5, :cond_36

    goto :goto_3e

    :cond_36
    const/4 v5, 0x1

    goto :goto_3f

    :catchall_38
    move-exception v5

    const-string v6, "isNotchEnable mi Throwable:"

    invoke-static {v6, v2, v5}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_3e
    const/4 v5, 0x0

    :goto_3f
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v6, v7, v4

    const-string v6, "isNotchEnable xiaomi, hasNotch = %s"

    invoke-static {v2, v6, v7}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v5, :cond_5f

    :try_start_4e
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const-string v7, "com.oppo.feature.screen.heteromorphism"

    invoke-virtual {v6, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v5
    :try_end_58
    .catchall {:try_start_4e .. :try_end_58} :catchall_59

    goto :goto_5f

    :catchall_59
    move-exception v6

    const-string v7, "isNotchEnable oppo Throwable:"

    invoke-static {v7, v2, v6}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5f
    :goto_5f
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v6, v7, v4

    const-string v6, "isNotchEnable oppo, hasNotch = %s"

    invoke-static {v2, v6, v7}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v5, :cond_b7

    :try_start_6e
    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const-string v6, "android.util.FtFeature"

    invoke-virtual {p1, v6}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v6, "isFeatureSupport"

    new-array v7, v3, [Ljava/lang/Class;

    aput-object v0, v7, v4

    invoke-virtual {p1, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/16 v6, 0x20

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v6, v7, v4

    invoke-virtual {v0, p1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    const/16 v6, 0x8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v6, v7, v4

    invoke-virtual {v0, p1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5
    :try_end_aa
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6e .. :try_end_aa} :catch_b4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_6e .. :try_end_aa} :catch_b1
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_aa} :catch_ab

    goto :goto_b7

    :catch_ab
    const-string p1, "hasNotchAtVivo Exception"

    :goto_ad
    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b7

    :catch_b1
    const-string p1, "hasNotchAtVivo NoSuchMethodException"

    goto :goto_ad

    :catch_b4
    const-string p1, "hasNotchAtVivo ClassNotFoundException"

    goto :goto_ad

    :cond_b7
    :goto_b7
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p1, v0, v4

    const-string p1, "isNotchEnable vivo, hasNotch = %s"

    invoke-static {v2, p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v5
.end method

.method public V()Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/cv;->Code()Z

    move-result v0

    return v0
.end method
