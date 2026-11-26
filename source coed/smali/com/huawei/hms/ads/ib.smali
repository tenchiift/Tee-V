###### Class com.huawei.hms.ads.ib (com.huawei.hms.ads.ib)
.class public abstract Lcom/huawei/hms/ads/ib;
.super Lcom/huawei/hms/ads/fz;

# interfaces
.implements Lcom/huawei/hms/ads/jc;


# instance fields
.field protected V:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/fz;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract C()Ljava/lang/String;
.end method

.method public Code()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "playStart"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public Code(JJJ)V
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_20

    cmp-long v2, p1, p5

    if-ltz v2, :cond_b

    goto :goto_20

    :cond_b
    sub-long p1, p5, p1

    cmp-long v2, p3, v0

    if-eqz v2, :cond_17

    cmp-long v2, p3, p5

    if-gez v2, :cond_17

    sub-long v0, p5, p3

    :cond_17
    move-wide p3, p1

    move-wide p5, v0

    iget-object p1, p0, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static/range {p1 .. p6}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;JJ)V

    :cond_20
    :goto_20
    return-void
.end method

.method public Code(JJJJ)V
    .registers 11

    move-wide v0, p1

    iget-object p1, p0, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    long-to-int p4, p5

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    long-to-int p4, p7

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    move-object p5, p3

    const-string p3, "playEnd"

    move-object p4, v0

    invoke-static/range {p1 .. p7}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public V()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "playResume"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public V(JJJJ)V
    .registers 11

    move-wide v0, p1

    iget-object p1, p0, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    long-to-int p4, p5

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    long-to-int p4, p7

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    move-object p5, p3

    const-string p3, "playPause"

    move-object p4, v0

    invoke-static/range {p1 .. p7}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method
