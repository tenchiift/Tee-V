###### Class com.huawei.openalliance.ad.ppskit.th (com.huawei.openalliance.ad.ppskit.th)
.class public Lcom/huawei/openalliance/ad/ppskit/th;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;-><init>()V

    if-eqz p0, :cond_70

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->d(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->e(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->f(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->g(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aR()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(J)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->m(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->n(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->f(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->c(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_70

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->p(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_70

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->e(I)V

    :cond_70
    return-object v0
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    const-string v0, "reportShowStartEvent"

    invoke-static {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IILjava/util/List;Ljava/lang/Boolean;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Boolean;",
            ")V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(I)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->c(I)V

    if-eqz p4, :cond_f

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(Ljava/util/List;)V

    :cond_f
    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(Ljava/lang/Boolean;)V

    const-string p2, "rptCloseEvt"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)V
    .registers 5

    if-nez p1, :cond_a

    const-string p0, "event"

    const-string p1, "onWebClose, ad data is null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->d(I)V

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(Ljava/lang/Long;)V

    const-string p2, "reportWebClose"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V
    .registers 17

    const-string v2, "playBtnPause"

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JJII)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Integer;)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(Ljava/lang/Integer;)V

    const-string p2, "rptAppOpenEvt"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Long;Ljava/lang/Integer;)V
    .registers 12

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Long;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/tg;)V
    .registers 13

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v7, p4

    invoke-static/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 16

    invoke-static {p6}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tg;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/tg;-><init>()V

    invoke-virtual {v0, p6}, Lcom/huawei/openalliance/ad/ppskit/tg;->b(Ljava/lang/String;)V

    :goto_e
    move-object v8, v0

    goto :goto_12

    :cond_10
    const/4 v0, 0x0

    goto :goto_e

    :goto_12
    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-static/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->h(Ljava/lang/String;)V

    const-string p2, "rptVastProgress"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JJII)V
    .registers 9

    if-nez p1, :cond_a

    const-string p0, "event"

    const-string p1, "reportVideoPlayState, ad data is null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(Ljava/lang/String;)V

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->c(Ljava/lang/Integer;)V

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(Ljava/lang/Long;)V

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->c(Ljava/lang/Long;)V

    invoke-static {p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->d(Ljava/lang/Integer;)V

    const-string p2, "rptVideoStateEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->e(Ljava/lang/Integer;)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->f(Ljava/lang/Integer;)V

    const-string p2, "rptIntentOpenEvt"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    if-nez p1, :cond_a

    const-string p0, "event"

    const-string p1, "onLandingEventReport, ad data is null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->h(Ljava/lang/String;)V

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(Ljava/lang/Boolean;)V

    const-string p2, "rptLandingEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V
    .registers 3

    if-nez p1, :cond_a

    const-string p0, "event"

    const-string p1, "reportSoundButtonClick, ad data is null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(Z)V

    const-string p2, "rptSoundBtnEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tg;)V
    .registers 8

    if-nez p1, :cond_a

    const-string p0, "event"

    const-string p1, "on ad show, ad data is null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(Z)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(Ljava/lang/Long;)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(Ljava/lang/Integer;)V

    if-eqz p5, :cond_1c

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(Ljava/lang/Integer;)V

    :cond_1c
    if-eqz p7, :cond_43

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/tg;->e()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_32

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/tg;->e()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->l(Ljava/lang/Integer;)V

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/tg;->d()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->m(Ljava/lang/Integer;)V

    :cond_32
    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/tg;->f()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_43

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/tg;->f()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->o(Ljava/lang/String;)V

    :cond_43
    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->j(Ljava/lang/String;)V

    const-string p2, "reportShowEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;[ILcom/huawei/openalliance/ad/ppskit/ul;)V
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->b()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(I)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->c()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->c(I)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->c(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->e()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->b(Ljava/lang/Integer;)V

    const-string v0, "com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity"

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    const-string v0, "com.huawei.openalliance.ad.ppskit.activity.InterstitialAdActivity"

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    goto :goto_41

    :cond_39
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->g()Ljava/lang/String;

    move-result-object v0

    :goto_3d
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->j(Ljava/lang/String;)V

    goto :goto_44

    :cond_41
    :goto_41
    const-string v0, ""

    goto :goto_3d

    :goto_44
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([I)Z

    move-result v0

    if-nez v0, :cond_6c

    array-length v0, p2

    const/4 v1, 0x1

    if-le v0, v1, :cond_6c

    const/4 v0, 0x0

    aget v0, p2, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->i(Ljava/lang/Integer;)V

    aget p2, p2, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->j(Ljava/lang/Integer;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->J(Landroid/content/Context;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->k(Ljava/lang/Integer;)V

    :cond_6c
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    if-eqz p2, :cond_105

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->e()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_87

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->e()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->g(Ljava/lang/Integer;)V

    :cond_87
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->f()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_9c

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->f()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->h(Ljava/lang/Integer;)V

    :cond_9c
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->g()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_b1

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->g()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->l(Ljava/lang/String;)V

    :cond_b1
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->d()Ljava/lang/Float;

    move-result-object p2

    if-eqz p2, :cond_c6

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->d()Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->a(Ljava/lang/Float;)V

    :cond_c6
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_db

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->n(Ljava/lang/Integer;)V

    :cond_db
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->b()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_f0

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->b()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->o(Ljava/lang/Integer;)V

    :cond_f0
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->c()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_105

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->c()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->p(Ljava/lang/Integer;)V

    :cond_105
    const-string p2, "rptClickEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object p0

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void
.end method

.method public static b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    if-nez p1, :cond_a

    const-string p0, "event"

    const-string p1, "onAdClickPlay, ad data is null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    const-string v0, "reportClickPlayEvent"

    invoke-static {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V
    .registers 17

    const-string v2, "playPause"

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JJII)V

    return-void
.end method

.method public static c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 11

    const v7, -0x1b207

    const v8, -0x1b207

    const-string v2, "linkedContinuePlay"

    const-wide/32 v3, -0x1b207

    const-wide/32 v5, -0x1b207

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JJII)V

    return-void
.end method

.method public static c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V
    .registers 17

    const-string v2, "playEnd"

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JJII)V

    return-void
.end method

.method public static d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 11

    const v7, -0x1b207

    const v8, -0x1b207

    const-string v2, "playStart"

    const-wide/32 v3, -0x1b207

    const-wide/32 v5, -0x1b207

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JJII)V

    return-void
.end method

.method public static e(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 11

    const v7, -0x1b207

    const v8, -0x1b207

    const-string v2, "playBtnStart"

    const-wide/32 v3, -0x1b207

    const-wide/32 v5, -0x1b207

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JJII)V

    return-void
.end method

.method public static f(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 11

    const v7, -0x1b207

    const v8, -0x1b207

    const-string v2, "rePlay"

    const-wide/32 v3, -0x1b207

    const-wide/32 v5, -0x1b207

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JJII)V

    return-void
.end method

.method public static g(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 11

    const v7, -0x1b207

    const v8, -0x1b207

    const-string v2, "playResume"

    const-wide/32 v3, -0x1b207

    const-wide/32 v5, -0x1b207

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JJII)V

    return-void
.end method

.method public static h(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    if-nez p1, :cond_a

    const-string p0, "event"

    const-string p1, "onWebOpen, ad data is null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    const-string v0, "reportWebOpen"

    invoke-static {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static i(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    if-nez p1, :cond_a

    const-string p0, "event"

    const-string p1, "onWebLoadFinish, ad data is null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    move-result-object p1

    const-string v0, "reportWebLoadFinish"

    invoke-static {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method
