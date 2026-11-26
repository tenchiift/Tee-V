###### Class ha.e0 (ha.e0)
.class public final Lha/e0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDStatisticPrivacyActivity;

.field public final synthetic b:Lcom/huawei/opendevice/open/BaseWebActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDStatisticPrivacyActivity;Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/e0;->a:Lcom/huawei/opendevice/open/OAIDStatisticPrivacyActivity;

    iput-object p2, p0, Lha/e0;->b:Lcom/huawei/opendevice/open/BaseWebActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lha/e0;->a:Lcom/huawei/opendevice/open/OAIDStatisticPrivacyActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "PrivacyUrlUtil"

    const-string v4, "config oaid statistics url, isChina: %s"

    invoke-static {v2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lag/h0;->c(Lcom/huawei/opendevice/open/BaseWebActivity;Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->a(Ljava/lang/String;)Lha/z;

    move-result-object v4

    if-eqz v1, :cond_2d

    const-string v1, "should never enter here, oaid statistics not available for china rom."

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "CN"

    goto :goto_2f

    :cond_2d
    const-string v1, "OVERSEA"

    :goto_2f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "hiad_statisticsPath"

    invoke-static {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v5, Lag/h0;->b:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_54

    const-string v5, "hiad_privacyServer_host"

    invoke-static {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lag/h0;->b:Ljava/lang/String;

    :cond_54
    sget-object v5, Lag/h0;->b:Ljava/lang/String;

    invoke-static {v5, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v3}, Lag/h0;->b(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6a

    const-string v1, "configOAIDStatisticsUrl grs url return null or empty, use local defalut url."

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6e

    :cond_6a
    invoke-static {v3, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_6e
    const-string v1, "20221229"

    invoke-static {v0, v4, v1}, Lag/h0;->e(Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;Ljava/lang/String;)V

    invoke-static {v5, v4}, Lag/h0;->d(Ljava/lang/String;Lha/z;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lha/e0;->b:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0, v1, v4}, Lag/h0;->f(Ljava/lang/String;Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;)V

    return-void
.end method
