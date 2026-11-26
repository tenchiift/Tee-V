###### Class com.huawei.openalliance.ad.ppskit.fx (com.huawei.openalliance.ad.ppskit.fx)
.class public Lcom/huawei/openalliance/ad/ppskit/fx;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "rptVideoStartCostTime"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 15

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;

    invoke-static {p4, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;

    if-nez v0, :cond_e

    return-void

    :cond_e
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->l()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->m()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->n()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_26

    move-object v4, p2

    :cond_26
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2d

    move-object v5, p3

    :cond_2d
    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4d

    move-object v3, v4

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->l()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->o()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->p()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->q()I

    move-result v7

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    goto :goto_4f

    :cond_4d
    move-object v3, v4

    const/4 v2, 0x0

    :goto_4f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->j()J

    move-result-wide v4

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AnalysisEventReport;->k()J

    move-result-wide v6

    move-object v8, v3

    move-object v3, v2

    move-object v2, v8

    invoke-virtual/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJ)V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method
