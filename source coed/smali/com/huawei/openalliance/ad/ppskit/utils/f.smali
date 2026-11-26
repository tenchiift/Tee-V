###### Class com.huawei.openalliance.ad.ppskit.utils.f (com.huawei.openalliance.ad.ppskit.utils.f)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/f;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AdInfoUtil"

.field private static final b:I = 0x64


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic A(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->D(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static B(Landroid/content/Context;)Landroid/util/DisplayMetrics;
    .registers 4

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    const/4 v1, 0x0

    if-nez p0, :cond_9

    return-object v1

    :cond_9
    const-string v2, "window"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-nez p0, :cond_14

    return-object v1

    :cond_14
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    if-nez p0, :cond_1b

    return-object v1

    :cond_1b
    invoke-virtual {p0, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    return-object v0
.end method

.method private static C(Landroid/content/Context;)Ljava/lang/String;
    .registers 11

    const-string v1, "AdInfoUtil"

    const-string v2, "getWebviewUserAgent "

    const/4 v3, 0x0

    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Lcom/huawei/openalliance/ad/ppskit/constant/fs;->G:Landroid/net/Uri;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_13} :catch_39
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_13} :catch_36
    .catchall {:try_start_5 .. :try_end_13} :catchall_34

    if-eqz p0, :cond_2e

    :try_start_15
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2e

    const-string v0, "ua"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_25} :catch_4d
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_25} :catch_2c
    .catchall {:try_start_15 .. :try_end_25} :catchall_29

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0

    :catchall_29
    move-exception v0

    move-object v3, p0

    goto :goto_56

    :catch_2c
    move-exception v0

    goto :goto_3b

    :cond_2e
    if-eqz p0, :cond_55

    :goto_30
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_55

    :catchall_34
    move-exception v0

    goto :goto_56

    :catch_36
    move-exception v0

    move-object p0, v3

    goto :goto_3b

    :catch_39
    move-object p0, v3

    goto :goto_4d

    :goto_3b
    :try_start_3b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_55

    goto :goto_30

    :catch_4d
    :goto_4d
    const-string v0, "getWebviewUserAgent IllegalArgumentException"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_52
    .catchall {:try_start_3b .. :try_end_52} :catchall_29

    if-eqz p0, :cond_55

    goto :goto_30

    :cond_55
    :goto_55
    return-object v3

    :goto_56
    if-eqz v3, :cond_5b

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_5b
    throw v0
.end method

