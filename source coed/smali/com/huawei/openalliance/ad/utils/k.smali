###### Class com.huawei.openalliance.ad.utils.k (com.huawei.openalliance.ad.utils.k)
.class public Lcom/huawei/openalliance/ad/utils/k;
.super Ljava/lang/Object;


# static fields
.field private static final B:Ljava/lang/String; = "ro.product.locale.region"

.field private static final C:Ljava/lang/String; = "ro.product.locale"

.field public static final Code:Ljava/lang/String; = "ro.hw.country"

.field private static final D:Ljava/lang/String; = "la"

.field private static final F:Ljava/lang/String; = "eu"

.field public static final I:Ljava/lang/String; = "CN"

.field private static final L:Ljava/lang/String; = "uk"

.field private static final S:Ljava/lang/String; = "UNKNOWN"

.field public static final V:Ljava/lang/String; = "msc.sys.country"

.field private static final Z:Ljava/lang/String; = "CountryCodeBean"

.field private static final a:Ljava/lang/String; = "gb"

.field private static final b:Ljava/lang/String; = "cn"

.field private static final c:I = 0x2


# instance fields
.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "UNKNOWN"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/k;->Code(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    return-void
.end method

.method private B(Landroid/content/Context;)V
    .registers 4

    const-string p1, "ro.product.locale.region"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2b

    const-string p1, "ro.product.locale"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2b

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    :cond_2b
    const-string p1, "cn"

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_39

    const-string p1, "UNKNOWN"

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    :cond_39
    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    const-string v0, "CountryCodeBean"

    if-nez p1, :cond_5

    goto :goto_35

    :cond_5
    :try_start_5
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/k;->V(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/k;->V()Z

    move-result v1

    if-eqz v1, :cond_14

    const-string p1, "get issue_country code from VENDOR_COUNTRY"

    :goto_10
    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/k;->I(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/k;->V()Z

    move-result v1

    if-eqz v1, :cond_20

    const-string p1, "get issue_country code from SIM_COUNTRY"

    goto :goto_10

    :cond_20
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->B(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_29

    const-string p1, "pad skip locale get issue_country code from grs ip"

    goto :goto_10

    :cond_29
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/k;->Z(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/k;->V()Z

    move-result p1

    if-eqz p1, :cond_35

    const-string p1, "get issue_country code from LOCALE_INFO"
    :try_end_34
    .catchall {:try_start_5 .. :try_end_34} :catchall_36

    goto :goto_10

    :cond_35
    :goto_35
    return-void

    :catchall_36
    const-string p1, "get CountryCode error"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private Code(Landroid/content/Context;Z)V
    .registers 4

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    if-eqz p1, :cond_23

    if-eqz p2, :cond_1e

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getPhoneType()I

    move-result p2

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1e

    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object p1

    :goto_1b
    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    goto :goto_23

    :cond_1e
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object p1

    goto :goto_1b

    :cond_23
    :goto_23
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/k;->I()V

    return-void
.end method

.method private I()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_c

    goto :goto_d

    :cond_c
    return-void

    :cond_d
    :goto_d
    const-string v0, "UNKNOWN"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    return-void
.end method

.method private I(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/utils/k;->Code(Landroid/content/Context;Z)V

    return-void
.end method

.method private V(Landroid/content/Context;)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->Z(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_f

    const-string p1, "msc.sys.country"

    :goto_8
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    goto :goto_12

    :cond_f
    const-string p1, "ro.hw.country"

    goto :goto_8

    :goto_12
    const-string p1, "eu"

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3a

    const-string p1, "la"

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_27

    goto :goto_3a

    :cond_27
    const-string p1, "uk"

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_36

    const-string p1, "gb"

    :goto_33
    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    return-void

    :cond_36
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/k;->I()V

    return-void

    :cond_3a
    :goto_3a
    const-string p1, "UNKNOWN"

    goto :goto_33
.end method

.method private V()Z
    .registers 3

    const-string v0, "UNKNOWN"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private Z()V
    .registers 2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "UNKNOWN"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    :cond_14
    return-void
.end method

.method private Z(Landroid/content/Context;)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/k;->Z()V

    return-void

    :cond_a
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/k;->B(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "CountryCodeBean"

    const-string v2, "countryCode: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/k;->d:Ljava/lang/String;

    return-object v0
.end method
