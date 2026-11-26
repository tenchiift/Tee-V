###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.WifiInfo (com.huawei.openalliance.ad.ppskit.beans.metadata.WifiInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private bssid:Ljava/lang/String;

.field private encrypted:Ljava/lang/Integer;

.field private frequency:Ljava/lang/Integer;

.field private level:Ljava/lang/Integer;

.field private ssid:Ljava/lang/String;

.field private time:Ljava/lang/Long;

.field private wifiState:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->wifiState:I

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/ScanResult;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->wifiState:I

    if-eqz p1, :cond_31

    iget-object v0, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->bssid:Ljava/lang/String;

    iget-object v0, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->b(Ljava/lang/String;)V

    iget v0, p1, Landroid/net/wifi/ScanResult;->level:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->level:Ljava/lang/Integer;

    iget-object v0, p1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->d(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->encrypted:Ljava/lang/Integer;

    iget v0, p1, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->frequency:Ljava/lang/Integer;

    iget-wide v0, p1, Landroid/net/wifi/ScanResult;->timestamp:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->time:Ljava/lang/Long;

    :cond_31
    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->wifiState:I

    if-eqz p1, :cond_11

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->bssid:Ljava/lang/String;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->b(Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->wifiState:I

    if-eqz p1, :cond_22

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->bssid:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->level:Ljava/lang/Integer;

    const/4 p1, 0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->wifiState:I

    :cond_22
    return-void
.end method

.method private d(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "[ESS]"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_15

    :cond_f
    const/4 p1, 0x1

    :goto_10
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_15
    :goto_15
    const/4 p1, 0x0

    goto :goto_10
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;)I
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, -0x1

    return p1

    :cond_4
    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->wifiState:I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->wifiState:I

    sub-int/2addr v0, v1

    if-nez v0, :cond_2f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->c()Ljava/lang/Integer;

    move-result-object v0

    const/high16 v1, -0x80000000

    if-nez v0, :cond_16

    const/high16 v0, -0x80000000

    goto :goto_1e

    :cond_16
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->c()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_1e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->c()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_25

    goto :goto_2d

    :cond_25
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->c()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_2d
    sub-int/2addr v1, v0

    return v1

    :cond_2f
    return v0
.end method

.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->bssid:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->level:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->time:Ljava/lang/Long;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->bssid:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->ssid:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->wifiState:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_a

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->ssid:Ljava/lang/String;

    :cond_a
    const-string v0, "\""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->ssid:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->level:Ljava/lang/Integer;

    return-object v0
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->encrypted:Ljava/lang/Integer;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->d(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->encrypted:Ljava/lang/Integer;

    return-void
.end method

.method public synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;)I

    move-result p1

    return p1
.end method

.method public d()Ljava/lang/Integer;
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->wifiState:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public d(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->frequency:Ljava/lang/Integer;

    return-void
.end method

.method public e()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->encrypted:Ljava/lang/Integer;

    return-object v0
.end method

.method public f()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->frequency:Ljava/lang/Integer;

    return-object v0
.end method

.method public g()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->time:Ljava/lang/Long;

    return-object v0
.end method
