###### Class ha.h (ha.h)
.class public final Lha/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lcom/huawei/opendevice/open/OAIDSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/h;->d:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    iput-object p2, p0, Lha/h;->a:Ljava/lang/String;

    iput-object p3, p0, Lha/h;->b:Ljava/lang/String;

    iput-object p4, p0, Lha/h;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;-><init>()V

    iget-object v1, p0, Lha/h;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b(Ljava/lang/String;)V

    const-string v1, "ppskit"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a(J)V

    iget-object v1, p0, Lha/h;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->d(Ljava/lang/String;)V

    iget-object v1, p0, Lha/h;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->e(Ljava/lang/String;)V

    iget-object v1, p0, Lha/h;->d:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    iget-object v2, v1, Lcom/huawei/opendevice/open/BaseSettingActivity;->b0:Lcom/huawei/openalliance/ad/ppskit/td;

    const/4 v3, 0x1

    invoke-interface {v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/vc;->a(ILcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)Z

    iget-object v0, v1, Lcom/huawei/opendevice/open/BaseSettingActivity;->b0:Lcom/huawei/openalliance/ad/ppskit/td;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vc;->a()V

    return-void
.end method
