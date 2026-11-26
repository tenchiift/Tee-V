###### Class com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean (com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;
.super Ljava/lang/Object;


# static fields
.field public static final COUNTRYCODE_CN:Ljava/lang/String; = "CN"

.field public static final COUNTRYCODE_OVERSEAS:Ljava/lang/String; = "OVERSEAS"

.field private static final COUNTRYCODE_SIZE:I = 0x2

.field public static final LOCALE_COUNTRYSYSTEMPROP:Ljava/lang/String; = "ro.product.locale"

.field private static final LOCALE_INFO:Ljava/lang/String; = "LOCALE_INFO"

.field public static final LOCALE_REGION_COUNTRYSYSTEMPROP:Ljava/lang/String; = "ro.product.locale.region"

.field public static final OVERSEA:Ljava/lang/String; = "OVERSEA"

.field private static final SIM_COUNTRY:Ljava/lang/String; = "SIM_COUNTRY"

.field private static final SPECIAL_COUNTRYCODE_CN:Ljava/lang/String; = "cn"

.field private static final SPECIAL_COUNTRYCODE_EU:Ljava/lang/String; = "eu"

.field private static final SPECIAL_COUNTRYCODE_LA:Ljava/lang/String; = "la"

.field private static final TAG:Ljava/lang/String; = "CountryCodeBean"

.field public static final UNKNOWN:Ljava/lang/String; = "UNKNOWN"

.field public static final VENDORCOUNTRY_SYSTEMPROP:Ljava/lang/String; = "ro.hw.country"

.field public static final VENDORCOUNTRY_SYSTEMPROP_HN:Ljava/lang/String; = "msc.sys.country"

.field private static final VENDOR_COUNTRY:Ljava/lang/String; = "VENDOR_COUNTRY"

.field public static final VENDOR_SYSTEMPROP:Ljava/lang/String; = "ro.hw.vendor"

.field public static final VENDOR_SYSTEMPROP_HN:Ljava/lang/String; = "msc.sys.vendor"

.field private static isGrsAvailable:Z


# instance fields
.field protected volatile countryCode:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ar;->b()Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->isGrsAvailable:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;-><init>(Landroid/content/Context;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "UNKNOWN"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    if-nez p1, :cond_a

    return-void

    :cond_a
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->a(Landroid/content/Context;Z)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 4

    :try_start_0
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_f

    const-string p1, "msc.sys.country"

    :goto_8
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    goto :goto_12

    :cond_f
    const-string p1, "ro.hw.country"

    goto :goto_8

    :goto_12
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_3e

    const-string v0, "UNKNOWN"

    if-nez p1, :cond_1a

    :try_start_18
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    :cond_1a
    const-string p1, "eu"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3b

    const-string p1, "la"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_37

    goto :goto_3b

    :cond_37
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->c()V

    return-void

    :cond_3b
    :goto_3b
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;
    :try_end_3d
    .catchall {:try_start_18 .. :try_end_3d} :catchall_3e

    return-void

    :catchall_3e
    const-string p1, "CountryCodeBean"

    const-string v0, "get getVendorCountryCode error"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->c(Landroid/content/Context;Z)V

    return-void
.end method

.method private b()Z
    .registers 3

    const-string v0, "UNKNOWN"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_e

    goto :goto_f

    :cond_e
    return-void

    :cond_f
    :goto_f
    const-string v0, "UNKNOWN"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    return-void
.end method

.method private c(Landroid/content/Context;)V
    .registers 4

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->d()V

    return-void

    :cond_a
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->d(Landroid/content/Context;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    return-void

    :catchall_e
    const-string p1, "CountryCodeBean"

    const-string v0, "get getLocaleCountryCode error"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private c(Landroid/content/Context;Z)V
    .registers 7

    const-string v0, "CountryCodeBean"

    const-string v1, "countryCode by SimCountryIso is: "

    const-string v2, "countryCode by NetworkCountryIso is: "

    :try_start_6
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v3, "phone"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    if-eqz p1, :cond_46

    if-eqz p2, :cond_35

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result p2

    const/4 v3, 0x2

    if-eq p2, v3, :cond_35

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2d
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_46

    :cond_35
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2d

    :cond_46
    :goto_46
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->c()V
    :try_end_49
    .catchall {:try_start_6 .. :try_end_49} :catchall_4a

    return-void

    :catchall_4a
    const-string p1, "get getSimCountryCode error"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private d()V
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "UNKNOWN"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    :cond_12
    return-void
.end method

.method private d(Landroid/content/Context;)V
    .registers 7

    const-string p1, "CountryCodeBean"

    const-string v0, "countryCode by ro.product.locale is:"

    const-string v1, "countryCode by ro.product.locale.region is:"

    :try_start_6
    const-string v2, "ro.product.locale.region"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_25
    .catchall {:try_start_6 .. :try_end_25} :catchall_6c

    const-string v2, "UNKNOWN"

    if-nez v1, :cond_31

    :try_start_29
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5f

    :cond_31
    const-string v1, "ro.product.locale"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5f

    const-string v3, "-"

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_5f

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5f
    const-string v0, "cn"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6b

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;
    :try_end_6b
    .catchall {:try_start_29 .. :try_end_6b} :catchall_6c

    :cond_6b
    return-void

    :catchall_6c
    const-string v0, "get getProductCountryCode error"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    return-object v0
.end method

.method public a(Landroid/content/Context;Z)V
    .registers 8

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->isGrsAvailable:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "CountryCodeBean"

    if-eqz v0, :cond_32

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_32

    :try_start_14
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/GrsCountryCodeBean;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/GrsCountryCodeBean;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/GrsCountryCodeBean;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;
    :try_end_1f
    .catchall {:try_start_14 .. :try_end_1f} :catchall_20

    goto :goto_35

    :catchall_20
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v0, "getIssueCountryCode via grs sdk: %s"

    invoke-static {v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_32
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->b(Landroid/content/Context;Z)V

    :goto_35
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/jo;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/jo;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/jo;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_59

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string v0, "use pile countryCode: %s"

    invoke-static {v3, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    :cond_59
    return-void
.end method

.method public b(Landroid/content/Context;Z)V
    .registers 4

    const-string p2, "CountryCodeBean"

    if-eqz p1, :cond_5d

    :try_start_4
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string p1, "CN"

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->countryCode:Ljava/lang/String;

    const-string p1, "getCountryCode get country code from chinaROM"

    :goto_1a
    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1e
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->a(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->b()Z

    move-result v0

    if-eqz v0, :cond_30

    const-string p1, "get issue_country code from VENDOR_COUNTRY"

    goto :goto_1a

    :cond_30
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->b(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->b()Z

    move-result v0

    if-eqz v0, :cond_3c

    const-string p1, "get issue_country code from SIM_COUNTRY"

    goto :goto_1a

    :cond_3c
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_45

    const-string p1, "pad skip locale get issue_country code from grs ip"

    goto :goto_1a

    :cond_45
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->c(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->b()Z

    move-result p1

    if-eqz p1, :cond_51

    const-string p1, "get issue_country code from LOCALE_INFO"

    goto :goto_1a

    :cond_51
    const-string p1, "fail to get grs countryCode"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_56
    .catchall {:try_start_4 .. :try_end_56} :catchall_57

    return-void

    :catchall_57
    const-string p1, "get CountryCode error"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5d
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "context must be not null.Please provide app\'s Context"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
