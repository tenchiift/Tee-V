###### Class com.huawei.openalliance.ad.ppskit.beans.inner.GrsCountryCodeBean (com.huawei.openalliance.ad.ppskit.beans.inner.GrsCountryCodeBean)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/GrsCountryCodeBean;
.super Ljava/lang/Object;


# static fields
.field private static final TAG:Ljava/lang/String; = "GrsCountryCodeBean"

.field private static final UNKNOWN:Ljava/lang/String; = "UNKNOWN"


# instance fields
.field private countryCode:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "UNKNOWN"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/GrsCountryCodeBean;->countryCode:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    :try_start_0
    invoke-static {}, Lcom/huawei/hms/framework/network/grs/GrsApp;->getInstance()Lcom/huawei/hms/framework/network/grs/GrsApp;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/hms/framework/network/grs/GrsApp;->getIssueCountryCode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/GrsCountryCodeBean;->countryCode:Ljava/lang/String;
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    return-object p1

    :catchall_b
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "GrsCountryCodeBean"

    const-string v1, "getIssueCountryCode via grs sdk: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/jc;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/jc;-><init>()V

    throw p1
.end method
