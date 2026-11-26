###### Class com.huawei.openalliance.ad.ppskit.ck (com.huawei.openalliance.ad.ppskit.ck)
.class public Lcom/huawei/openalliance/ad/ppskit/ck;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdLookupConsentConfig"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "consentlookup"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 14

    const-string v0, "begin to lookup consent config"

    const-string v1, "CmdLookupConsentConfig"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const-string v2, ""

    const/4 v3, -0x1

    if-eqz v0, :cond_1b

    const-string p1, "consent req is empty, please check it!"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-static {p5, p1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :cond_1b
    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-static {p4, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;

    if-nez v0, :cond_3f

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "req is null: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-static {p5, p1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :cond_3f
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p4

    invoke-interface {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->aC(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_71

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;->f()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_74

    new-instance p4, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;

    invoke-direct {p4, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;-><init>(Landroid/content/Context;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->a()Ljava/lang/String;

    move-result-object p4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v5

    invoke-virtual {v5, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k(Ljava/lang/String;)V

    new-array v5, v6, [Ljava/lang/Object;

    aput-object p4, v5, v4

    const-string v7, "look up consent, countryCode is: %s"

    invoke-static {v1, v7, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_71
    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;->c(Ljava/lang/String;)V

    :cond_74
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;->d(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;->e()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_9e

    invoke-static {p2, p4}, Lcom/huawei/openalliance/ad/ppskit/constant/ga;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_90

    goto :goto_9e

    :cond_90
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;->e()Ljava/lang/String;

    move-result-object p2

    new-array p4, v6, [Ljava/lang/Object;

    aput-object p2, p4, v4

    const-string v4, "fast app set app package name: %s"

    invoke-static {v1, v4, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_aa

    :cond_9e
    :goto_9e
    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;->b(Ljava/lang/String;)V

    new-array p4, v6, [Ljava/lang/Object;

    aput-object p2, p4, v4

    const-string v4, "app set app package name: %s"

    invoke-static {v1, v4, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_aa
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kd;

    move-result-object p1

    invoke-interface {p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/kd;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;)Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigRsp;

    move-result-object p1

    if-eqz p1, :cond_c4

    iget p2, p1, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    if-nez p2, :cond_c4

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    const/16 p3, 0xc8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p5, p2, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :cond_c4
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-static {p5, p1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
