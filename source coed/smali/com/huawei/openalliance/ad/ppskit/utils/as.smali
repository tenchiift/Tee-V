###### Class com.huawei.openalliance.ad.ppskit.utils.as (com.huawei.openalliance.ad.ppskit.utils.as)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/as;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "HMSDNSUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lcom/huawei/hms/dnsbackup/DNSBackup;->DNSBackupApi:Lcom/huawei/hms/dnsbackup/DNSBackupApi;

    invoke-interface {v1, p0}, Lcom/huawei/hms/dnsbackup/DNSBackupApi;->syncLookupDNS(Ljava/lang/String;)Lcom/huawei/hms/dnsbackup/DNSResult;

    move-result-object p0

    if-eqz p0, :cond_48

    invoke-virtual {p0}, Lcom/huawei/hms/dnsbackup/DNSResult;->getAddressList()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_48

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_48

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1d
    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/dnsbackup/Address;

    invoke-virtual {v1}, Lcom/huawei/hms/dnsbackup/Address;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1d

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v3, "HMSDNSUtil"

    const-string v4, "ip:%s"

    invoke-static {v3, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_48
    return-object v0
.end method