.method private static D(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    const-string v0, "AdInfoUtil"

    :try_start_2
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->n(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->C(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_16

    :catchall_10
    move-exception p0

    goto :goto_32

    :cond_12
    invoke-static {p0}, Landroid/webkit/WebSettings;->getDefaultUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    :goto_16
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_27

    const-string v1, "get ua:%s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_27
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f()Ljava/lang/String;

    move-result-object p0
    :try_end_31
    .catch Landroid/util/AndroidRuntimeException; {:try_start_2 .. :try_end_31} :catch_3c
    .catchall {:try_start_2 .. :try_end_31} :catchall_10

    goto :goto_42

    :goto_32
    const-string v1, "getUserAgent fail: "

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_37
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f()Ljava/lang/String;

    move-result-object p0

    goto :goto_42

    :catch_3c
    const-string p0, "getUserAgent fail"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_37

    :cond_42
    :goto_42
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4a

    const-string p0, "NOT_FOUND"

    :cond_4a
    return-object p0
.end method

.method private static E(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, "AdInfoUtil"

    const-string v1, "getAgCountryCodeFromAg"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/f$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$8;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x64

    const-string p0, "NOT_FOUND"

    invoke-static {v0, v1, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static F(Landroid/content/Context;)I
    .registers 13

    const-string v0, "com.google.android.marvin.talkback"

    const/4 v1, -0x1

    if-nez p0, :cond_6

    return v1

    :cond_6
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c()I

    move-result v2

    const/16 v3, 0xa

    const-string v4, "get ScreenReader status error, setting not found."

    const-string v5, "get ScreenReader status error."

    const-string v6, "AdInfoUtil"

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ge v2, v3, :cond_8a

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_8a

    :cond_1d
    :try_start_1d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "accessibility_enabled"

    invoke-static {v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2

    if-ne v2, v8, :cond_81

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "enabled_accessibility_services"

    invoke-static {p0, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_36

    return v7

    :cond_36
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.google.android.marvin.talkback.TalkBackService"

    invoke-direct {v2, v0, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Landroid/content/ComponentName;

    const-string v9, "com.bjbyhd.screenreader_huawei"

    const-string v10, "com.bjbyhd.screenreader_huawei.ScreenReaderService"

    invoke-direct {v3, v9, v10}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, Landroid/content/ComponentName;

    const-string v10, ".TalkBackService"

    invoke-direct {v9, v0, v10}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/ComponentName;

    const-string v10, "com.samsung.accessibility"

    const-string v11, "com.samsung.android.app.talkback.TalkBackService"

    invoke-direct {v0, v10, v11}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    invoke-virtual {v9}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_76
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_1d .. :try_end_76} :catch_86
    .catchall {:try_start_1d .. :try_end_76} :catchall_82

    if-nez v2, :cond_80

    if-nez v3, :cond_80

    if-nez v9, :cond_80

    if-eqz p0, :cond_7f

    goto :goto_80

    :cond_7f
    return v7

    :cond_80
    :goto_80
    return v8

    :cond_81
    return v7

    :catchall_82
    invoke-static {v6, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :catch_86
    invoke-static {v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_8a
    :goto_8a
    :try_start_8a
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "accessibility_screenreader_enabled"

    invoke-static {v0, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0

    if-ne v0, v1, :cond_9e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/al;->a(Landroid/content/Context;)I

    move-result v0
    :try_end_9e
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_8a .. :try_end_9e} :catch_a9
    .catchall {:try_start_8a .. :try_end_9e} :catchall_a5

    :cond_9e
    if-ne v0, v8, :cond_a1

    return v8

    :cond_a1
    if-nez v0, :cond_a4

    return v7

    :cond_a4
    return v1

    :catchall_a5
    invoke-static {v6, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :catch_a9
    invoke-static {v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method private static G(Landroid/content/Context;)Landroid/util/DisplayMetrics;
    .registers 3

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    if-nez p0, :cond_8

    goto :goto_12

    :cond_8
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-nez p0, :cond_13

    :goto_12
    return-object v0

    :cond_13
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    return-object v0
.end method

.method public static a(Landroid/content/Context;)I
    .registers 3

    const-string v0, "getDensityDpi fail"

    const-string v1, "AdInfoUtil"

    :try_start_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->B(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object p0

    if-eqz p0, :cond_10

    iget p0, p0, Landroid/util/DisplayMetrics;->densityDpi:I
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_c} :catch_d
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_c} :catch_d

    return p0

    :catch_d
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static a()Ljava/lang/String;
    .registers 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static a(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_12

    const/4 v0, 0x2

    if-eq p0, v0, :cond_f

    const/4 v0, 0x3

    if-eq p0, v0, :cond_c

    const-string p0, "2"

    return-object p0

    :cond_c
    const-string p0, "5"

    return-object p0

    :cond_f
    const-string p0, "4"

    return-object p0

    :cond_12
    const-string p0, "3"

    return-object p0
.end method

.method public static synthetic a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->h(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "getVersionCode fail"

    const-string v1, "AdInfoUtil"

    const/4 v2, 0x0

    :try_start_5
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-nez p0, :cond_c

    return-object v2

    :cond_c
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0
    :try_end_12
    .catch Landroid/util/AndroidRuntimeException; {:try_start_5 .. :try_end_12} :catch_13
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_12} :catch_13

    return-object p0

    :catch_13
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    const-string p1, "hw_sc.product.useBrandCust"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_a

    const-string p1, "NOT_FOUND"

    :cond_a
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->E(Ljava/lang/String;)V

    return-object p1
.end method

.method public static a(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, ","

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/v;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kc;

    move-result-object p0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_16

    const-string p1, ""

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kc;->c(Ljava/lang/String;)V

    return-void

    :cond_16
    invoke-interface {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/kc;->c(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    if-nez v1, :cond_d

    const-string v1, ""

    goto :goto_11

    :cond_d
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    :goto_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x()I

    move-result p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->d(I)Z

    move-result p1

    if-eqz p1, :cond_23

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_23

    const/4 p0, 0x1

    return p0

    :cond_23
    return v0
.end method

.method public static a(Landroid/content/Context;Z)Z
    .registers 2

    if-nez p1, :cond_7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->j(Landroid/content/Context;)Z

    move-result p0

    return p0

    :cond_7
    const/4 p0, 0x1

    return p0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "4"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    return v0
.end method

.method public static b(Landroid/content/Context;)F
    .registers 3

    const-string v0, "getDensity fail"

    const-string v1, "AdInfoUtil"

    :try_start_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->B(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object p0

    if-eqz p0, :cond_10

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_c} :catch_d
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_c} :catch_d

    return p0

    :catch_d
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static b(I)I
    .registers 3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_8

    const/4 v1, 0x3

    if-eq p0, v1, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    return v0
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5

    const-string v0, "getAppVersionCode fail"

    const-string v1, "AdInfoUtil"

    const/4 v2, 0x0

    :try_start_5
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-nez p0, :cond_c

    return v2

    :cond_c
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_e
    .catch Landroid/util/AndroidRuntimeException; {:try_start_5 .. :try_end_e} :catch_f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_e} :catch_f

    return p0

    :catch_f
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method public static b(Landroid/content/Context;Z)I
    .registers 5

    const/4 v0, -0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Z)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 p1, 0x1

    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "childmode_status"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "parentcontrol_screentime_status"

    invoke-static {p0, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_1f
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_b .. :try_end_1f} :catch_27
    .catchall {:try_start_b .. :try_end_1f} :catchall_26

    if-nez v1, :cond_26

    if-nez p0, :cond_24

    return v0

    :cond_24
    const/4 p0, 0x0

    return p0

    :catchall_26
    :cond_26
    return p1

    :catch_27
    :cond_27
    return v0
.end method

.method public static b()Ljava/lang/String;
    .registers 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getScript()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->i(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;Ljava/util/List;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "update xr infos"

    const-string v1, "AdInfoUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto/16 :goto_df

    :cond_f
    const-string v0, "ar"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_19
    :goto_19
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_df

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;

    if-nez v3, :cond_28

    goto :goto_19

    :cond_28
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v7, "file://"

    if-eqz v4, :cond_82

    :try_start_32
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->b()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "arzip"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c(Ljava/lang/String;)V

    const-string v4, "xrPath: %s"

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    aput-object v8, v9, v5

    invoke-static {v1, v4, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7c
    .catchall {:try_start_32 .. :try_end_7c} :catchall_7d

    goto :goto_82

    :catchall_7d
    const-string v4, "get xf file path error"

    invoke-static {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_82
    :goto_82
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v4

    if-eqz v4, :cond_bb

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, p0, v7}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v4, v7, v5

    const-string v4, "bgPath: %s"

    invoke-static {v1, v4, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_bb
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v3

    if-eqz v3, :cond_19

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v3, v4, v5

    const-string v3, "prvPath: %s"

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_19

    :cond_df
    :goto_df
    return-void
.end method

.method public static b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x()I

    move-result p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->d(I)Z

    move-result p0

    return p0
.end method

.method public static c()Ljava/lang/String;
    .registers 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->g(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->b()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f()Ljava/lang/String;

    move-result-object p0

    :cond_15
    const-string v0, "NOT_FOUND"

    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 p0, 0x0

    :cond_1e
    return-object p0
.end method

.method public static synthetic c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->k(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1b

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_1b

    :cond_a
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    if-eqz p0, :cond_1b

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_16
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_a .. :try_end_16} :catch_1b
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_16} :catch_1b

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-lez p0, :cond_1b

    return p1

    :catch_1b
    :cond_1b
    :goto_1b
    return v0
.end method

.method public static c(Landroid/content/Context;Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ac;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ki;

    move-result-object v2

    invoke-interface {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ki;->a(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_26

    const/4 v2, 0x3

    if-ne v0, v2, :cond_c

    :cond_26
    const/4 p0, 0x1

    return p0

    :cond_28
    return v1
.end method

.method public static c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bl()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bk()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v0
.end method

.method public static d(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->h(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getHsfVersionCode"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/f$4;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$4;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static synthetic d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->j(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d()Z
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v2, "HONOR"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_1b

    sget v1, Lcom/hihonor/android/os/Build$VERSION;->MAGIC_SDK_INT:I
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_19

    const/16 v2, 0x21

    if-lt v1, v2, :cond_1b

    const/4 v0, 0x1

    return v0

    :catchall_19
    move-exception v1

    goto :goto_1c

    :cond_1b
    return v0

    :goto_1c
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "isHonor6UpPhone Error:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "AdInfoUtil"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static d(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ac;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ki;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ki;->a(Ljava/lang/String;)I

    move-result p0

    const/4 p1, 0x1

    if-eq p1, p0, :cond_10

    if-nez p0, :cond_e

    goto :goto_10

    :cond_e
    const/4 p0, 0x0

    return p0

    :cond_10
    :goto_10
    return p1
.end method

.method public static e(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->i(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getHmsVersionCode"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/f$5;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$5;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static synthetic e(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->l(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e()Z
    .registers 2

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v1, "HONOR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static f()Ljava/lang/String;
    .registers 2

    const-string v0, "AdInfoUtil"

    :try_start_2
    const-string v1, "http.agent"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_8} :catch_f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_8} :catch_9

    return-object v0

    :catch_9
    const-string v1, "getSystemUserAgent Exception"

    :goto_b
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_12

    :catch_f
    const-string v1, "getSystemUserAgent fail"

    goto :goto_b

    :goto_12
    const/4 v0, 0x0

    return-object v0
.end method

.method public static f(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->g()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->k(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getAgVersionCode"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/f$6;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$6;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method public static synthetic f(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->m(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1e

    const-string v3, "getAgCountryCode"

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_26

    :cond_1e
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/utils/f$7;

    invoke-direct {v3, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$7;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_26
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2f

    goto :goto_30

    :cond_2f
    move-object v1, v2

    :goto_30
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object v1, p0, v0

    const-string v0, "AdInfoUtil"

    const-string v2, "ag country code = %s"

    invoke-static {v0, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method private static g(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 10

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/al;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/al;

    move-result-object v3

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/kp;->a()J

    move-result-wide v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v4

    sub-long v0, v4, v0

    const-wide/32 v6, 0x48190800

    cmp-long v2, v0, v6

    if-ltz v2, :cond_20

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Lcom/huawei/openalliance/ad/ppskit/kp;J)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void

    :cond_20
    const-string p0, "AdInfoUtil"

    const-string p1, "query ua once 2 week"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static h(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->H()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->l(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getArEngineVersionCode"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/f$9;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$9;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method private static h(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    const-string v0, "com.huawei.android.hsf"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    const-string v0, "com.huawei.hsf"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_e
    if-nez v0, :cond_12

    const-string v0, "NOT_FOUND"

    :cond_12
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->b(Ljava/lang/String;)V

    return-object v0
.end method

.method public static i(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->I()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->m(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_13
    const-string v2, "getXrKitAppVersionCode"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/f$10;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$10;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_23
    :goto_23
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    return-object v1
.end method

.method private static i(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_c

    const-string p0, "NOT_FOUND"

    :cond_c
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->c(Ljava/lang/String;)V

    return-object p0
.end method

.method private static j(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->E(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "NOT_FOUND"

    if-nez p0, :cond_9

    move-object p0, v0

    :cond_9
    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->e(Ljava/lang/String;)V

    :cond_12
    return-object p0
.end method

.method public static j(Landroid/content/Context;)Z
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_44

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c()I

    move-result v0

    const/16 v2, 0xa

    if-ge v0, v2, :cond_1a

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_44

    :cond_1a
    const/4 v0, 0x1

    if-nez p0, :cond_1e

    return v0

    :cond_1e
    const-string v2, "com.huawei.parentcontrol"

    :try_start_20
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v3, 0x80

    invoke-virtual {p0, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_2a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_20 .. :try_end_2a} :catch_44
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_2a} :catch_44

    :try_start_2a
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v2, "parentcontrol_issupport_contentswitch"

    invoke-virtual {p0, v2}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_35

    return v1

    :cond_35
    const-string v2, "1"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_3f
    .catchall {:try_start_2a .. :try_end_3f} :catchall_43

    if-eqz p0, :cond_42

    return v0

    :cond_42
    return v1

    :catchall_43
    return v0

    :catch_44
    :cond_44
    :goto_44
    return v1
.end method

.method public static k(Landroid/content/Context;)I
    .registers 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->F(Landroid/content/Context;)I

    move-result p0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "AdInfoUtil"

    const-string v2, "getScreenReaderStatus end duration: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_24
    return p0
.end method

.method private static k(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    const-string v0, "com.huawei.appmarket"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_a

    const-string p0, "NOT_FOUND"

    :cond_a
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->d(Ljava/lang/String;)V

    return-object p0
.end method

.method public static l(Landroid/content/Context;)I
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->m(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private static l(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    const-string v0, "com.huawei.arengine.service"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_a

    const-string p0, "NOT_FOUND"

    :cond_a
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->C(Ljava/lang/String;)V

    return-object p0
.end method

.method public static m(Landroid/content/Context;)I
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->o(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->p(Landroid/content/Context;)I

    move-result p0

    if-le v0, p0, :cond_f

    return p0

    :cond_f
    return v0
.end method

.method private static m(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;
    .registers 3

    const-string v0, "com.huawei.featurelayer.sharedfeature.xrkit"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_a

    const-string p0, "NOT_FOUND"

    :cond_a
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->D(Ljava/lang/String;)V

    return-object p0
.end method

.method public static n(Landroid/content/Context;)I
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->o(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->p(Landroid/content/Context;)I

    move-result p0

    if-le v0, p0, :cond_f

    return v0

    :cond_f
    return p0
.end method

.method public static o(Landroid/content/Context;)I
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->G(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    return p0
.end method

.method public static p(Landroid/content/Context;)I
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->G(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    return p0
.end method

.method public static q(Landroid/content/Context;)I
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "secure_gesture_navigation"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    return p0

    :catchall_c
    move-exception p0

    const-string v1, "AdInfoUtil"

    const-string v2, "exception happen: "

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method public static r(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->K()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    :cond_12
    const-string p0, "NOT_FOUND"

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x0

    return-object p0

    :cond_1c
    return-object v1
.end method

.method public static s(Landroid/content/Context;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "AdInfoUtil"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/v;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kc;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/kc;->c()Ljava/lang/String;

    move-result-object p0

    const-string v2, ""

    invoke-static {p0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_31

    :cond_18
    :try_start_18
    new-instance v2, Ljava/util/ArrayList;

    const-string v3, ","

    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_27
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_27} :catch_2e
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_27} :catch_28

    return-object v2

    :catch_28
    const-string p0, "fromString Exception"

    :goto_2a
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_31

    :catch_2e
    const-string p0, "fromString RuntimeException"

    goto :goto_2a

    :goto_31
    return-object v1
.end method

.method public static t(Landroid/content/Context;)I
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/v;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kc;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/kc;->d()Ljava/lang/String;

    move-result-object p0

    :try_start_8
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_c} :catch_d

    return p0

    :catch_d
    const-string p0, "AdInfoUtil"

    const-string v0, "EncodingMode fromString Exception"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static u(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "hiad_brain_config"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "msg_labels"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "inject msg labels:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdInfoUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public static v(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bh;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static w(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ae()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/f$11;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$11;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_16
    return-object v0
.end method

.method public static x(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->af()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/f$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$2;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_16
    return-object v0
.end method

.method public static y(Landroid/content/Context;)Ljava/lang/Integer;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ag()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_16

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->k(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/f$3;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$3;-><init>(Landroid/content/Context;Ljava/lang/Integer;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->h(Ljava/lang/Runnable;)V

    :cond_16
    return-object v0
.end method

.method public static z(Landroid/content/Context;)Z
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "AdInfoUtil"

    if-nez v0, :cond_15

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string p0, "kit preload only support phone or pad"

    :goto_11
    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_15
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string p0, "kit preload only support inner device"

    goto :goto_11

    :cond_1e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string p0, "kit preload not support eink"

    goto :goto_11

    :cond_27
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_30

    const-string p0, "hms not installed"

    goto :goto_11

    :cond_30
    const/4 p0, 0x1

    return p0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.f$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/kp;

.field final synthetic d:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Lcom/huawei/openalliance/ad/ppskit/kp;J)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;->c:Lcom/huawei/openalliance/ad/ppskit/kp;

    iput-wide p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;->d:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->A(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;->c:Lcom/huawei/openalliance/ad/ppskit/kp;

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$1;->d:J

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kp;->a(J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.utils.f$10)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$10;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$10;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$10;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$10;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$10;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass11 (com.huawei.openalliance.ad.ppskit.utils.f$11)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$11;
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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$11;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$11;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$11;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->s(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->J(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.f$2)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$2;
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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$2;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$2;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->u(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->K(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.utils.f$3)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$3;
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

.field final synthetic b:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Integer;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$3;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$3;->b:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$3;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$3;->b:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->b(Ljava/lang/Integer;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.utils.f$4)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$4;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$4;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$4;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$4;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$4;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.utils.f$5)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$5;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$5;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$5;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$5;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$5;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.utils.f$6)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$6;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$6;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$6;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$6;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$6;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.utils.f$7)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$7;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$7;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$7;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$7;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$7;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.utils.f$8)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$8;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$8;->a:Landroid/content/Context;

    const-string v2, "PPSSDK"

    invoke-static {v1, v2, v0}, Lcom/huawei/appgallery/markethomecountrysdk/api/HomeCountryApi;->getHomeCountry(Landroid/content/Context;Ljava/lang/String;Z)Lcom/huawei/hmf/tasks/Task;

    move-result-object v1

    invoke-static {v1}, Lea/f;->a(Lcom/huawei/hmf/tasks/Task;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    return-object v1

    :catchall_10
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v0, "AdInfoUtil"

    const-string v1, "getAgCountryCodeFromAg Throwable is %s "

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "NOT_FOUND"

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f$8;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.f.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.utils.f$9)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/f$9;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$9;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$9;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$9;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/f$9;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->e(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Ljava/lang/String;

    return-void
.end method
