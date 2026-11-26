###### Class ha.d (ha.d)
.class public final Lha/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/d;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lha/d;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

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

    invoke-static {v0}, Lha/q;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->e(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->b0:Lcom/huawei/openalliance/ad/ppskit/td;

    const/4 v3, 0x5

    invoke-interface {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/vc;->a(ILcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)Z

    iget-object v2, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->b0:Lcom/huawei/openalliance/ad/ppskit/td;

    const/4 v3, 0x6

    invoke-interface {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/vc;->a(ILcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)Z

    iget-object v0, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->b0:Lcom/huawei/openalliance/ad/ppskit/td;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vc;->a()V

    new-instance v0, Lha/d$a;

    invoke-direct {v0, p0}, Lha/d$a;-><init>(Lha/d;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V
    :try_end_38
    .catchall {:try_start_2 .. :try_end_38} :catchall_39

    return-void

    :catchall_39
    const-string v0, "OAIDMoreSettingActivity"

    const-string v1, "reportOpenOaidSettings meets exception"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class ha.d.a (ha.d$a)
.class public final Lha/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lha/d;


# direct methods
.method public constructor <init>(Lha/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/d$a;->a:Lha/d;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lha/d$a;->a:Lha/d;

    :try_start_2
    iget-object v1, v0, Lha/d;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    invoke-static {v1}, Lha/q;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lha/d;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    iget-object v0, v0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->h0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_f
    .catch Lha/r; {:try_start_2 .. :try_end_f} :catch_10

    return-void

    :catch_10
    const-string v0, "OAIDMoreSettingActivity"

    const-string v1, "update oaid PpsOpenDeviceException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
