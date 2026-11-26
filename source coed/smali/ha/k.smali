###### Class ha.k (ha.k)
.class public final Lha/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OaidDataProvider;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OaidDataProvider;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/k;->a:Lcom/huawei/opendevice/open/OaidDataProvider;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    const-string v0, "OaidDataProvider"

    iget-object v1, p0, Lha/k;->a:Lcom/huawei/opendevice/open/OaidDataProvider;

    :try_start_4
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;-><init>()V

    const-string v3, "clickHmsNext"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b(Ljava/lang/String;)V

    const-string v3, "ppskit"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a(J)V

    iget-object v3, v1, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v3}, Lha/q;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->e(Ljava/lang/String;)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/td;

    iget-object v1, v1, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-direct {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/td;-><init>(Landroid/content/Context;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-interface {v3, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/vc;->a(ILjava/lang/String;)V

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/vc;->b()V
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_35} :catch_3c
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_35} :catch_36

    return-void

    :catch_36
    const-string v1, "reportClickHmsNext meets exception"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_41

    :catch_3c
    const-string v1, "reportClickHmsNext RuntimeException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_41
    return-void
.end method
