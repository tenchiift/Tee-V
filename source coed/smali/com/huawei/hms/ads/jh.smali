###### Class com.huawei.hms.ads.jh (com.huawei.hms.ads.jh)
.class public Lcom/huawei/hms/ads/jh;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;-><init>()V

    if-eqz p0, :cond_5b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Z()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->B(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->C(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->al()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->L(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ao()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aA()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(J)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->c(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aM()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->B(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->I()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Z)V

    :cond_5b
    return-object v0
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    const-string v0, "reportShowStartEvent"

    invoke-static {p0, v0, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;)V
    .registers 11

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V
    .registers 9

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(I)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(I)V

    invoke-static {p8}, Lcom/huawei/openalliance/ad/utils/ad;->Code([I)Z

    move-result p2

    if-nez p2, :cond_32

    array-length p2, p8

    const/4 p3, 0x1

    if-le p2, p3, :cond_32

    const/4 p2, 0x0

    aget p2, p8, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/Integer;)V

    aget p2, p8, p3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->L(Ljava/lang/Integer;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->L(Landroid/content/Context;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->a(Ljava/lang/Integer;)V

    :cond_32
    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/String;)V

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/Integer;)V

    invoke-virtual {p1, p7}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/String;)V

    if-eqz p6, :cond_72

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/Integer;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->V()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->F(Ljava/lang/Integer;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->I()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->a(Ljava/lang/String;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Z()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->b(Ljava/lang/Integer;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->S()Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Ljava/lang/Float;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->B()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->c(Ljava/lang/Integer;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->C()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->d(Ljava/lang/Integer;)V

    :cond_72
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/Long;)V

    const-string p2, "rptClickEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILjava/lang/String;)V
    .registers 7

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(I)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(I)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/String;)V

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/Integer;)V

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/Long;)V

    const-string p2, "rptClickEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILjava/lang/String;[I)V
    .registers 8

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(I)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(I)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/String;)V

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/Integer;)V

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/String;)V

    invoke-static {p7}, Lcom/huawei/openalliance/ad/utils/ad;->Code([I)Z

    move-result p2

    if-nez p2, :cond_3f

    array-length p2, p7

    const/4 p3, 0x1

    if-le p2, p3, :cond_3f

    const/4 p2, 0x0

    aget p2, p7, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/Integer;)V

    aget p2, p7, p3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->L(Ljava/lang/Integer;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->L(Landroid/content/Context;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->a(Ljava/lang/Integer;)V

    :cond_3f
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/Long;)V

    const-string p2, "rptClickEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V
    .registers 8

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(I)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(I)V

    invoke-static {p7}, Lcom/huawei/openalliance/ad/utils/ad;->Code([I)Z

    move-result p2

    if-nez p2, :cond_32

    array-length p2, p7

    const/4 p3, 0x1

    if-le p2, p3, :cond_32

    const/4 p2, 0x0

    aget p2, p7, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/Integer;)V

    aget p2, p7, p3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->L(Ljava/lang/Integer;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->L(Landroid/content/Context;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->a(Ljava/lang/Integer;)V

    :cond_32
    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/String;)V

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/String;)V

    if-eqz p5, :cond_6b

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/Integer;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->V()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->F(Ljava/lang/Integer;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->I()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->a(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Z()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->b(Ljava/lang/Integer;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->S()Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Ljava/lang/Float;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->B()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->c(Ljava/lang/Integer;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->C()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->d(Ljava/lang/Integer;)V

    :cond_6b
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/Long;)V

    const-string p2, "rptClickEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;Ljava/lang/String;)V
    .registers 15

    const/4 v0, 0x0

    new-array v8, v0, [I

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v7, p5

    invoke-static/range {v1 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;Ljava/lang/String;[I)V
    .registers 15

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v6, p5

    move-object v7, p6

    invoke-static/range {v0 .. v7}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method private static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/util/List;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(I)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(I)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Ljava/util/List;)V

    invoke-static {p5}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_16

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Ljava/lang/String;)V

    :cond_16
    const-string p2, "rptCloseEvt"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V
    .registers 6

    new-instance v0, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {v0}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    const/4 p2, 0x1

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLcom/huawei/hms/ads/jg;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/jg;)V
    .registers 4

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLcom/huawei/hms/ads/jg;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/jg;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLcom/huawei/hms/ads/jg;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Integer;)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/Integer;)V

    const-string p2, "rptAppOpenEvt"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/Integer;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/String;)V

    const-string p2, "rptAppInstallEvt"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Long;Ljava/lang/Boolean;)V
    .registers 8

    new-instance v0, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {v0}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p2

    invoke-virtual {p2, p4}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p2

    invoke-virtual {p2, p5}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p2

    invoke-virtual {p2, p6}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/jg$a;

    const/4 p2, 0x0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLcom/huawei/hms/ads/jg;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 7

    new-instance v0, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {v0}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    invoke-virtual {v0, p3}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    invoke-virtual {v0, p4}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    invoke-virtual {v0, p5}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    const/4 p2, 0x0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLcom/huawei/hms/ads/jg;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, v0}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;IILjava/lang/String;ILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V
    .registers 20

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v10, p8

    invoke-static/range {v0 .. v10}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;IILjava/lang/String;ILjava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;IILjava/lang/String;ILjava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V
    .registers 11

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(I)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(I)V

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/String;)V

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/Integer;)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p1, p7}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/String;)V

    invoke-virtual {p1, p8}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/Long;)V

    invoke-virtual {p1, p9}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Ljava/lang/Boolean;)V

    if-eqz p10, :cond_53

    invoke-virtual {p10}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/Integer;)V

    invoke-virtual {p10}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->V()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->F(Ljava/lang/Integer;)V

    invoke-virtual {p10}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->I()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->a(Ljava/lang/String;)V

    invoke-virtual {p10}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Z()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->b(Ljava/lang/Integer;)V

    invoke-virtual {p10}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->S()Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Ljava/lang/Float;)V

    invoke-virtual {p10}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->B()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->c(Ljava/lang/Integer;)V

    invoke-virtual {p10}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->C()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->d(Ljava/lang/Integer;)V

    :cond_53
    const-string p2, "rptClickEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 12

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Long;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Long;Ljava/lang/Boolean;)V
    .registers 7

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->B(Ljava/lang/Integer;)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->C(Ljava/lang/Integer;)V

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/Long;)V

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Ljava/lang/Boolean;)V

    const-string p2, "rptIntentOpenEvt"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/String;)V

    const-string p2, "reportShowStartEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 8

    new-instance v0, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {v0}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p2

    invoke-virtual {p2, p4}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p2

    invoke-virtual {p2, p5}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p2

    invoke-virtual {p2, p6}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    const/4 p2, 0x0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLcom/huawei/hms/ads/jg;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 7

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/Long;)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Ljava/lang/Long;)V

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Ljava/lang/Integer;)V

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/Integer;)V

    const-string p2, "rptVideoStateEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 8

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/Long;)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Ljava/lang/Long;)V

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Ljava/lang/Integer;)V

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/Integer;)V

    invoke-virtual {p1, p7}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/String;)V

    const-string p2, "rptVideoStateEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    const-string v0, "event"

    if-eqz p2, :cond_c

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/String;)V

    goto :goto_11

    :cond_c
    const-string p2, "on ad rewarded, customData is null"

    invoke-static {v0, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_11
    if-eqz p3, :cond_17

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->F(Ljava/lang/String;)V

    goto :goto_1c

    :cond_17
    const-string p2, "on ad rewarded, userId is null"

    invoke-static {v0, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1c
    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/String;)V

    const-string p2, "adOnRewarded"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/List;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;I)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/util/List;)V

    const-string p2, "rptFeedbackEvt"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Z)V

    const-string p2, "rptSoundBtnEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method private static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLcom/huawei/hms/ads/jg;)V
    .registers 5

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLcom/huawei/hms/ads/jg;Ljava/lang/String;)V

    return-void
