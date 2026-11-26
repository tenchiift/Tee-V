###### Class ag.h0 (ag.h0)
.class public Lag/h0;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/lang/String; = ""

.field public static b:Ljava/lang/String; = ""

.field public static c:Ljava/lang/String; = ""

.field public static d:Lcom/huawei/opendevice/open/BaseWebActivity$d;


# direct methods
.method public static final A(ILjava/lang/String;)I
    .registers 2

    if-nez p1, :cond_3

    return p0

    :cond_3
    :try_start_3
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_7} :catch_7

    :catch_7
    return p0
.end method

.method public static synthetic B(ILjava/lang/String;)I
    .registers 2

    invoke-static {p0, p1}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static final C(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 2

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    :catch_6
    sget-object p0, Lag/g0;->c:Lcc/n;

    const/4 p0, 0x0

    return-object p0
.end method

.method public static D(Ljava/lang/Iterable;)Lorg/json/JSONArray;
    .registers 7

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lqf/a;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "versionName"

    iget-object v4, v1, Lqf/a;->b:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "versionCode"

    iget-wide v4, v1, Lqf/a;->a:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "environment"

    iget-object v4, v1, Lqf/a;->c:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sessionUuid"

    iget-object v4, v1, Lqf/a;->d:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "processName"

    iget-object v4, v1, Lqf/a;->e:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v3, v1, Lqf/a;->f:Lqf/a$a;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "status"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v3, v1, Lqf/a;->g:Lze/g;

    if-eqz v3, :cond_86

    sget-object v4, Lze/g;->c:Lze/g;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_57

    const-string v3, "FATAL"

    goto :goto_87

    :cond_57
    sget-object v4, Lze/g;->d:Lze/g;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_62

    const-string v3, "ERROR"

    goto :goto_87

    :cond_62
    sget-object v4, Lze/g;->e:Lze/g;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6d

    const-string v3, "WARNING"

    goto :goto_87

    :cond_6d
    sget-object v4, Lze/g;->f:Lze/g;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_78

    const-string v3, "NOTICE"

    goto :goto_87

    :cond_78
    sget-object v4, Lze/g;->g:Lze/g;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_83

    const-string v3, "INFO"

    goto :goto_87

    :cond_83
    const-string v3, "DEBUG"

    goto :goto_87

    :cond_86
    const/4 v3, 0x0

    :goto_87
    const-string v4, "maxSeverity"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "isInBackground"

    iget-boolean v1, v1, Lqf/a;->h:Z

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_9

    :cond_98
    return-object v0
.end method

.method public static final E(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_25

    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_25

    :cond_a
    invoke-static {p0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_19

    return-object v0

    :cond_19
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v0, v2, :cond_24

    return-object p0

    :cond_24
    return-object v1

    :cond_25
    :goto_25
    return-object v0
.end method

.method public static a(Ljava/lang/String;)Lha/z;
    .registers 3

    new-instance v0, Lha/z;

    invoke-direct {v0}, Lha/z;-><init>()V

    const-string v1, "privacy"

    invoke-static {v1, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lha/z;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static b(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    sget-object v0, Lag/h0;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object v1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->c()Ljava/lang/String;

    move-result-object v5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "amsServer"

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v2, p0

    move-object v4, p1

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ak;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lag/h0;->a:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lag/h0;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object v7, v0, p0

    const/4 p0, 0x2

    aput-object p1, v0, p0

    const-string p0, "PrivacyUrlUtil"

    const-string p1, "app: %s base url for %s is: %s"

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4b
    sget-object p0, Lag/h0;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static c(Lcom/huawei/opendevice/open/BaseWebActivity;Z)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f

    return-object v0

    :cond_f
    if-eqz p1, :cond_14

    const-string p1, "CN"

    goto :goto_27

    :cond_14
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->a()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UNKNOWN"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string p1, "EU"

    :cond_27
    :goto_27
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k(Ljava/lang/String;)V

    return-object p1
.end method

.method public static d(Ljava/lang/String;Lha/z;)Ljava/lang/String;
    .registers 3

    const-string v0, "&language="

    invoke-static {p0, v0}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v0, p1, Lha/z;->b:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&branchid=0&version="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lha/z;->f:Ljava/lang/String;

    const-string v0, "&contenttag=default"

    invoke-static {p0, p1, v0}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;Ljava/lang/String;)V
    .registers 6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "-"

    invoke-static {v0, v2, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    iput-object p2, p1, Lha/z;->f:Ljava/lang/String;

    iput-object v0, p1, Lha/z;->b:Ljava/lang/String;

    iput-object p0, p1, Lha/z;->e:Ljava/lang/String;

    return-void
.end method

.method public static f(Ljava/lang/String;Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;)V
    .registers 6

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PrivacyUrlUtil"

    const-string v2, "statement url= %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1, p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->a(Ljava/lang/String;)V

    goto :goto_2a

    :cond_1b
    const-string p0, "BaseWebActivity"

    const-string v0, "onGrsFailed"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Lha/c;

    invoke-direct {p0, p1}, Lha/c;-><init>(Lcom/huawei/opendevice/open/BaseWebActivity;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :goto_2a
    sget-object p0, Lag/h0;->d:Lcom/huawei/opendevice/open/BaseWebActivity$d;

    if-eqz p0, :cond_31

    invoke-virtual {p0, p2}, Lcom/huawei/opendevice/open/BaseWebActivity$d;->a(Lha/z;)V

    :cond_31
    return-void
.end method

.method public static final g([Ljava/lang/Object;IILdc/f;)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    mul-int/lit8 v1, p2, 0x3

    add-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    :goto_f
    if-ge v1, p2, :cond_2a

    if-lez v1, :cond_18

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_18
    add-int v2, p1, v1

    aget-object v2, p0, v2

    if-ne v2, p3, :cond_24

    const-string v2, "(this Collection)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_27

    :cond_24
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_2a
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static h(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->a(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string p1, "haid_h5_content_server_CN"

    goto :goto_2e

    :cond_a
    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->b(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    const-string p1, "haid_h5_content_server_HK"

    goto :goto_2e

    :cond_13
    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->c(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const-string p1, "haid_h5_content_server_EU"

    goto :goto_2e

    :cond_1c
    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ad;->d(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_25

    const-string p1, "haid_h5_content_server_RU"

    goto :goto_2e

    :cond_25
    const-string p1, "PrivacyUrlUtil"

    const-string v0, "getLocalH5ServerUrl error, countryCode not belong to any site."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "haid_h5_content_server"

    :goto_2e
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static i(Ljava/lang/String;Lha/z;)Ljava/lang/String;
    .registers 3

    const-string v0, "&language="

    invoke-static {p0, v0}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v0, p1, Lha/z;->b:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&version="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p1, Lha/z;->f:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&script="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lha/z;->e:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static j(Lec/b;)Lec/b;
    .registers 2

    invoke-virtual {p0}, Lec/b;->A()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lec/b;->c:Z

    iget v0, p0, Lec/b;->b:I

    if-lez v0, :cond_b

    return-object p0

    :cond_b
    sget-object p0, Lec/b;->d:Lec/b;

    return-object p0
.end method

.method public static k(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    sget-object v0, Lag/h0;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object v1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->c()Ljava/lang/String;

    move-result-object v5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "h5Server"

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v2, p0

    move-object v4, p1

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ak;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lag/h0;->c:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lag/h0;->c:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object v7, v0, p0

    const/4 p0, 0x2

    aput-object p1, v0, p0

    const-string p0, "PrivacyUrlUtil"

    const-string p1, "app: %s base url for %s is: %s"

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4b
    sget-object p0, Lag/h0;->c:Ljava/lang/String;

    return-object p0
.end method

.method public static l()Lec/b;
    .registers 2

    new-instance v0, Lec/b;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lec/b;-><init>(I)V

    return-object v0
.end method

.method public static final m(JJ)J
    .registers 5

    new-instance v0, Luc/i;

    invoke-direct {v0, p0, p1, p2, p3}, Luc/i;-><init>(JJ)V

    sget-object p0, Lsc/d;->a:Lsc/d$a;

    :try_start_7
    invoke-static {p0, v0}, Lh3/k;->d(Lsc/d;Luc/i;)J

    move-result-wide p0
    :try_end_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_b} :catch_14

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    return-wide p0

    :catch_14
    move-exception p0

    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final n(Lcd/e;Lbd/t;ZLic/c;)Ljava/lang/Object;
    .registers 11

    instance-of v0, p3, Lcd/g;

    if-eqz v0, :cond_13

    move-object v0, p3

    check-cast v0, Lcd/g;

    iget v1, v0, Lcd/g;->f:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/g;->f:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/g;

    invoke-direct {v0, p3}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p3, v0, Lcd/g;->e:Ljava/lang/Object;

    iget v1, v0, Lcd/g;->f:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    sget-object v5, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_4c

    if-eq v1, v4, :cond_40

    if-ne v1, v3, :cond_38

    iget-boolean p2, v0, Lcd/g;->d:Z

    iget-object p0, v0, Lcd/g;->c:Lbd/i;

    iget-object p1, v0, Lcd/g;->b:Lbd/w;

    iget-object v1, v0, Lcd/g;->a:Lcd/e;

    :try_start_2f
    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_36

    :cond_32
    move-object v6, v1

    move-object v1, p0

    move-object p0, v6

    goto :goto_5d

    :catchall_36
    move-exception p0

    goto :goto_96

    :cond_38
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_40
    iget-boolean p2, v0, Lcd/g;->d:Z

    iget-object p0, v0, Lcd/g;->c:Lbd/i;

    iget-object p1, v0, Lcd/g;->b:Lbd/w;

    iget-object v1, v0, Lcd/g;->a:Lcd/e;

    :try_start_48
    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_36

    goto :goto_71

    :cond_4c
    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V

    instance-of p3, p0, Lcd/y0;

    if-nez p3, :cond_b1

    :try_start_53
    iget-object p3, p1, Lbd/h;->d:Lbd/b;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lbd/b$a;

    invoke-direct {v1, p3}, Lbd/b$a;-><init>(Lbd/b;)V

    :goto_5d
    iput-object p0, v0, Lcd/g;->a:Lcd/e;

    iput-object p1, v0, Lcd/g;->b:Lbd/w;

    iput-object v1, v0, Lcd/g;->c:Lbd/i;

    iput-boolean p2, v0, Lcd/g;->d:Z

    iput v4, v0, Lcd/g;->f:I

    invoke-interface {v1, v0}, Lbd/i;->a(Lcd/g;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v5, :cond_6e

    goto :goto_8d

    :cond_6e
    move-object v6, v1

    move-object v1, p0

    move-object p0, v6

    :goto_71
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_8e

    invoke-interface {p0}, Lbd/i;->next()Ljava/lang/Object;

    move-result-object p3

    iput-object v1, v0, Lcd/g;->a:Lcd/e;

    iput-object p1, v0, Lcd/g;->b:Lbd/w;

    iput-object p0, v0, Lcd/g;->c:Lbd/i;

    iput-boolean p2, v0, Lcd/g;->d:Z

    iput v3, v0, Lcd/g;->f:I

    invoke-interface {v1, p3, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p3
    :try_end_8b
    .catchall {:try_start_53 .. :try_end_8b} :catchall_36

    if-ne p3, v5, :cond_32

    :goto_8d
    return-object v5

    :cond_8e
    if-eqz p2, :cond_93

    invoke-interface {p1, v2}, Lbd/w;->a(Ljava/util/concurrent/CancellationException;)V

    :cond_93
    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0

    :goto_96
    :try_start_96
    throw p0
    :try_end_97
    .catchall {:try_start_96 .. :try_end_97} :catchall_97

    :catchall_97
    move-exception p3

    if-eqz p2, :cond_b0

    instance-of p2, p0, Ljava/util/concurrent/CancellationException;

    if-eqz p2, :cond_a1

    move-object v2, p0

    check-cast v2, Ljava/util/concurrent/CancellationException;

    :cond_a1
    if-nez v2, :cond_ad

    new-instance v2, Ljava/util/concurrent/CancellationException;

    const-string p2, "Channel was consumed, consumer had failed"

    invoke-direct {v2, p2}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    :cond_ad
    invoke-interface {p1, v2}, Lbd/w;->a(Ljava/util/concurrent/CancellationException;)V

    :cond_b0
    throw p3

    :cond_b1
    check-cast p0, Lcd/y0;

    iget-object p0, p0, Lcd/y0;->a:Ljava/lang/Throwable;

    throw p0
.end method

.method public static final o(Ljava/util/List;Lng/e;Z)Ljava/util/List;
    .registers 11

    if-eqz p2, :cond_9

    const-string v0, "bl-vt"

    invoke-virtual {p1, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_f

    :cond_9
    const-string v0, "bl-at"

    invoke-virtual {p1, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_f
    if-eqz p1, :cond_c4

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto/16 :goto_c4

    :cond_19
    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p2, :cond_86

    invoke-static {p1}, Lag/h0;->x(Ljava/lang/String;)Lcc/j;

    move-result-object p1

    iget-object p2, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast p2, Ljava/util/Set;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/util/Set;

    move-object v2, p0

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_35
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ba

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v0, 0x1

    if-ltz v0, :cond_82

    move-object v0, v4

    check-cast v0, Lqg/d;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_51

    goto :goto_80

    :cond_51
    iget-object v0, v0, Lqg/d;->e:Lcc/o;

    if-eqz v0, :cond_74

    iget-object v6, v0, Lcc/o;->a:Ljava/lang/Object;

    iget-object v0, v0, Lcc/o;->b:Ljava/lang/Object;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "x"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_75

    :cond_74
    move-object v0, v1

    :goto_75
    if-eqz v0, :cond_7d

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_80

    :cond_7d
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_80
    :goto_80
    move v0, v5

    goto :goto_35

    :cond_82
    invoke-static {}, Ldc/l;->N()V

    throw v1

    :cond_86
    invoke-static {p1}, Lag/h0;->w(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    move-object p2, p0

    check-cast p2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_96
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ba

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v0, 0x1

    if-ltz v0, :cond_b6

    move-object v0, v2

    check-cast v0, Lqg/d;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b4

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b4
    move v0, v4

    goto :goto_96

    :cond_b6
    invoke-static {}, Ldc/l;->N()V

    throw v1

    :cond_ba
    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c1

    goto :goto_c2

    :cond_c1
    move-object p0, v3

    :goto_c2
    check-cast p0, Ljava/util/List;

    :cond_c4
    :goto_c4
    return-object p0
.end method

.method public static p(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 16

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_d6

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "versionName"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v4, "versionCode"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    const-string v4, "environment"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x0

    if-lez v9, :cond_32

    move-object v9, v4

    goto :goto_33

    :cond_32
    move-object v9, v10

    :goto_33
    const-string v4, "sessionUuid"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_40

    goto :goto_41

    :cond_40
    move-object v4, v10

    :goto_41
    if-nez v4, :cond_4b

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_4b
    const-string v11, "processName"

    invoke-virtual {v3, v11, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_58

    goto :goto_59

    :cond_58
    move-object v11, v10

    :goto_59
    const-string v12, "status"

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lqf/a$a;->valueOf(Ljava/lang/String;)Lqf/a$a;

    move-result-object v12

    const-string v13, "maxSeverity"

    invoke-virtual {v3, v13, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_70

    goto :goto_71

    :cond_70
    move-object v5, v10

    :goto_71
    if-eqz v5, :cond_c2

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v10

    sget-object v13, Lze/g;->h:Lze/g;

    sparse-switch v10, :sswitch_data_d8

    goto :goto_be

    :sswitch_7d
    const-string v10, "WARNING"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_86

    goto :goto_be

    :cond_86
    sget-object v5, Lze/g;->e:Lze/g;

    :goto_88
    move-object v10, v5

    goto :goto_c2

    :sswitch_8a
    const-string v10, "FATAL"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_93

    goto :goto_be

    :cond_93
    sget-object v5, Lze/g;->c:Lze/g;

    goto :goto_88

    :sswitch_96
    const-string v10, "ERROR"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9f

    goto :goto_be

    :cond_9f
    sget-object v5, Lze/g;->d:Lze/g;

    goto :goto_88

    :sswitch_a2
    const-string v10, "DEBUG"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    :goto_a8
    move-object v10, v13

    goto :goto_c2

    :sswitch_aa
    const-string v10, "INFO"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b3

    goto :goto_be

    :cond_b3
    sget-object v5, Lze/g;->g:Lze/g;

    goto :goto_88

    :sswitch_b6
    const-string v10, "NOTICE"

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_bf

    :goto_be
    goto :goto_a8

    :cond_bf
    sget-object v5, Lze/g;->f:Lze/g;

    goto :goto_88

    :cond_c2
    :goto_c2
    move-object v13, v10

    const-string v5, "isInBackground"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v14

    new-instance v5, Lqf/a;

    move-object v10, v4

    invoke-direct/range {v5 .. v14}, Lqf/a;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lqf/a$a;Lze/g;Z)V

    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_f

    :cond_d6
    return-object p0

    nop

    :sswitch_data_d8
    .sparse-switch
        -0x76657528 -> :sswitch_b6
        0x225cae -> :sswitch_aa
        0x3de9e33 -> :sswitch_a2
        0x3f2d9e8 -> :sswitch_96
        0x3f93ce4 -> :sswitch_8a
        0x6dd13b7c -> :sswitch_7d
    .end sparse-switch
.end method

.method public static final r(Ljava/lang/Number;)J
    .registers 5

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    const/16 p0, 0x3c

    int-to-double v2, p0

    mul-double v0, v0, v2

    mul-double v0, v0, v2

    const/16 p0, 0x18

    int-to-double v2, p0

    mul-double v0, v0, v2

    double-to-long v0, v0

    return-wide v0
.end method

.method public static final s(Ljava/lang/Number;)J
    .registers 5

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    const/16 p0, 0x3c

    int-to-double v2, p0

    mul-double v0, v0, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    return-wide v0
.end method

.method public static final t(Ljava/lang/Integer;)J
    .registers 5

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    const/16 p0, 0x3c

    int-to-double v2, p0

    mul-double v0, v0, v2

    double-to-long v0, v0

    return-wide v0
.end method

.method public static u(Ljava/io/File;Ljava/io/File;)V
    .registers 5

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_5
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    new-instance p1, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {p1, p0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_29

    const/16 p0, 0x2000

    :try_start_11
    new-array p0, p0, [B

    invoke-virtual {v0, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    :goto_17
    if-ltz v1, :cond_22

    const/4 v2, 0x0

    invoke-virtual {p1, p0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v0, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_2b

    goto :goto_17

    :cond_22
    :try_start_22
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_29

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void

    :catchall_29
    move-exception p0

    goto :goto_32

    :catchall_2b
    move-exception p0

    :try_start_2c
    throw p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2d

    :catchall_2d
    move-exception v1

    :try_start_2e
    invoke-static {p1, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_29

    :goto_32
    :try_start_32
    throw p0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_33

    :catchall_33
    move-exception p1

    invoke-static {v0, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static final v(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_14

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_a

    goto :goto_14

    :cond_a
    instance-of p1, p0, Lorg/json/JSONObject;

    if-nez p1, :cond_11

    sget-object p0, Lag/g0;->c:Lcc/n;

    return-object v0

    :cond_11
    check-cast p0, Lorg/json/JSONObject;

    return-object p0

    :cond_14
    :goto_14
    return-object v0
.end method

.method public static final w(Ljava/lang/String;)Ljava/util/Set;
    .registers 4

    if-eqz p0, :cond_46

    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_46

    :cond_9
    const/4 v0, 0x1

    new-array v0, v0, [C

    const/16 v1, 0x2c

    const/4 v2, 0x0

    aput-char v1, v0, v2

    const/4 v1, 0x6

    invoke-static {p0, v0, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_21
    :goto_21
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xa

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_21

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_21

    :cond_41
    invoke-static {v0}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    :cond_46
    :goto_46
    sget-object p0, Ldc/w;->a:Ldc/w;

    return-object p0
.end method

.method public static final x(Ljava/lang/String;)Lcc/j;
    .registers 6

    if-eqz p0, :cond_66

    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_66

    :cond_9
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [C

    const/16 v3, 0x2c

    const/4 v4, 0x0

    aput-char v3, v2, v4

    const/4 v3, 0x6

    invoke-static {p0, v2, v3}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_26
    :goto_26
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_60

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x78

    invoke-static {v2, v3}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-eqz v3, :cond_4c

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_26

    :cond_4c
    const/16 v3, 0xa

    invoke-static {v3, v2}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_26

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_26

    :cond_60
    new-instance p0, Lcc/j;

    invoke-direct {p0, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_66
    :goto_66
    new-instance p0, Lcc/j;

    sget-object v0, Ldc/w;->a:Ldc/w;

    invoke-direct {p0, v0, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static final y([Ljava/lang/Object;II)V
    .registers 4

    :goto_0
    if-ge p1, p2, :cond_8

    const/4 v0, 0x0

    aput-object v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_8
    return-void
.end method

.method public static z(I)I
    .registers 7

    const v0, 0xffffff

    and-int/2addr p0, v0

    int-to-long v0, p0

    const/16 p0, 0xff

    int-to-long v2, p0

    const/high16 p0, 0x1000000

    int-to-long v4, p0

    mul-long v2, v2, v4

    add-long/2addr v2, v0

    long-to-int p0, v2

    return p0
.end method


# virtual methods
.method public q(Ll9/n;FF)V
    .registers 4

    const/4 p0, 0x0

    throw p0
.end method
