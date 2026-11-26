###### Class com.huawei.openalliance.ad.ppskit.utils.dh (com.huawei.openalliance.ad.ppskit.utils.dh)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/dh;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String; = "zh"

.field public static final b:Ljava/lang/String; = "zh-CN"

.field private static final c:Ljava/lang/String; = "SystemUtil"

.field private static final d:I = 0x1b

.field private static final e:I = 0x1c

.field private static final f:I = 0x15

.field private static final g:Ljava/lang/String; = "display_notch_status"

.field private static final h:I = 0x0

.field private static final i:I = 0x4

.field private static final j:Ljava/lang/String; = "ro.tvlauncher.homevision.kidsmode"

.field private static final k:Ljava/lang/String; = "kids_mode_is_open"

.field private static final l:Ljava/lang/String; = "tv_disable_advertisement"

.field private static final m:Ljava/lang/String; = "true"

.field private static final n:I = 0x1

.field private static volatile o:Ljava/lang/String; = null

.field private static final p:Ljava/lang/String; = "isVisible=true"

.field private static final q:Ljava/lang/String; = "isVisible=false"

.field private static final r:I = 0xa

.field private static final s:Ljava/lang/String; = "com.huawei.hwstartupguide"

.field private static final t:Ljava/lang/String; = "com.google.android.setupwizard"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static A(Landroid/content/Context;)Z
    .registers 3

    const-string v0, "SystemUtil"

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "kids_mode_is_open"

    invoke-static {p0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "true"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_12} :catch_15
    .catchall {:try_start_2 .. :try_end_12} :catchall_13

    return p0

    :catchall_13
    move-exception p0

    goto :goto_17

    :catch_15
    move-exception p0

    goto :goto_1d

    :goto_17
    const-string v1, "isKidsModeOpened Exception:"

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_22

    :goto_1d
    const-string v1, "isKidsModeOpened RuntimeException:"

    invoke-static {p0, v1, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_22
    const/4 p0, 0x1

    return p0
.end method

.method public static B(Landroid/content/Context;)Z
    .registers 4

    const-string v0, "SystemUtil"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "tv_disable_advertisement"

    invoke-static {p0, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_d} :catch_14
    .catchall {:try_start_3 .. :try_end_d} :catchall_12

    const/4 v0, 0x1

    if-ne v0, p0, :cond_11

    return v0

    :cond_11
    return v1

    :catchall_12
    move-exception p0

    goto :goto_16

    :catch_14
    move-exception p0

    goto :goto_1c

    :goto_16
    const-string v2, "isFreeOfAd Exception:"

    invoke-static {v2, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_21

    :goto_1c
    const-string v2, "isFreeOfAd RuntimeException:"

    invoke-static {p0, v2, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_21
    return v1
.end method

.method public static C(Landroid/content/Context;)Z
    .registers 3

    const-string v0, "SystemUtil"

    :try_start_2
    const-string v1, "audio"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    invoke-virtual {p0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result p0
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_e} :catch_11
    .catchall {:try_start_2 .. :try_end_e} :catchall_f

    return p0

    :catchall_f
    move-exception p0

    goto :goto_13

    :catch_11
    move-exception p0

    goto :goto_19

    :goto_13
    const-string v1, "isMusicActive Exception:"

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1e

    :goto_19
    const-string v1, "isMusicActive RuntimeException:"

    invoke-static {p0, v1, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1e
    const/4 p0, 0x0

    return p0
.end method

.method public static D(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    const-string v0, "UNKNOWN"

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v2

    const-string v3, "CN"

    if-eqz v2, :cond_26

    move-object v0, v3

    goto :goto_2e

    :cond_26
    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2d

    goto :goto_2e

    :cond_2d
    move-object v0, v1

    :goto_2e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k(Ljava/lang/String;)V

    return-object v0
.end method

.method public static E(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, "UNKNOWN"

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->D(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;Landroid/content/ContentResolver;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->a(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const-string p0, "CN"

    return-object p0

    :cond_1a
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->b(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    const-string p0, "HK"

    return-object p0

    :cond_23
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->c(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2c

    const-string p0, "EU"

    return-object p0

    :cond_2c
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->d(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_35

    const-string p0, "RU"

    return-object p0

    :cond_35
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, p0, v2

    const-string v1, "SystemUtil"

    const-string v2, "getSiteCode error, countryCode %s not belong to any site."

    invoke-static {v1, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static F(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->al()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_25

    const-string v0, "ro.product.manufacturer"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    :cond_1c
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->P(Ljava/lang/String;)V

    :cond_25
    return-object v0
.end method

.method public static G(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ah()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_25

    const-string v0, "ro.product.brand"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    sget-object v0, Landroid/os/Build;->BOARD:Ljava/lang/String;

    :cond_1c
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->L(Ljava/lang/String;)V

    :cond_25
    return-object v0
.end method

.method public static H(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ak()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_27

    const-string v0, "ro.product.model"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    :cond_1c
    if-eqz v0, :cond_24

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :cond_24
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->O(Ljava/lang/String;)V

    :cond_27
    return-object v0
.end method

.method public static I(Landroid/content/Context;)I
    .registers 3

    :try_start_0
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/al;->i()I

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    :catchall_9
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "SystemUtil"

    const-string v1, "getCurUsedUserId %s"

    invoke-static {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 p0, -0x3e7

    return p0
.end method

.method public static J(Landroid/content/Context;)I
    .registers 2

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_b

    return v0

    :cond_b
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    if-nez p0, :cond_12

    return v0

    :cond_12
    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    return p0
.end method

.method public static K(Landroid/content/Context;)I
    .registers 3

    const-string v0, "SystemUtil"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/aj;->l()Z

    move-result v1

    if-eqz v1, :cond_22

    :try_start_c
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "pure_mode_state"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_16
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_c .. :try_end_16} :catch_1f
    .catchall {:try_start_c .. :try_end_16} :catchall_19

    rsub-int/lit8 p0, p0, 0x1

    return p0

    :catchall_19
    const-string p0, "get pureModeState error."

    :goto_1b
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_22

    :catch_1f
    const-string p0, "get pureModeState error, setting not found."

    goto :goto_1b

    :cond_22
    :goto_22
    const/4 p0, 0x0

    return p0
.end method

.method public static L(Landroid/content/Context;)I
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "hw_multiwindow_height_of_drag_bar"

    const-string v3, "dimen"

    const-string v4, "androidhwext"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1c

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1a

    return p0

    :catchall_1a
    move-exception p0

    goto :goto_1d

    :cond_1c
    return v0

    :goto_1d
    const-string v1, "SystemUtil"

    const-string v2, "getMultiWindowDragBarHeight "

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method public static M(Landroid/content/Context;)I
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "navigation_bar_height"

    invoke-virtual {p0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_19

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_19
    return v0
.end method

.method public static N(Landroid/content/Context;)Z
    .registers 5

    const-string v0, "android.permission.INTERACT_ACROSS_USERS"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->I(Landroid/content/Context;)I

    move-result p0

    goto :goto_16

    :cond_e
    const-string p0, "SystemUtil"

    const-string v0, "no get user id permission"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_16
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->k()I

    move-result v0

    const/4 v2, 0x1

    const/16 v3, -0x3e7

    if-eq p0, v3, :cond_26

    if-ne v0, v3, :cond_22

    goto :goto_26

    :cond_22
    if-ne p0, v0, :cond_25

    return v2

    :cond_25
    return v1

    :cond_26
    :goto_26
    return v2
.end method

.method public static O(Landroid/content/Context;)Landroid/app/Activity;
    .registers 2

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_12

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_b

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_b
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method public static P(Landroid/content/Context;)V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh$3;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->e(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static Q(Landroid/content/Context;)Z
    .registers 2

    const-string v0, "com.huawei.featurelayer.sharedfeature.xrkit.sdk.remoteloader.XrKitFeatureFactory"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/remoteloader/XrKitFeatureFactory;->isXrKitExist(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static R(Landroid/content/Context;)V
    .registers 4

    const-string v0, "SystemUtil"

    if-eqz p0, :cond_2d

    :try_start_4
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_9

    goto :goto_2d

    :cond_9
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_19

    const-string p0, "window is null"

    :goto_13
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_17
    move-exception p0

    goto :goto_30

    :cond_19
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    and-int/lit8 v1, v1, -0x5

    or-int/lit16 v1, v1, 0x1f00

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void

    :cond_2d
    :goto_2d
    const-string p0, "para err"
    :try_end_2f
    .catchall {:try_start_4 .. :try_end_2f} :catchall_17

    goto :goto_13

    :goto_30
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "showContentInNaviBar err: %s"

    invoke-static {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static S(Landroid/content/Context;)Z
    .registers 3

    :try_start_0
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/al;->b()Z

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    :catchall_9
    move-exception p0

    const-string v0, "SystemUtil"

    const-string v1, "isInMultiWindowMode "

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static T(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {p0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " countryStr:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method private static U(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " languageStr:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method private static V(Landroid/content/Context;)Z
    .registers 6

    const-string v0, "SystemUtil"

    const-string v1, "isDeviceProvisioned: "

    const/4 v2, 0x1

    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v3, "device_provisioned"

    const/4 v4, 0x0

    invoke-static {p0, v3, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v2, :cond_13

    goto :goto_14

    :cond_13
    const/4 v2, 0x0

    :goto_14
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_23} :catch_2a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_23} :catch_24

    return v2

    :catch_24
    const-string p0, "isDeviceProvisioned Exception"

    :goto_26
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    :catch_2a
    const-string p0, "isDeviceProvisioned RuntimeException"

    goto :goto_26

    :goto_2d
    return v2
.end method

.method private static W(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.HOME"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.category.DEFAULT"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.huawei.hwstartupguide"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-nez p0, :cond_21

    return v0

    :cond_21
    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_31

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_2f

    if-lez p0, :cond_31

    const/4 p0, 0x1

    return p0

    :catchall_2f
    move-exception p0

    goto :goto_32

    :cond_31
    return v0

    :goto_32
    const-string v1, "SystemUtil"

    const-string v2, "isOOBEActivityEnabled "

    invoke-static {v2, v1, p0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method private static X(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.HOME"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.category.DEFAULT"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.google.android.setupwizard"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-nez p0, :cond_21

    return v0

    :cond_21
    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_31

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_2f

    if-lez p0, :cond_31

    const/4 p0, 0x1

    return p0

    :catchall_2f
    move-exception p0

    goto :goto_32

    :cond_31
    return v0

    :goto_32
    const-string v1, "SystemUtil"

    const-string v2, "isSetupWizardEnabled "

    invoke-static {v2, v1, p0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method private static Y(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-nez p0, :cond_f

    return v0

    :cond_f
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p0, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget v2, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p0, v3}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    iget p0, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v1, v3

    if-gtz v1, :cond_33

    sub-int/2addr v2, p0

    if-lez v2, :cond_32

    goto :goto_33

    :cond_32
    return v0

    :cond_33
    :goto_33
    const/4 p0, 0x1

    return p0
.end method

.method private static Z(Landroid/content/Context;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    const/4 v3, 0x1

    if-lt v1, v2, :cond_28

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->q(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v1, "SystemUtil"

    const-string v4, "isGesture: %s"

    invoke-static {v1, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p0, :cond_27

    return v3

    :cond_27
    return v0

    :cond_28
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v1, "bool"

    const-string v2, "android"

    const-string v4, "config_showNavigationBar"

    invoke-virtual {p0, v4, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_3d

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    goto :goto_3e

    :cond_3d
    const/4 p0, 0x0

    :goto_3e
    const-string v1, "qemu.hw.mainkeys"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4d

    return v0

    :cond_4d
    const-string v0, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    return v3

    :cond_56
    return p0
.end method

.method public static a(IZ)I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x2

    if-le p0, v1, :cond_8

    const v2, 0x7f0801fb

    goto :goto_c

    :cond_8
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(ZZ)I

    move-result v2

    :goto_c
    if-le p0, v1, :cond_12

    const p0, 0x7f0801fa

    goto :goto_16

    :cond_12
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(ZZ)I

    move-result p0

    :goto_16
    if-eqz p1, :cond_19

    return v2

    :cond_19
    return p0
.end method

.method public static a(Landroid/content/Context;I)I
    .registers 2

    if-nez p1, :cond_7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->n(Landroid/content/Context;)I

    move-result p0

    return p0

    :cond_7
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->m(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public static a(Z)I
    .registers 2

    const/4 v0, 0x0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(ZZ)I

    move-result p0

    return p0
.end method

.method public static a(ZZ)I
    .registers 3

    if-eqz p0, :cond_6

    const v0, 0x7f0801da

    goto :goto_9

    :cond_6
    const v0, 0x7f0801ff

    :goto_9
    if-eqz p0, :cond_f

    const p0, 0x7f0801db

    goto :goto_12

    :cond_f
    const p0, 0x7f080203

    :goto_12
    if-eqz p1, :cond_15

    return v0

    :cond_15
    return p0
.end method

.method public static a(Landroid/content/Context;II)Ljava/lang/String;
    .registers 9

    const-string v0, "get name for uid error"

    const-string v1, "SystemUtil"

    const-string v2, "pkg="

    const-string v3, ""

    if-nez p0, :cond_b

    return-object v3

    :cond_b
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    if-nez v4, :cond_12

    return-object v3

    :cond_12
    :try_start_12
    invoke-virtual {v4, p1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_30

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_30

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    move-object v3, p0

    :cond_30
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_44

    invoke-virtual {v4, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_44

    const/4 p1, 0x0

    aget-object p0, p0, p1
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_43} :catch_45
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_43} :catch_45
    .catchall {:try_start_12 .. :try_end_43} :catchall_45

    return-object p0

    :cond_44
    return-object v3

    :catch_45
    :catchall_45
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string v0, "SystemUtil"

    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_4} :catch_19
    .catchall {:try_start_2 .. :try_end_4} :catchall_17

    const/16 v2, 0x1b

    const-string v3, "android.os.SystemProperties"

    if-lt v1, v2, :cond_1e

    :try_start_a
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->d()Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v1, "com.hihonor.android.os.SystemPropertiesEx"

    :goto_12
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    goto :goto_22

    :catchall_17
    move-exception p0

    goto :goto_3b

    :catch_19
    move-exception p0

    goto :goto_41

    :cond_1b
    const-string v1, "com.huawei.android.os.SystemPropertiesEx"
    :try_end_1d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_a .. :try_end_1d} :catch_1e
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_1d} :catch_19
    .catchall {:try_start_a .. :try_end_1d} :catchall_17

    goto :goto_12

    :catch_1e
    :cond_1e
    :try_start_1e
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    :goto_22
    const-string v2, "get"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v6

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_3a
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_3a} :catch_19
    .catchall {:try_start_1e .. :try_end_3a} :catchall_17

    goto :goto_47

    :goto_3b
    const-string v1, "getSystemProperties Exception:"

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_46

    :goto_41
    const-string v1, "getSystemProperties RuntimeException:"

    invoke-static {p0, v1, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_46
    const/4 p0, 0x0

    :goto_47
    return-object p0
.end method

.method public static a(Landroid/app/Activity;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e()Z

    move-result v0

    if-nez v0, :cond_44

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_44

    :cond_14
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    new-instance v1, Landroid/widget/RelativeLayout;

    invoke-direct {v1, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0600f3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_44
    :goto_44
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/high16 v0, 0x4000000

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    return-void
.end method

.method public static a(Landroid/app/Activity;I)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    :try_start_3
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    return-void

    :catchall_7
    move-exception p0

    const-string p1, "SystemUtil"

    const-string v0, "set Requested Orientation Exception: "

    invoke-static {v0, p1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;Landroid/content/Context;)V
    .registers 8

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v1, "SystemUtil"

    if-eqz p1, :cond_67

    if-nez p0, :cond_9

    goto :goto_67

    :cond_9
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->O(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    if-nez p1, :cond_15

    const-string p0, "parent activity is null"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p1, :cond_61

    if-nez p0, :cond_22

    goto :goto_61

    :cond_22
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iget v4, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v5, 0x4000000

    or-int/2addr v4, v5

    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v4, 0x1c

    if-lt v0, v4, :cond_3c

    invoke-static {v3}, La0/g;->a(Landroid/view/WindowManager$LayoutParams;)I

    move-result v0

    invoke-static {v2, v0}, La9/a;->g(Landroid/view/WindowManager$LayoutParams;I)V

    :cond_3c
    invoke-virtual {p0, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/Window;->getNavigationBarColor()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p1, :cond_5b

    if-nez p0, :cond_53

    goto :goto_5b

    :cond_53
    invoke-virtual {p1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void

    :cond_5b
    :goto_5b
    const-string p0, "decorView is null"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_61
    :goto_61
    const-string p0, "window is null"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_67
    :goto_67
    const-string p0, "para is null"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;Lcom/huawei/openalliance/ad/ppskit/views/n;)V
    .registers 5

    if-eqz p0, :cond_43

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_43

    :cond_9
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const-string v1, "SystemUtil"

    if-nez v0, :cond_17

    const-string p0, "get safe padding, window is null"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    :try_start_17
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/al;->a(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/dh$2;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/al;Lcom/huawei/openalliance/ad/ppskit/views/n;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V
    :try_end_2e
    .catchall {:try_start_17 .. :try_end_2e} :catchall_2f

    return-void

    :catchall_2f
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p0, p1, v0

    const-string p0, "getSafePadding ex: %s"

    invoke-static {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_43
    :goto_43
    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    const-string v0, "start activity error"

    const-string v1, "SystemUtil"

    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    :try_start_8
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {p1, v2}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_10
    .catch Landroid/content/ActivityNotFoundException; {:try_start_8 .. :try_end_10} :catch_11
    .catchall {:try_start_8 .. :try_end_10} :catchall_11

    return-void

    :catch_11
    :catchall_11
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    return-void

    :catchall_1d
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    aput-object p0, p1, p2

    const-string p0, "SystemUtil"

    const-string p2, "open activity by deeplink error, %s"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static a(Landroid/view/View;Landroid/app/Activity;)V
    .registers 5

    const-string v0, "SystemUtil"

    if-nez p1, :cond_a

    const-string p0, "has no activity"

    :goto_6
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string p0, "not huawei phone"

    goto :goto_6

    :cond_13
    if-nez p0, :cond_18

    const-string p0, "has no rootview"

    goto :goto_6

    :cond_18
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_21

    const-string p0, "has no window"

    goto :goto_6

    :cond_21
    :try_start_21
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    invoke-interface {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/al;->a(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/dh$1;

    invoke-direct {v2, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/al;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V
    :try_end_38
    .catch Ljava/lang/NoSuchMethodError; {:try_start_21 .. :try_end_38} :catch_40
    .catchall {:try_start_21 .. :try_end_38} :catchall_39

    return-void

    :catchall_39
    move-exception p0

    const-string p1, "adaptRingScreen error:"

    invoke-static {p1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_45

    :catch_40
    const-string p0, "adaptRingScreen NoSuchMethodError setDisplaySideMode"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_45
    return-void
.end method

.method public static a(Landroid/widget/ImageView;)V
    .registers 2

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_f

    const/high16 v0, -0x40800000    # -1.0f

    :goto_b
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    return-void

    :cond_f
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_b
.end method

.method public static a()Z
    .registers 3

    const-string v0, "ro.product.locale.region"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "cn"

    if-nez v1, :cond_13

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_13
    const-string v0, "ro.product.locale"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2a

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0

    :cond_2a
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_39

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_39
    const/4 v0, 0x0

    return v0
.end method

.method public static a(I)Z
    .registers 3

    const/4 v0, 0x1

    if-eq v0, p0, :cond_a

    const/16 v1, 0x9

    if-ne v1, p0, :cond_8

    goto :goto_a

    :cond_8
    const/4 p0, 0x0

    return p0

    :cond_a
    :goto_a
    return v0
.end method

.method public static a(IIIII)Z
    .registers 5

    sub-int/2addr p0, p2

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    if-gt p0, p4, :cond_11

    sub-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p0

    if-le p0, p4, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    :goto_11
    const/4 p0, 0x1

    return p0
.end method

.method public static a(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->p(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_e

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string v1, "SystemUtil"

    const-string v2, "checkPermissions context=%s permission=%s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static a(Landroid/view/View;)[I
    .registers 2

    const/4 v0, 0x2

    new-array v0, v0, [I

    if-eqz p0, :cond_8

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    :cond_8
    return-object v0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/nz;)[I
    .registers 2

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_b

    check-cast p0, Landroid/view/View;

    :goto_6
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/view/View;)[I

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    goto :goto_6
.end method

.method public static a(Landroid/content/Context;Landroid/content/ContentResolver;)[Ljava/lang/String;
    .registers 12

    const-string v1, "SystemUtil"

    const-string v2, "getSiteCountryRel "

    const/4 v3, 0x0

    if-eqz p0, :cond_89

    if-nez p1, :cond_b

    goto/16 :goto_89

    :cond_b
    :try_start_b
    const-string v0, "/site_country_relation"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_1a} :catch_66
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_1a} :catch_62
    .catchall {:try_start_b .. :try_end_1a} :catchall_5f

    if-eqz p0, :cond_59

    :try_start_1c
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_59

    const-string p1, "dr1"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    const-string v0, "dr2"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    const-string v4, "dr3"

    invoke-interface {p0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    const-string v5, "dr4"

    invoke-interface {p0, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    filled-new-array {p1, v0, v4, v5}, [Ljava/lang/String;

    move-result-object p1
    :try_end_4e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c .. :try_end_4e} :catch_7a
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_4e} :catch_56
    .catchall {:try_start_1c .. :try_end_4e} :catchall_52

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1

    :catchall_52
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    goto :goto_83

    :catch_56
    move-exception v0

    move-object p1, v0

    goto :goto_68

    :cond_59
    if-eqz p0, :cond_82

    :goto_5b
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_82

    :catchall_5f
    move-exception v0

    move-object p1, v0

    goto :goto_83

    :catch_62
    move-exception v0

    move-object p1, v0

    move-object p0, v3

    goto :goto_68

    :catch_66
    move-object p0, v3

    goto :goto_7a

    :goto_68
    :try_start_68
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_82

    goto :goto_5b

    :catch_7a
    :goto_7a
    const-string p1, "getSiteCountryRel IllegalArgumentException"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7f
    .catchall {:try_start_68 .. :try_end_7f} :catchall_52

    if-eqz p0, :cond_82

    goto :goto_5b

    :cond_82
    :goto_82
    return-object v3

    :goto_83
    if-eqz v3, :cond_88

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_88
    throw p1

    :cond_89
    :goto_89
    return-object v3
.end method

.method private static aa(Landroid/content/Context;)I
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "uimode"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Landroid/app/UiModeManager;

    if-nez v1, :cond_f

    return v0

    :cond_f
    check-cast p0, Landroid/app/UiModeManager;

    invoke-virtual {p0}, Landroid/app/UiModeManager;->getNightMode()I

    move-result p0

    return p0
.end method

.method public static b(Landroid/content/Context;I)I
    .registers 2

    if-nez p1, :cond_7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->m(Landroid/content/Context;)I

    move-result p0

    return p0

    :cond_7
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->n(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public static b()Ljava/lang/String;
    .registers 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const-string v0, ""

    return-object v0
.end method

.method public static b(I)Ljava/lang/String;
    .registers 5

    const-string v0, "SystemUtil"

    const-string v1, "get hpn err,id = "

    :try_start_4
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->d()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-static {}, Lcom/hihonor/android/telephony/HwTelephonyManager;->getDefault()Lcom/hihonor/android/telephony/HwTelephonyManager;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/hihonor/android/telephony/HwTelephonyManager;->getLine1NumberFromImpu(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1d

    :catchall_13
    move-exception p0

    goto :goto_33

    :cond_15
    invoke-static {}, Landroid/telephony/HwTelephonyManager;->getDefault()Landroid/telephony/HwTelephonyManager;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/telephony/HwTelephonyManager;->getLine1NumberFromImpu(I)Ljava/lang/String;

    move-result-object v2

    :goto_1d
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_32

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_32
    .catchall {:try_start_4 .. :try_end_32} :catchall_13

    :cond_32
    return-object v2

    :goto_33
    const-string v1, "get hpn err: "

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p0, ""

    return-object p0
.end method

.method public static b(Landroid/app/Activity;)Ljava/lang/String;
    .registers 10

    const-string v0, "begin getCallerAppPackageName:"

    const-string v1, "SystemUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v2, 0x1

    :try_start_9
    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/os/IBinder;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "getActivityToken"

    invoke-static {p0, v4, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v4, v6, v5

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_1c
    .catchall {:try_start_9 .. :try_end_1c} :catchall_3d

    const/16 v7, 0x1c

    const-string v8, "getLaunchedFromUid"

    if-lt v4, v7, :cond_3f

    :try_start_22
    const-string v4, "android.app.ActivityManager"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v7, "getService"

    invoke-virtual {v4, v7, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v7, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v8, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :goto_36
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_54

    :catchall_3d
    move-exception p0

    goto :goto_80

    :cond_3f
    const-string v4, "android.app.ActivityManagerNative"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v7, "getDefault"

    invoke-virtual {v4, v7, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v7, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v8, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_36

    :goto_54
    const-string v4, "callingUid is : %s"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v7, v2, [Ljava/lang/Object;

    aput-object v6, v7, v5

    invoke-static {v1, v4, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7a

    array-length v3, p0

    if-lez v3, :cond_7a

    aget-object v0, p0, v5

    const-string p0, "packageName is : %s"

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    invoke-static {v1, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_7a
    const-string p0, "cannot getPackageName"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7f
    .catchall {:try_start_22 .. :try_end_7f} :catchall_3d

    return-object v0

    :goto_80
    const-string v2, "getPackageName error : "

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static b(Landroid/content/Context;)Z
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/jw;->d()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static b(Landroid/content/Context;Landroid/content/Intent;)Z
    .registers 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p0
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_10

    xor-int/2addr p0, v0

    return p0

    :catchall_10
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v0, [Ljava/lang/Object;

    aput-object p0, p1, v1

    const-string p0, "SystemUtil"

    const-string v0, "isIntentAvailable: %s"

    invoke-static {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->p(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_15

    const-string p0, "SystemUtil"

    const-string p1, "sub user and local statement not exists."

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_15
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2d

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result p1

    if-nez p1, :cond_2d

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2c

    goto :goto_2d

    :cond_2c
    return v1

    :cond_2d
    :goto_2d
    const/4 p0, 0x1

    return p0
.end method

.method public static b(Landroid/view/View;)Z
    .registers 1

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static b(Ljava/lang/String;)Z
    .registers 4

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x1

    :try_start_9
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_d

    return v0

    :catchall_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "check available error:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SystemUtil"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public static c(Ljava/lang/String;)I
    .registers 5

    const-string v0, "SystemUtil"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_35

    const-string v2, "\\."

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x4

    if-ge v2, v3, :cond_1b

    const-string p0, "sdkVersion is wrong, please check it!"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :catchall_19
    move-exception p0

    goto :goto_23

    :cond_1b
    const/4 v2, 0x2

    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_19

    return p0

    :goto_23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v1

    const-string p0, "get sdkVersion filed, %s"

    invoke-static {v0, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_35
    return v1
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    :try_start_5
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_5a

    const-string v2, "-"

    if-eqz v1, :cond_34

    :try_start_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->U(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->T(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_2c
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_34
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->U(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->T(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0
    :try_end_59
    .catchall {:try_start_11 .. :try_end_59} :catchall_5a

    goto :goto_2c

    :catchall_5a
    const-string p0, "SystemUtil"

    const-string v1, " getLanguageCode error"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static c(Landroid/content/Context;I)Ljava/lang/String;
    .registers 5

    const-string v0, "SystemUtil"

    const-string v1, "get mpn err,id = "

    :try_start_4
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->d()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-static {p0}, Lcom/hihonor/android/telephony/MSimTelephonyManager;->from(Landroid/content/Context;)Lcom/hihonor/android/telephony/MSimTelephonyManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/hihonor/android/telephony/MSimTelephonyManager;->getLine1Number(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1d

    :catchall_13
    move-exception p0

    goto :goto_33

    :cond_15
    invoke-static {p0}, Landroid/telephony/MSimTelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/MSimTelephonyManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/telephony/MSimTelephonyManager;->getLine1Number(I)Ljava/lang/String;

    move-result-object p0

    :goto_1d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_32
    .catchall {:try_start_4 .. :try_end_32} :catchall_13

    :cond_32
    return-object p0

    :goto_33
    const-string p1, "get mpn err"

    invoke-static {p1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p0, ""

    return-object p0
.end method

.method public static c(Landroid/app/Activity;)V
    .registers 8

    const-string v0, "SystemUtil"

    if-nez p0, :cond_5

    return-void

    :cond_5
    :try_start_5
    const-string v1, "com.huawei.android.dynamicfeature.plugin.language.LanguagePlugin"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->d(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_13

    const-string p0, "cannot get languagePlugin."

    :goto_f
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_13
    const-string v2, "activityInit"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/app/Activity;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v6

    invoke-static {v1, v2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "reload lang when screen changed."
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_27

    goto :goto_f

    :catchall_27
    const-string p0, "reload lang error."

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static c()Z
    .registers 2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    return v1

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_15

    const/4 v1, 0x1

    :try_start_6
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_9} :catch_a
    .catchall {:try_start_6 .. :try_end_9} :catchall_15

    return v1

    :catch_a
    :try_start_a
    const-string p0, "SystemUtil"

    const-string v2, "%s is not in assets"

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    invoke-static {p0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_15

    :catchall_15
    return v0
.end method

.method public static c(Landroid/view/View;)[I
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    new-array p0, p0, [I

    return-object p0

    :cond_a
    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationInWindow([I)V

    return-object v0
.end method

.method public static d()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o:Ljava/lang/String;

    return-object v0

    :cond_b
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->n()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o:Ljava/lang/String;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o:Ljava/lang/String;

    return-object v0
.end method

.method public static d(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    :try_start_5
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->U(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->U(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_30
    .catchall {:try_start_5 .. :try_end_30} :catchall_31

    return-object p0

    :catchall_31
    const-string p0, "SystemUtil"

    const-string v1, " getLanguageCodeWithoutCountry error"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static d(Landroid/content/Context;I)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_3b

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3b

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_20
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningAppProcessInfo;

    iget v2, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    if-ne v2, p1, :cond_20

    iget-object v0, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    if-eqz v0, :cond_20

    array-length v2, v0

    if-lez v2, :cond_20

    const/4 p0, 0x0

    aget-object p0, v0, p0

    return-object p0

    :cond_3b
    return-object v1
.end method

.method private static d(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_13
    return-object p0

    :cond_14
    const-string p0, ""

    return-object p0
.end method

.method public static d(Landroid/app/Activity;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-ge v1, v2, :cond_8

    return v0

    :cond_8
    if-nez p0, :cond_b

    return v0

    :cond_b
    invoke-static {p0}, Lcom/huawei/android/app/ActivityManagerEx;->getActivityWindowMode(Landroid/app/Activity;)I

    move-result p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_16

    const/16 v1, 0x66

    if-ne p0, v1, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    return v0

    :catchall_16
    const-string p0, "SystemUtil"

    const-string v1, "isFreedomWindowMode error"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static d(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static d(Landroid/view/View;)[I
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    new-array p0, p0, [I

    return-object p0

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static e(Landroid/view/View;)Landroid/app/Activity;
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->O(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method public static e()Ljava/lang/String;
    .registers 1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->n()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static e(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {p0}, Ljava/util/Locale;->getScript()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x1

    :try_start_5
    const-string v2, "activity"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_49

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_49

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {p0}, Landroidx/appcompat/app/t;->b(Landroid/app/ActivityManager$RunningTaskInfo;)Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_30

    return v0

    :cond_30
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "isVisible=true"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3d

    return v1

    :cond_3d
    const-string v2, "isVisible=false"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_43
    .catchall {:try_start_5 .. :try_end_43} :catchall_47

    if-eqz p0, :cond_46

    return v0

    :cond_46
    return p1

    :catchall_47
    move-exception p0

    goto :goto_4a

    :cond_49
    return v0

    :goto_4a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p0, p1, v0

    const-string p0, "SystemUtil"

    const-string v1, "judge Foreground err, %s"

    invoke-static {p0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method public static f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_2e

    :cond_d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_26

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "content://com.huawei.hms.contentprovider/com.huawei.hwid.oobe.pps.oaid"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_1a
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0

    :cond_26
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "content://com.huawei.hms.contentprovider/com.huawei.hwid.pps.oaid"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1a

    :cond_2e
    :goto_2e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3c

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "content://com.huawei.hwid.oobe.pps.oaid"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1a

    :cond_3c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "content://com.huawei.hwid.pps.oaid"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1a
.end method

.method public static f()Ljava/lang/String;
    .registers 3

    const-string v0, "ro.product.locale.region"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    return-object v0

    :cond_d
    const-string v0, "ro.product.locale"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_29

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_29

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_29
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_34

    return-object v0

    :cond_34
    const-string v0, ""

    return-object v0
.end method

.method public static f(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-nez v0, :cond_10

    const-string p0, "SystemUtil"

    const-string v0, "pm is null"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0

    :cond_10
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g(Landroid/content/Context;Ljava/lang/String;)J
    .registers 6

    invoke-virtual {p0, p1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_27

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 p0, 0x1

    aput-object p1, v2, p0

    const-string p0, "SystemUtil"

    const-string p1, "db path:%s size:%s"

    invoke-static {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-wide v0

    :cond_27
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public static g(Landroid/content/Context;)Landroid/content/Context;
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "androidhwext:style/Theme.Emui"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_13

    new-instance v1, Landroid/view/ContextThemeWrapper;

    invoke-direct {v1, p0, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_12} :catch_14

    return-object v1

    :cond_13
    return-object p0

    :catch_14
    const-string v0, "SystemUtil"

    const-string v1, "getEMUIAppContext exception"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public static g()Z
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public static h()Z
    .registers 8

    const-string v0, "SystemUtil"

    const/4 v1, 0x1

    :try_start_3
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->d()Z

    move-result v2

    if-eqz v2, :cond_14

    const-string v2, "com.hihonor.android.os.SystemPropertiesEx"

    :goto_b
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    goto :goto_17

    :catchall_10
    move-exception v2

    goto :goto_3e

    :catch_12
    move-exception v2

    goto :goto_44

    :cond_14
    const-string v2, "com.huawei.android.os.SystemPropertiesEx"

    goto :goto_b

    :goto_17
    const-string v3, "getBoolean"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-class v6, Ljava/lang/Boolean;

    aput-object v6, v5, v1

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "ro.tvlauncher.homevision.kidsmode"

    aput-object v5, v4, v7

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v5, v4, v1

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3d} :catch_12
    .catchall {:try_start_3 .. :try_end_3d} :catchall_10

    return v0

    :goto_3e
    const-string v3, "isSupportKidsMode Exception:"

    invoke-static {v3, v0, v2}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_49

    :goto_44
    const-string v3, "isSupportKidsMode RuntimeException:"

    invoke-static {v2, v3, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_49
    return v1
.end method

.method public static h(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    if-nez p0, :cond_f

    return v0

    :cond_f
    :try_start_f
    invoke-virtual {p0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_14

    return p0

    :catch_14
    const-string p0, "SystemUtil"

    const-string v1, "isScreenInteractive has exception"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static i()I
    .registers 1

    const v0, 0x7f0801df

    return v0
.end method

.method public static i(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "keyguard"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    if-nez p0, :cond_f

    return v0

    :cond_f
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result p0

    return p0
.end method

.method public static j()J
    .registers 4

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    return-wide v0

    :catchall_8
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "elapsedRealtimeMillis "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static j(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static k()I
    .registers 3

    :try_start_0
    const-string v0, "android.os.UserHandle"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "myUserId"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    return v0

    :catchall_18
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "SystemUtil"

    const-string v2, "getCurProcessUserId %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v0, -0x3e7

    return v0
.end method

.method public static k(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, "SystemUtil"

    const-string v1, ""

    if-nez p0, :cond_c

    const-string p0, "getLocalCountry context is null"

    :goto_8
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_c
    const-string v2, "phone"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    if-nez p0, :cond_19

    const-string p0, "getLocalCountry tm is null"

    goto :goto_8

    :cond_19
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_24

    return-object v1

    :cond_24
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static l()Z
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ur"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x1

    return v0

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method public static l(Landroid/content/Context;)Z
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "process: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.huawei.hwid.persistent"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_32

    const-string v0, "com.huawei.hms.persistent"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_32

    const-string v0, "com.huawei.hwid.tv.persistent"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_30

    goto :goto_32

    :cond_30
    const/4 p0, 0x0

    return p0

    :cond_32
    :goto_32
    const/4 p0, 0x1

    return p0
.end method

.method public static m()Z
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public static m(Landroid/content/Context;)Z
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "process: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.huawei.hwid.oobe"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_32

    const-string v0, "com.huawei.hms.oobe"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_32

    const-string v0, "com.huawei.hwid.tv.oobe"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_30

    goto :goto_32

    :cond_30
    const/4 p0, 0x0

    return p0

    :cond_32
    :goto_32
    const/4 p0, 0x1

    return p0
.end method

.method private static n()Ljava/lang/String;
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_b

    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    :try_start_b
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentProcessName"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_1f

    return-object v0

    :catchall_1f
    move-exception v0

    const-string v1, "SystemUtil"

    const-string v2, "get pro name "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string v0, ""

    return-object v0
.end method

.method public static n(Landroid/content/Context;)V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1c
    .end annotation

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_3a

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setWebDataDir processName: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SystemUtil"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_1d
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3a

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3a

    invoke-static {v0}, Landroid/webkit/WebView;->setDataDirectorySuffix(Ljava/lang/String;)V
    :try_end_30
    .catch Ljava/lang/IllegalStateException; {:try_start_1d .. :try_end_30} :catch_37
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_30} :catch_31

    return-void

    :catch_31
    const-string p0, "setDataDirectorySuffix Exception"

    :goto_33
    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3a

    :catch_37
    const-string p0, "setDataDirectorySuffix already initialized"

    goto :goto_33

    :cond_3a
    :goto_3a
    return-void
.end method

.method public static o(Landroid/content/Context;)Z
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1b

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->V(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->W(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1a

    :cond_19
    return v2

    :cond_1a
    :goto_1a
    return v1

    :cond_1b
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->V(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->W(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->X(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2e

    goto :goto_2f

    :cond_2e
    return v2

    :cond_2f
    :goto_2f
    return v1
.end method

.method public static p(Landroid/content/Context;)Z
    .registers 8

    const-string v0, "SystemUtil"

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "android.permission.INTERACT_ACROSS_USERS"

    invoke-static {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_11

    const-string p0, "no get user id permission"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_11
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->I(Landroid/content/Context;)I

    move-result p0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->k()I

    move-result v2

    const-string v3, "userIdEx: %s, processUserId: %s"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v1

    const/4 v4, 0x1

    aput-object v5, v6, v4

    invoke-static {v0, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_39

    const/16 v0, -0x3e7

    if-ne v0, p0, :cond_33

    move p0, v2

    :cond_33
    if-eq v0, p0, :cond_38

    if-eqz p0, :cond_38

    return v4

    :cond_38
    return v1

    :catchall_39
    const-string p0, "get is sub user exception."

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public static q(Landroid/content/Context;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "dimen"

    const-string v3, "android"

    const-string v4, "navigation_bar_height"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_25

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->Z(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->Y(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_25

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_25
    return v0
.end method

.method public static r(Landroid/content/Context;)V
    .registers 3

    const-string v0, "SystemUtil"

    const-string v1, "open network setting."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.WIFI_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    :cond_1e
    const-string v0, "tvsetting://com.huawei.homevision.settings/network"

    const-string v1, "com.huawei.homevision.settings"

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static s(Landroid/content/Context;)Z
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x1

    if-le v0, v1, :cond_f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->aa(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_f

    return v2

    :cond_f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->u(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_16

    return v2

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static t(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    const-string v0, "SystemUtil"

    const-string v1, "#"

    if-eqz p0, :cond_7e

    :try_start_6
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v2, 0x7f0600dc

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, " color=%s"

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    invoke-static {v0, p0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6b} :catch_6c

    return-object p0

    :catch_6c
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "catch theme color exception:"

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7e
    const/4 p0, 0x0

    return-object p0
.end method

.method public static u(Landroid/content/Context;)Z
    .registers 2

    if-eqz p0, :cond_10

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->t(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "#FF3F97E9"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static v(Landroid/content/Context;)Z
    .registers 4

    const-string v0, "SystemUtil"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "display_notch_status"

    invoke-static {p0, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_d
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_3 .. :try_end_d} :catch_10
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    goto :goto_30

    :catchall_e
    move-exception p0

    goto :goto_12

    :catch_10
    move-exception p0

    goto :goto_24

    :goto_12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "isNotchEnable Throwable:"

    :goto_1c
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2f

    :goto_24
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "isNotchEnable error:"

    goto :goto_1c

    :goto_2f
    const/4 p0, 0x0

    :goto_30
    if-nez p0, :cond_33

    const/4 v1, 0x1

    :cond_33
    return v1
.end method

.method public static w(Landroid/content/Context;)I
    .registers 2

    if-nez p0, :cond_3

    goto :goto_9

    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_c

    :goto_9
    const/16 p0, 0x78

    return p0

    :cond_c
    const v0, 0x7f07019c

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p0

    return p0
.end method

.method public static x(Landroid/content/Context;)V
    .registers 8

    const-string v0, "SystemUtil"

    if-nez p0, :cond_a

    const-string p0, "context is null"

    :goto_6
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    const-string v1, "fix InputMethodManagerLeak"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "input_method"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-nez v1, :cond_1c

    const-string p0, "inputMethodManager is null"

    goto :goto_6

    :cond_1c
    const-string v2, "mServedView"

    const-string v3, "mNextServedView"

    const-string v4, "mCurRootView"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_27
    const/4 v4, 0x3

    if-ge v3, v4, :cond_65

    aget-object v4, v2, v3

    :try_start_2c
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z

    move-result v5

    if-nez v5, :cond_46

    const-string v5, "field is not accessible"

    invoke-static {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    goto :goto_46

    :catchall_44
    move-exception v4

    goto :goto_5d

    :cond_46
    :goto_46
    invoke-virtual {v4, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_62

    instance-of v6, v5, Landroid/view/View;

    if-eqz v6, :cond_62

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    if-ne v5, p0, :cond_65

    const/4 v5, 0x0

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_5c
    .catchall {:try_start_2c .. :try_end_5c} :catchall_44

    goto :goto_62

    :goto_5d
    const-string v5, "clear impurt method error:"

    invoke-static {v5, v0, v4}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_62
    :goto_62
    add-int/lit8 v3, v3, 0x1

    goto :goto_27

    :cond_65
    return-void
.end method

.method public static y(Landroid/content/Context;)I
    .registers 6

    const/4 v0, 0x1

    if-nez p0, :cond_4

    goto :goto_3e

    :cond_4
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v1, :cond_2a

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    if-nez v1, :cond_17

    goto :goto_2a

    :cond_17
    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result p0

    if-ne p0, v0, :cond_1e

    return v3

    :cond_1e
    if-ne p0, v2, :cond_23

    const/16 p0, 0x9

    return p0

    :cond_23
    const/4 v1, 0x3

    if-ne p0, v1, :cond_29

    const/16 p0, 0x8

    return p0

    :cond_29
    return v0

    :cond_2a
    :goto_2a
    const-string v1, "SystemUtil"

    const-string v4, "Failed to get display orientation info."

    invoke-static {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    if-ne p0, v2, :cond_3e

    return v3

    :cond_3e
    :goto_3e
    return v0
.end method

.method public static z(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(I)Z

    move-result p0

    return p0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.dh.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.dh$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/dh$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/al;

.field final synthetic b:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/al;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$1;->a:Lcom/huawei/openalliance/ad/ppskit/al;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$1;->b:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 8

    const-string p1, "SystemUtil"

    :try_start_2
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$1;->a:Lcom/huawei/openalliance/ad/ppskit/al;

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/al;->a(Landroid/view/WindowInsets;)Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_2c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$1;->b:Landroid/view/View;

    if-eqz v1, :cond_2c

    iget v2, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$1;->b:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/view/View;->setPadding(IIII)V
    :try_end_1f
    .catch Ljava/lang/NoSuchMethodError; {:try_start_2 .. :try_end_1f} :catch_27
    .catchall {:try_start_2 .. :try_end_1f} :catchall_20

    return-object p2

    :catchall_20
    move-exception v0

    const-string v1, "initOnApplyWindowInsets error:"

    invoke-static {v1, p1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2c

    :catch_27
    const-string v0, "initOnApplyWindowInsets NoSuchMethodError getDisplaySideRegion"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2c
    :goto_2c
    return-object p2
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.dh.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.dh$2)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/dh$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/al;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/n;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/al;Lcom/huawei/openalliance/ad/ppskit/views/n;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$2;->a:Lcom/huawei/openalliance/ad/ppskit/al;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 8

    const-string p1, "SystemUtil"

    :try_start_2
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$2;->a:Lcom/huawei/openalliance/ad/ppskit/al;

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/al;->a(Landroid/view/WindowInsets;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_26

    const-string v1, "got safe padding: %s"

    const/4 v2, 0x0

    if-nez v0, :cond_15

    const/4 v3, 0x0

    goto :goto_17

    :cond_15
    iget v3, v0, Landroid/graphics/Rect;->right:I

    :goto_17
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v2

    invoke-static {p1, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_26

    :catchall_24
    move-exception v0

    goto :goto_32

    :cond_26
    :goto_26
    if-eqz v0, :cond_3d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/n;

    if-eqz v1, :cond_3d

    iget v0, v0, Landroid/graphics/Rect;->right:I

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/n;->a(I)V
    :try_end_31
    .catch Ljava/lang/NoSuchMethodError; {:try_start_2 .. :try_end_31} :catch_38
    .catchall {:try_start_2 .. :try_end_31} :catchall_24

    return-object p2

    :goto_32
    const-string v1, "getRingScreenSafePadding error:"

    invoke-static {v1, p1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3d

    :catch_38
    const-string v0, "getRingScreenSafePadding NoSuchMethodError getDisplaySideRegion"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3d
    :goto_3d
    return-object p2
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.dh.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.utils.dh$3)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/dh$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$3;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$3;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->aN()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "SystemUtil"

    const-string v5, "lastReadTime is %s"

    invoke-static {v3, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    const-wide/32 v1, 0x5265c00

    cmp-long v6, v4, v1

    if-ltz v6, :cond_34

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dh$3;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ac;->a(Landroid/content/Context;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->q(J)V

    return-void

    :cond_34
    const-string v0, "query account info frequently"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
