###### Class ha.j (ha.j)
.class public final Lha/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/j;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lha/j;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    :try_start_2
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;-><init>()V

    const-string v2, "openOaidSettings"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b(Ljava/lang/String;)V

    const-string v2, "ppskit"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a(J)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/xs;->a()Lcom/huawei/openalliance/ad/ppskit/utils/be;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/be;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_2b

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->e(Ljava/lang/String;)V

    :cond_2b
    iget-object v2, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->b0:Lcom/huawei/openalliance/ad/ppskit/td;

    const/4 v3, 0x5

    invoke-interface {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/vc;->a(ILcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)Z

    iget-object v0, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->b0:Lcom/huawei/openalliance/ad/ppskit/td;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vc;->a()V
    :try_end_36
    .catchall {:try_start_2 .. :try_end_36} :catchall_37

    return-void

    :catchall_37
    const-string v0, "OAIDSettingActivity"

    const-string v1, "reportOpenOaidSettings meets exception"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
