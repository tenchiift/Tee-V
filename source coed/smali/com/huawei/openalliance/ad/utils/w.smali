###### Class com.huawei.openalliance.ad.utils.w (com.huawei.openalliance.ad.utils.w)
.class public abstract Lcom/huawei/openalliance/ad/utils/w;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "HiAdTools"

.field private static final I:[B

.field private static V:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/utils/w;->I:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B()Ljava/lang/String;
    .registers 1

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static B(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->Z(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static C()Z
    .registers 4

    const-string v0, "com.huawei.hms.ads.consent.inter.Consent"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aq;->I(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "getNpaAccordingToServerConsent"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Z

    move-result v0

    if-eqz v1, :cond_13

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    return v0

    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method public static C(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_20

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-ge v1, v2, :cond_a

    goto :goto_20

    :cond_a
    const-string v1, "uimode"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Landroid/app/UiModeManager;

    if-nez v1, :cond_15

    return v0

    :cond_15
    check-cast p0, Landroid/app/UiModeManager;

    invoke-virtual {p0}, Landroid/app/UiModeManager;->getNightMode()I

    move-result p0

    const/4 v1, 0x2

    if-ne p0, v1, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    :goto_20
    return v0
.end method

.method public static Code(Landroid/content/Context;F)I
    .registers 3

    if-eqz p0, :cond_18

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_8

    goto :goto_18

    :cond_8
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    div-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x0

    return p0
.end method

.method public static Code()J
    .registers 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public static Code(Ljava/lang/String;)Ljava/text/SimpleDateFormat;
    .registers 3

    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v0, p0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    return-object v0

    :catchall_8
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static Code(Landroid/content/Context;)Z
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->S()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->h(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static Code(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 9

    const/4 v0, 0x0

    if-eqz p0, :cond_75

    if-nez p1, :cond_6

    goto :goto_75

    :cond_6
    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->B(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_e

    return v2

    :cond_e
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object p1

    const-string v3, "HiAdTools"

    if-eqz p1, :cond_70

    iget-object p1, p1, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz p1, :cond_6f

    iget-object v4, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Target provider service\'s package name is : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v4, :cond_6f

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v4}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_49

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr p1, v2

    if-ne p1, v2, :cond_47

    goto :goto_49

    :cond_47
    const/4 p1, 0x0

    goto :goto_4a

    :cond_49
    :goto_49
    const/4 p1, 0x1

    :goto_4a
    if-nez p1, :cond_6e

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->B(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_6e

    invoke-static {p0, v4}, Lcom/huawei/openalliance/ad/utils/f;->B(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v6, v2, v0

    const-string v0, "is sign empty: %s"

    invoke-static {v3, v0, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v5, :cond_6e

    invoke-static {p0, v4, v1}, Lcom/huawei/openalliance/ad/constant/cu;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_6e
    return p1

    :cond_6f
    return v0

    :cond_70
    const-string p0, "Invalid param"

    invoke-static {v3, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_75
    :goto_75
    return v0
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 3

    if-eqz p0, :cond_15

    if-nez p1, :cond_5

    goto :goto_15

    :cond_5
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p0

    return p0

    :cond_10
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p0

    return p0

    :cond_15
    :goto_15
    const/4 p0, 0x0

    return p0
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "HiAdTools"

    if-eqz v0, :cond_f

    const-string p0, "openLinkInBrowser url is null, return"

    invoke-static {v2, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_f
    :try_start_f
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v3, "android.intent.action.VIEW"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const p1, 0x10008000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    sget-object p1, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_2e
    .catchall {:try_start_f .. :try_end_2e} :catchall_30

    const/4 p0, 0x1

    return p0

    :catchall_30
    move-exception p0

    const-string p1, "openLinkInBrowser "

    invoke-static {p1, v2, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method

.method public static Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aP()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aO()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v0
.end method

.method public static Code(ZLjava/lang/String;)Z
    .registers 7

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v1, "HiAdTools"

    const-string v4, "dsa switch on:%s, url:%s"

    invoke-static {v1, v4, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p0, :cond_21

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_21

    return v0

    :cond_21
    return v3
.end method

.method public static Code(ZZLjava/lang/String;)Z
    .registers 3

    if-eqz p0, :cond_c

    if-eqz p1, :cond_c

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static Code([II)Z
    .registers 2

    if-eqz p0, :cond_7

    array-length p0, p0

    if-ne p0, p1, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public static D(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->a(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const v1, 0x1d0d15c

    if-ge p0, v1, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x1

    return p0

    :cond_16
    :goto_16
    const-string p0, "HiAdTools"

    const-string v1, "hms version is too low to support query by type."

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static F(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->a(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const v1, 0x1d0b924

    if-ge p0, v1, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x1

    return p0

    :cond_16
    :goto_16
    const-string p0, "HiAdTools"

    const-string v1, "hms version is too low to support sdkType."

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static I(Landroid/content/Context;F)I
    .registers 3

    if-eqz p0, :cond_18

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_8

    goto :goto_18

    :cond_8
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x0

    return p0
.end method

.method private static I(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object p0

    :catchall_7
    const-string p0, "HiAdTools"

    const-string v0, "decode failed"

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0
.end method

.method public static I()Z
    .registers 2

    const/4 v0, 0x1

    :try_start_1
    sget v1, Lcom/huawei/android/hms/ppskit/PpsCoreService;->b:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_4

    return v0

    :catchall_4
    const-string v0, "HiAdTools"

    const-string v1, "inner pps core service not available"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public static I(Landroid/content/Context;)Z
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->I()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/f;->Z(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "isSupportSetAppInfo hms ver: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "HiAdTools"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x2626acc

    if-ge p0, v0, :cond_3b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hms is not installed or hms version is too low, version is: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_3b
    return v1
.end method

.method private static I(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 4

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result v0

    if-eqz v0, :cond_13

    const-string p0, "HiAdTools"

    const-string p1, "china rom should not call gotoWhyThisAdPage method"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_13
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ac()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ab()Ljava/lang/String;

    move-result-object v0

    :cond_21
    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->I(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->Z(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static I(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "HiAdTools"

    if-eqz v0, :cond_f

    const-string p0, "openLinkByDeepLink deepLinkUrl is null, return"

    invoke-static {v2, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_f
    :try_start_f
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v3, 0x10000000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_29

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    :goto_23
    invoke-virtual {v0, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_2e

    :catchall_27
    move-exception p0

    goto :goto_3f

    :cond_29
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_23

    :goto_2e
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    sget-object p1, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_3d
    .catchall {:try_start_f .. :try_end_3d} :catchall_27

    const/4 p0, 0x1

    return p0

    :goto_3f
    const-string p1, "openLinkByDeepLink "

    invoke-static {p1, v2, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method

.method public static L(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->a(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const v1, 0x1d0bd0c

    if-ge p0, v1, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x1

    return p0

    :cond_16
    :goto_16
    const-string p0, "HiAdTools"

    const-string v1, "hms version is too low to support v3."

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method private static S()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method

.method public static S(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->a(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const v1, 0x1d08e2c

    if-ge p0, v1, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x1

    return p0

    :cond_16
    :goto_16
    const-string p0, "HiAdTools"

    const-string v1, "hms version is too low to support switch next install way."

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static V(Landroid/content/Context;F)I
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_a

    return v0

    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static V()J
    .registers 6

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v4

    sub-long/2addr v2, v4

    sub-long/2addr v0, v2

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "HiAdTools"

    const-string v4, "unUsedMemory is: %s"

    invoke-static {v2, v4, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_31
    return-wide v0
.end method

.method public static V(Ljava/lang/String;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/utils/w;->I:[B

    monitor-enter v0

    :try_start_3
    sput-object p0, Lcom/huawei/openalliance/ad/utils/w;->V:Ljava/lang/String;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public static V(Landroid/content/Context;)Z
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/f;->Z(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isSupportHmsAdsService hms ver: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HiAdTools"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x2625b2c

    if-ge p0, v0, :cond_33

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hms is not installed or hms version is too low, version is: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_33
    const/4 p0, 0x1

    return p0
.end method

.method private static V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aO()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->B(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "HiAdTools"

    if-nez v0, :cond_13

    const-string p0, "url is invalid"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_13
    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->isOpenWebPageByBrowser()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_35

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_35

    const-string v0, "try open in browser"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    const-string p0, "open in browser success"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_35
    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ck;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static V(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    const-string v0, "HiAdTools"

    const/4 v1, 0x0

    if-eqz p0, :cond_43

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->B(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c

    goto :goto_43

    :cond_c
    :try_start_c
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v2, v3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    if-nez p1, :cond_1e

    return v1

    :cond_1e
    const/high16 v3, 0x10000

    invoke-virtual {p1, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_32

    const-string p0, "No any browser installed"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :catchall_30
    move-exception p0

    goto :goto_3d

    :cond_32
    const p1, 0x10008000

    invoke-virtual {v2, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_3b
    .catchall {:try_start_c .. :try_end_3b} :catchall_30

    const/4 p0, 0x1

    return p0

    :goto_3d
    const-string p1, "openLinkInBrowser "

    invoke-static {p1, v0, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1

    :cond_43
    :goto_43
    const-string p0, "param is error, return"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public static Z(Landroid/content/Context;F)I
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_a

    return v0

    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static Z()Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/utils/w;->I:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/utils/w;->V:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static Z(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Z()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "current connected service pkg: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HiAdTools"

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1e

    return-object v0

    :cond_1e
    invoke-static {p0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->t()I

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v1, 0x2

    if-ne v0, v1, :cond_36

    :cond_2b
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_36
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->I()Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_41
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static Z(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 7

    const/4 v0, 0x0

    const-string v1, "HiAdTools"

    if-nez p0, :cond_b

    const-string p0, "processWhyEvent context is null, return"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_b
    const-string v2, "hwpps://ad"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "hwppsprivacyadinfo://"

    if-eqz v3, :cond_2b

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_2b

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2b
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_51

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_47

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_47
    const-string p1, "processWhyEvent cloud download url is empty, use default!"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v2}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_51
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const-string v0, "processWhyEvent url = %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->B(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_6a
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/Integer;
    .registers 4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ppskit_ver_code"

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/ak;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string v1, "HiAdTools"

    const-string v2, "ppsKitVerCode:%s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    return-object p0
.end method

.method public static b(Landroid/content/Context;)Ljava/lang/Integer;
    .registers 4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hw_ads_sdk_type"

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/ak;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string v1, "HiAdTools"

    const-string v2, "sdkType:%s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    return-object p0
.end method

.method public static c(Landroid/content/Context;)F
    .registers 4

    const/high16 v0, -0x40800000    # -1.0f

    if-nez p0, :cond_5

    return v0

    :cond_5
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->i(Landroid/content/Context;)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_f

    return v1

    :cond_f
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_16

    return v0

    :cond_16
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    if-nez p0, :cond_1d

    return v0

    :cond_1d
    iget p0, p0, Landroid/content/res/Configuration;->fontScale:F

    return p0
.end method

.method public static d(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->c(Landroid/content/Context;)F

    move-result p0

    const/high16 v0, 0x3fe00000    # 1.75f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static e(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->c(Landroid/content/Context;)F

    move-result p0

    const v0, 0x3fa66666    # 1.3f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method public static f(Landroid/content/Context;)I
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "status_bar_height"

    const-string v3, "dimen"

    const-string v4, "android"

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
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v0

    const-string p0, "HiAdTools"

    const-string v2, "getStatusBarHeight err: %s"

    invoke-static {p0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method public static g(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->I(Landroid/content/Context;)I

    move-result p0

    const/16 v0, 0x258

    if-lt p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private static h(Landroid/content/Context;)Z
    .registers 4

    const-string v0, "com.huawei.hms.client.service.name:ads-base"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "com.huawei.hms.client.service.name:ads-base-inner"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string p0, "ads-base-inner"

    goto :goto_17

    :cond_15
    const-string p0, "ads-base"

    :goto_17
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_34

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_34
    const-string p0, "13.4.66.300"

    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_3e

    return v1

    :cond_3e
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const-string v2, "HiAdTools"

    if-nez p0, :cond_61

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "current sdk module version 13.4.66.300 is not compatible with base sdk version("

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "), please update to base version "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_61
    const-string p0, "unknown base sdk version"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private static i(Landroid/content/Context;)F
    .registers 4

    const/high16 v0, -0x40800000    # -1.0f

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "font_scale"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p0
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_d

    return p0

    :catchall_d
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "HiAdTools"

    const-string v2, "get font err: %s"

    invoke-static {p0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method
