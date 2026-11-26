###### Class com.huawei.hms.ads.cz (com.huawei.hms.ads.cz)
.class public Lcom/huawei/hms/ads/cz;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)I
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/cz;->V(Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)I

    move-result p0

    return p0
.end method

.method public static synthetic Code(JLjava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;
    .registers 7

    invoke-static/range {p0 .. p6}, Lcom/huawei/hms/ads/cz;->V(JLjava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;

    move-result-object p0

    return-object p0
.end method

.method public static Code(Landroid/content/Context;)V
    .registers 3

    const-string v0, "rptSplashAdTagClick"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1, v1}, Lcom/huawei/hms/ads/cz;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JJJ)V
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/huawei/openalliance/ad/inter/data/d;",
            ">(",
            "Landroid/content/Context;",
            "I",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "TT;>;>;JJJ)V"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p5, v0

    if-lez v2, :cond_20

    cmp-long v0, p5, p7

    if-lez v0, :cond_b

    goto :goto_20

    :cond_b
    new-instance v1, Lcom/huawei/hms/ads/cz$3;

    move-object v12, p0

    move v11, p1

    move-object v9, p2

    move/from16 v10, p3

    move-object/from16 v2, p4

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-wide/from16 v7, p9

    invoke-direct/range {v1 .. v12}, Lcom/huawei/hms/ads/cz$3;-><init>(Ljava/util/Map;JJJLjava/lang/String;IILandroid/content/Context;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    :cond_20
    :goto_20
    return-void
.end method

.method public static Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JLcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/huawei/openalliance/ad/inter/data/d;",
            ">(",
            "Landroid/content/Context;",
            "I",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "TT;>;>;J",
            "Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;",
            ")V"
        }
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-static/range {p5 .. p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p7, :cond_10

    const/4 v3, 0x1

    goto :goto_11

    :cond_10
    const/4 v3, 0x0

    :goto_11
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v1

    aput-object v3, v4, v2

    const-string v0, "AnalysisReport"

    const-string v1, "reportE2ECostTime,  duration = %s delayInfo: %s"

    invoke-static {v0, v1, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_23
    if-eqz p0, :cond_3f

    if-eqz p7, :cond_3f

    const-wide/16 v0, 0x0

    cmp-long v2, p5, v0

    if-lez v2, :cond_3f

    new-instance v3, Lcom/huawei/hms/ads/cz$4;

    move-object v11, p0

    move v10, p1

    move-object v8, p2

    move v9, p3

    move-object/from16 v4, p4

    move-wide/from16 v6, p5

    move-object/from16 v5, p7

    invoke-direct/range {v3 .. v11}, Lcom/huawei/hms/ads/cz$4;-><init>(Ljava/util/Map;Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;JLjava/lang/String;IILandroid/content/Context;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    :cond_3f
    return-void
.end method

.method public static Code(Landroid/content/Context;ILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(I)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->C(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->F(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const-string p3, "rptImageLoadFailedEvent"

    invoke-static {p0, p3, p1, p2, p2}, Lcom/huawei/hms/ads/cz;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->V(I)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Z(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->B(Ljava/lang/String;)V

    const-string p1, "reqAgPendingIntent"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    const-string p1, "rptReqAgPendingIntent"

    goto :goto_1e

    :cond_1c
    const-string p1, "rptAgApiCalledEvt"

    :goto_1e
    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3, p3}, Lcom/huawei/hms/ads/cz;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;JJ)V
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    invoke-virtual {v0, p2, p3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->V(J)V

    invoke-virtual {v0, p4, p5}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(J)V

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->C(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->F(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(I)V

    goto :goto_2f

    :cond_2a
    const-string p1, ""

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->C(Ljava/lang/String;)V

    :goto_2f
    const-string p1, "rptVideoStartCostTime"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3, p3}, Lcom/huawei/hms/ads/cz;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    if-eqz p1, :cond_29

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->C(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->F(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(I)V

    :cond_29
    const-string p1, "rptFeedbackAction"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/huawei/hms/ads/cz;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;ILcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)V
    .registers 12

    if-eqz p4, :cond_16

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_16

    :cond_9
    new-instance v1, Lcom/huawei/hms/ads/cz$2;

    move-object v6, p0

    move-object v4, p1

    move v5, p2

    move-object v2, p3

    move-object v3, p4

    invoke-direct/range {v1 .. v6}, Lcom/huawei/hms/ads/cz$2;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;Ljava/lang/String;ILandroid/content/Context;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    :cond_16
    :goto_16
    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->C(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    if-eqz p2, :cond_22

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->F(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(I)V

    :cond_22
    const-string p1, "rptArLandingPageResult"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3, p3}, Lcom/huawei/hms/ads/cz;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
    .registers 13

    new-instance v0, Lcom/huawei/hms/ads/cz$1;

    move-object v6, p0

    move-object v3, p1

    move-object v4, p2

    move v2, p3

    move v1, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/huawei/hms/ads/cz$1;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 11

    new-instance v0, Lcom/huawei/hms/ads/cz$6;

    move-object v5, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/huawei/hms/ads/cz$6;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 11

    new-instance v0, Lcom/huawei/hms/ads/cz$5;

    move-object v5, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/huawei/hms/ads/cz$5;-><init>(Ljava/lang/String;Ljava/lang/String;JLandroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 8

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    invoke-virtual {v0, p5}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->C(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    invoke-virtual {v0, p3, p4}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(J)V

    invoke-virtual {v0, p6}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->V(Ljava/lang/String;)V

    if-eqz p5, :cond_2b

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->F(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(I)V

    :cond_2b
    const-string p1, "rptExLinkedEvent"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3, p3}, Lcom/huawei/hms/ads/cz;->I(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/cz;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method private static I(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "TT;>;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ipc/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/d;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method private static V(Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)I
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->f()I

    move-result v0

    const/4 v1, -0x2

    if-ne v0, v1, :cond_1e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->F(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x2710

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/2addr v1, v0

    :cond_18
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->i()I

    move-result v0

    add-int/2addr v0, v1

    goto :goto_2c

    :cond_1e
    const/16 v1, 0x1ee

    if-ne v0, v1, :cond_2c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->l()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_2c

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_2c
    :goto_2c
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->I(I)V

    return v0
.end method

.method private static V(JLjava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;
    .registers 8

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;->V(J)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;->V(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;->S(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;->I(I)V

    invoke-virtual {v0, p5}, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;->V(I)V

    invoke-virtual {v0, p6}, Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;->Code(Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)V

    return-object v0
.end method

.method private static V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "TT;>;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.cz.AnonymousClass1 (com.huawei.hms.ads.cz$1)
.class final Lcom/huawei/hms/ads/cz$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic B:Ljava/lang/String;

.field final synthetic C:Landroid/content/Context;

.field final synthetic Code:I

.field final synthetic I:Ljava/lang/String;

.field final synthetic V:I

.field final synthetic Z:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V
    .registers 7

    iput p1, p0, Lcom/huawei/hms/ads/cz$1;->Code:I

    iput p2, p0, Lcom/huawei/hms/ads/cz$1;->V:I

    iput-object p3, p0, Lcom/huawei/hms/ads/cz$1;->I:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/cz$1;->Z:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/hms/ads/cz$1;->B:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/hms/ads/cz$1;->C:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    iget v1, p0, Lcom/huawei/hms/ads/cz$1;->Code:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(I)V

    iget v1, p0, Lcom/huawei/hms/ads/cz$1;->V:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->V(I)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$1;->I:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$1;->Z:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Z(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$1;->B:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->B(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$1;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "rptInnerErrorEvent"

    invoke-static {v1, v3, v0, v2, v2}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.cz.AnonymousClass2 (com.huawei.hms.ads.cz$2)
.class final Lcom/huawei/hms/ads/cz$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic B:Landroid/content/Context;

.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field final synthetic I:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

.field final synthetic Z:I


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;Ljava/lang/String;ILandroid/content/Context;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/hms/ads/cz$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput-object p2, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    iput-object p3, p0, Lcom/huawei/hms/ads/cz$2;->I:Ljava/lang/String;

    iput p4, p0, Lcom/huawei/hms/ads/cz$2;->Z:I

    iput-object p5, p0, Lcom/huawei/hms/ads/cz$2;->B:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/hms/ads/cz$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_b5

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aj()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->V(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->V(Ljava/util/List;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ap()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code(Z)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cz$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->am()Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v0

    if-eqz v0, :cond_b5

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->c()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->C(J)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->V()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code(J)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Z()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->I(J)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->C()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->B(J)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->I()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->V(J)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->g()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->F(J)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->I(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v0

    if-eqz v0, :cond_b5

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->Code()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->Code(J)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->V()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->V(J)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->c()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->c(J)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->d()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->d(J)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->e()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->e(J)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code(Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;)V

    :cond_b5
    iget-object v0, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-static {v0}, Lcom/huawei/hms/ads/cz;->Code(Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)I

    move-result v6

    iget-object v0, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object v4, p0, Lcom/huawei/hms/ads/cz$2;->I:Ljava/lang/String;

    iget v5, p0, Lcom/huawei/hms/ads/cz$2;->Z:I

    iget-object v7, p0, Lcom/huawei/hms/ads/cz$2;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    const-string v3, "loadAd"

    invoke-static/range {v1 .. v7}, Lcom/huawei/hms/ads/cz;->Code(JLjava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$2;->B:Landroid/content/Context;

    const-string v2, "apistatistics"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3, v3}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.cz.AnonymousClass3 (com.huawei.hms.ads.cz$3)
.class final Lcom/huawei/hms/ads/cz$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic B:Ljava/lang/String;

.field final synthetic C:I

.field final synthetic Code:Ljava/util/Map;

.field final synthetic F:Landroid/content/Context;

.field final synthetic I:J

.field final synthetic S:I

.field final synthetic V:J

.field final synthetic Z:J


# direct methods
.method public constructor <init>(Ljava/util/Map;JJJLjava/lang/String;IILandroid/content/Context;)V
    .registers 12

    iput-object p1, p0, Lcom/huawei/hms/ads/cz$3;->Code:Ljava/util/Map;

    iput-wide p2, p0, Lcom/huawei/hms/ads/cz$3;->V:J

    iput-wide p4, p0, Lcom/huawei/hms/ads/cz$3;->I:J

    iput-wide p6, p0, Lcom/huawei/hms/ads/cz$3;->Z:J

    iput-object p8, p0, Lcom/huawei/hms/ads/cz$3;->B:Ljava/lang/String;

    iput p9, p0, Lcom/huawei/hms/ads/cz$3;->C:I

    iput p10, p0, Lcom/huawei/hms/ads/cz$3;->S:I

    iput-object p11, p0, Lcom/huawei/hms/ads/cz$3;->F:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    iget-object v0, p0, Lcom/huawei/hms/ads/cz$3;->Code:Ljava/util/Map;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_69

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lcom/huawei/hms/ads/cz$3;->Code:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v4, v1

    :cond_1e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v6

    if-nez v6, :cond_1e

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_41
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/huawei/openalliance/ad/inter/data/d;

    if-nez v6, :cond_50

    goto :goto_41

    :cond_50
    instance-of v7, v6, Lcom/huawei/openalliance/ad/inter/data/c;

    if-eqz v7, :cond_61

    move-object v7, v6

    check-cast v7, Lcom/huawei/openalliance/ad/inter/data/c;

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/inter/data/c;->k_()Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v8

    if-eqz v8, :cond_61

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/inter/data/c;->k_()Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v4

    :cond_61
    invoke-interface {v6}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_41

    :cond_69
    move-object v0, v1

    move-object v2, v0

    move-object v4, v2

    :cond_6c
    if-nez v4, :cond_73

    new-instance v4, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-direct {v4}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;-><init>()V

    :cond_73
    move-object v11, v4

    invoke-virtual {v11, v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code(Ljava/util/List;)V

    invoke-virtual {v11, v2}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->V(Ljava/util/List;)V

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v0

    iget-wide v2, p0, Lcom/huawei/hms/ads/cz$3;->V:J

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->Code(J)V

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v0

    iget-wide v2, p0, Lcom/huawei/hms/ads/cz$3;->I:J

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->V(J)V

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v0

    iget-wide v2, p0, Lcom/huawei/hms/ads/cz$3;->Z:J

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->c(J)V

    iget-wide v2, p0, Lcom/huawei/hms/ads/cz$3;->I:J

    iget-wide v4, p0, Lcom/huawei/hms/ads/cz$3;->V:J

    sub-long/2addr v2, v4

    iget-object v8, p0, Lcom/huawei/hms/ads/cz$3;->B:Ljava/lang/String;

    iget v9, p0, Lcom/huawei/hms/ads/cz$3;->C:I

    iget v10, p0, Lcom/huawei/hms/ads/cz$3;->S:I

    const-string v7, "loadAd"

    move-wide v5, v2

    invoke-static/range {v5 .. v11}, Lcom/huawei/hms/ads/cz;->Code(JLjava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/hms/ads/cz$3;->F:Landroid/content/Context;

    const-string v3, "apistatistics"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v0, v1, v1}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.cz.AnonymousClass4 (com.huawei.hms.ads.cz$4)
.class final Lcom/huawei/hms/ads/cz$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic B:I

.field final synthetic C:I

.field final synthetic Code:Ljava/util/Map;

.field final synthetic I:J

.field final synthetic S:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

.field final synthetic Z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/Map;Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;JLjava/lang/String;IILandroid/content/Context;)V
    .registers 9

    iput-object p1, p0, Lcom/huawei/hms/ads/cz$4;->Code:Ljava/util/Map;

    iput-object p2, p0, Lcom/huawei/hms/ads/cz$4;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    iput-wide p3, p0, Lcom/huawei/hms/ads/cz$4;->I:J

    iput-object p5, p0, Lcom/huawei/hms/ads/cz$4;->Z:Ljava/lang/String;

    iput p6, p0, Lcom/huawei/hms/ads/cz$4;->B:I

    iput p7, p0, Lcom/huawei/hms/ads/cz$4;->C:I

    iput-object p8, p0, Lcom/huawei/hms/ads/cz$4;->S:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    iget-object v0, p0, Lcom/huawei/hms/ads/cz$4;->Code:Ljava/util/Map;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_7c

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lcom/huawei/hms/ads/cz$4;->Code:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_1d

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_40
    :goto_40
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/inter/data/d;

    if-nez v5, :cond_4f

    goto :goto_40

    :cond_4f
    invoke-interface {v5}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    instance-of v6, v5, Lcom/huawei/openalliance/ad/inter/data/c;

    if-eqz v6, :cond_40

    check-cast v5, Lcom/huawei/openalliance/ad/inter/data/c;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/c;->k_()Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v6

    if-eqz v6, :cond_40

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/c;->k_()Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v5

    if-eqz v5, :cond_40

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->p()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-lez v10, :cond_40

    iget-object v6, p0, Lcom/huawei/hms/ads/cz$4;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->p()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->a(J)V

    goto :goto_40

    :cond_7c
    move-object v0, v1

    move-object v2, v0

    :cond_7e
    iget-object v3, p0, Lcom/huawei/hms/ads/cz$4;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v3, v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code(Ljava/util/List;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cz$4;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->V(Ljava/util/List;)V

    iget-wide v3, p0, Lcom/huawei/hms/ads/cz$4;->I:J

    iget-object v6, p0, Lcom/huawei/hms/ads/cz$4;->Z:Ljava/lang/String;

    iget v7, p0, Lcom/huawei/hms/ads/cz$4;->B:I

    iget v8, p0, Lcom/huawei/hms/ads/cz$4;->C:I

    iget-object v9, p0, Lcom/huawei/hms/ads/cz$4;->V:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    const-string v5, "loadAd"

    invoke-static/range {v3 .. v9}, Lcom/huawei/hms/ads/cz;->Code(JLjava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)Lcom/huawei/openalliance/ad/beans/inner/ApiStatisticsReq;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/hms/ads/cz$4;->S:Landroid/content/Context;

    const-string v3, "apistatistics"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v0, v1, v1}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.cz.AnonymousClass5 (com.huawei.hms.ads.cz$5)
.class final Lcom/huawei/hms/ads/cz$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic I:J

.field final synthetic V:Ljava/lang/String;

.field final synthetic Z:Landroid/content/Context;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JLandroid/content/Context;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/hms/ads/cz$5;->Code:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/hms/ads/cz$5;->V:Ljava/lang/String;

    iput-wide p3, p0, Lcom/huawei/hms/ads/cz$5;->I:J

    iput-object p5, p0, Lcom/huawei/hms/ads/cz$5;->Z:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$5;->Code:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$5;->V:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Z(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/huawei/hms/ads/cz$5;->I:J

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->V(J)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(I)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$5;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "rptDynamicLoaderResult"

    invoke-static {v1, v3, v0, v2, v2}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.cz.AnonymousClass6 (com.huawei.hms.ads.cz$6)
.class final Lcom/huawei/hms/ads/cz$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic B:Landroid/content/Context;

.field final synthetic Code:Ljava/lang/String;

.field final synthetic I:I

.field final synthetic V:Ljava/lang/String;

.field final synthetic Z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Landroid/content/Context;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/hms/ads/cz$6;->Code:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/hms/ads/cz$6;->V:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/hms/ads/cz$6;->I:I

    iput-object p4, p0, Lcom/huawei/hms/ads/cz$6;->Z:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/hms/ads/cz$6;->B:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$6;->Code:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$6;->V:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Z(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/hms/ads/cz$6;->I:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(I)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$6;->Z:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->B(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/cz$6;->B:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "rptDynamicLoaderResult"

    invoke-static {v1, v3, v0, v2, v2}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method
