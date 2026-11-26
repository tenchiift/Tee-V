###### Class com.huawei.openalliance.ad.ppskit.hi (com.huawei.openalliance.ad.ppskit.hi)
.class public Lcom/huawei/openalliance/ad/ppskit/hi;
.super Lcom/huawei/openalliance/ad/ppskit/gt;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "rptVideoStateEvent"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gt;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 15

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-static {p4, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/gt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v1

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->h()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->i()Ljava/lang/Long;

    move-result-object p2

    const-wide/32 v2, -0x1b207

    if-eqz p2, :cond_25

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->i()Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    goto :goto_26

    :cond_25
    move-wide p2, v2

    :goto_26
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->j()Ljava/lang/Long;

    move-result-object v4

    if-eqz v4, :cond_34

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->j()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    :cond_34
    move-wide v4, v2

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->k()Ljava/lang/Integer;

    move-result-object v2

    const v3, -0x1b207

    if-eqz v2, :cond_48

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->k()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move v6, v2

    goto :goto_4b

    :cond_48
    const v6, -0x1b207

    :goto_4b
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->l()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_5b

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->l()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move v7, v3

    goto :goto_5e

    :cond_5b
    const v7, -0x1b207

    :goto_5e
    const-string v2, "playStart"

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6b

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ve;->d()V

    goto/16 :goto_ea

    :cond_6b
    const-string v2, "playPause"

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_79

    move-wide v2, p2

    invoke-interface/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ve;->b(JJII)V

    goto/16 :goto_ea

    :cond_79
    move-wide v2, p2

    const-string p2, "playResume"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_86

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ve;->h()V

    goto :goto_ea

    :cond_86
    const-string p2, "playEnd"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_92

    invoke-interface/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ve;->c(JJII)V

    goto :goto_ea

    :cond_92
    const-string p2, "linkedContinuePlay"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_9e

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ve;->i()V

    goto :goto_ea

    :cond_9e
    const-string p2, "playBtnStart"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_aa

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ve;->e()V

    goto :goto_ea

    :cond_aa
    const-string p2, "playBtnPause"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_b6

    invoke-interface/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(JJII)V

    goto :goto_ea

    :cond_b6
    const-string p2, "rePlay"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_c2

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ve;->f()V

    goto :goto_ea

    :cond_c2
    const-string p2, "easterEggEnd"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_ce

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ve;->g()V

    goto :goto_ea

    :cond_ce
    const-string p2, "interactEnd"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_de

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->x()Ljava/lang/String;

    move-result-object v8

    invoke-interface/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(JJIILjava/lang/String;)V

    goto :goto_ea

    :cond_de
    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "event"

    const-string p3, "report video play state event no eventType match: %s"

    invoke-static {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_ea
    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method