.end method

.method private static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLcom/huawei/hms/ads/jg;Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_a

    const-string p0, "EvtProcessor"

    const-string p1, "on ad show, ad data is null"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Z)V

    if-eqz p3, :cond_7b

    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->S()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_20

    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->S()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/String;)V

    :cond_20
    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->Code()Ljava/lang/Long;

    move-result-object p2

    if-eqz p2, :cond_2d

    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->Code()Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Ljava/lang/Long;)V

    :cond_2d
    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->V()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_3a

    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->V()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Ljava/lang/Integer;)V

    :cond_3a
    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->I()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_47

    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->I()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->V(Ljava/lang/Integer;)V

    :cond_47
    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->Z()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_54

    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->Z()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D(Ljava/lang/String;)V

    :cond_54
    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->B()Ljava/lang/Long;

    move-result-object p2

    if-eqz p2, :cond_61

    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->B()Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Z(Ljava/lang/Long;)V

    :cond_61
    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->C()Ljava/lang/Boolean;

    move-result-object p2

    if-eqz p2, :cond_6e

    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->C()Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->Code(Ljava/lang/Boolean;)V

    :cond_6e
    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->F()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_7b

    invoke-virtual {p3}, Lcom/huawei/hms/ads/jg;->F()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->d(Ljava/lang/String;)V

    :cond_7b
    invoke-static {p4}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_84

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Ljava/lang/String;)V

    :cond_84
    const-string p2, "reportShowEvent"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method private static Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->u()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ipc/h;->Code(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p0

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    const-string v0, "rptAdServe"

    invoke-static {p0, v0, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method

.method public static V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 3

    invoke-static {p1}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S(Ljava/lang/String;)V

    const-string p2, "rptVastProgress"

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;)V

    return-void
.end method
