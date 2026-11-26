###### Class com.huawei.openalliance.ad.ppskit.utils.du (com.huawei.openalliance.ad.ppskit.utils.du)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/du;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x1

.field public static final c:I = 0x0

.field public static final d:I = 0x1

.field private static final e:Ljava/lang/String; = "WifiUtils"

.field private static final f:I = 0x0

.field private static final g:I = 0x1

.field private static final h:I = 0x2

.field private static final i:I = 0x3

.field private static final j:I = 0x4

.field private static final k:I = 0x5

.field private static final l:I = 0x6


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Landroid/util/Pair;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_12

    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_12
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_22

    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_22
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x1

    const-string v4, "WifiUtils"

    if-nez v0, :cond_3c

    const-string p0, "missing permissions"

    invoke-static {v4, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Landroid/util/Pair;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_3c
    const/4 v0, 0x0

    :try_start_3d
    const-string v5, "wifi"

    invoke-virtual {v2, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiManager;

    invoke-virtual {v5}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v6

    const/4 v7, 0x3

    if-eq v6, v7, :cond_5e

    const-string p0, "wifi disable"

    invoke-static {v4, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Landroid/util/Pair;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :catchall_5b
    move-exception p0

    goto/16 :goto_12a

    :cond_5e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/du;->b(Landroid/content/Context;)Landroid/net/wifi/WifiInfo;

    move-result-object p0

    const/4 v6, 0x0

    if-eqz p0, :cond_8e

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_8a

    const-string v8, "02:00:00:00:00:00"

    invoke-static {v8, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_8a

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;

    invoke-direct {v6, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;-><init>(Landroid/net/wifi/WifiInfo;)V

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->d(Ljava/lang/Integer;)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8a
    move-object v10, v7

    move-object v7, v6

    move-object v6, v10

    goto :goto_8f

    :cond_8e
    move-object v7, v6

    :goto_8f
    invoke-virtual {v5}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v8

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v9

    if-nez v9, :cond_d4

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult;

    if-nez v2, :cond_ac

    goto :goto_9d

    :cond_ac
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_cb

    iget-object v5, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {v6, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_cb

    if-eqz v7, :cond_cb

    iget-object v5, v2, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {v7, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->c(Ljava/lang/String;)V

    iget-wide v8, v2, Landroid/net/wifi/ScanResult;->timestamp:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->a(Ljava/lang/Long;)V

    goto :goto_9d

    :cond_cb
    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;

    invoke-direct {v5, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;-><init>(Landroid/net/wifi/ScanResult;)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9d

    :cond_d4
    const-string v6, "android.permission.ACCESS_WIFI_STATE"

    invoke-static {v2, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11d

    invoke-virtual {v5}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_11b

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_ea
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiConfiguration;

    if-nez v5, :cond_f9

    goto :goto_ea

    :cond_f9
    if-eqz v7, :cond_10b

    iget v6, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v8

    if-ne v6, v8, :cond_10b

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/du;->a(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->c(Ljava/lang/Integer;)V

    goto :goto_ea

    :cond_10b
    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;

    invoke-direct {v6, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/du;->a(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/WifiInfo;->c(Ljava/lang/Integer;)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ea

    :cond_11b
    const/4 p0, 0x0

    goto :goto_11e

    :cond_11d
    const/4 p0, 0x2

    :goto_11e
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_126

    const/4 p0, 0x4

    goto :goto_13c

    :cond_126
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    :try_end_129
    .catchall {:try_start_3d .. :try_end_129} :catchall_5b

    goto :goto_13c

    :goto_12a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p0, v2, v0

    const-string p0, "getWifiScanResults exception: %s"

    invoke-static {v4, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x6

    :goto_13c
    new-instance v0, Landroid/util/Pair;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {v0, p0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static a(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Integer;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_2e

    :cond_20
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    if-eqz p0, :cond_28

    goto :goto_29

    :cond_28
    const/4 v1, 0x0

    :goto_29
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_2e
    :goto_2e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 11

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->i()Z

    move-result v0

    const-string v1, "WifiUtils"

    const/4 v2, 0x0

    if-nez v0, :cond_13

    const-string p0, "base location switch off"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_13
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aq(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_23

    const-string p0, "collect devCntList switch off"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_23
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v3

    invoke-interface {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->at(Ljava/lang/String;)I

    move-result v3

    if-gtz v3, :cond_2e

    return v2

    :cond_2e
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->as(Ljava/lang/String;)I

    move-result p1

    int-to-long v3, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/jw;->ak()J

    move-result-wide v7

    sub-long/2addr v5, v7

    const-wide/32 v7, 0xea60

    mul-long v7, v7, v3

    const/4 p1, 0x1

    cmp-long v0, v5, v7

    if-gez v0, :cond_58

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    new-array p1, p1, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "The rptInterval less than %s min"

    invoke-static {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_58
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->j(J)V

    return p1
.end method

.method public static b(Landroid/content/Context;)Landroid/net/wifi/WifiInfo;
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_22

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_22

    :cond_e
    :try_start_e
    const-string v1, "android.permission.ACCESS_WIFI_STATE"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/du;->c(Landroid/content/Context;)Landroid/net/wifi/WifiInfo;

    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_1a} :catch_1b

    return-object p0

    :catch_1b
    const-string p0, "WifiUtils"

    const-string v1, "get wifi info fail"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_22
    :goto_22
    return-object v0
.end method

.method private static c(Landroid/content/Context;)Landroid/net/wifi/WifiInfo;
    .registers 7

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-eqz p0, :cond_2e

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0

    if-eqz v0, :cond_2e

    array-length v1, v0

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_2e

    aget-object v3, v0, v2

    invoke-virtual {p0, v3}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v3

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-lt v4, v5, :cond_2b

    invoke-virtual {v3}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object v3

    instance-of v4, v3, Landroid/net/wifi/WifiInfo;

    if-eqz v4, :cond_2b

    check-cast v3, Landroid/net/wifi/WifiInfo;

    return-object v3

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_2e
    const/4 p0, 0x0

    return-object p0
.end method
