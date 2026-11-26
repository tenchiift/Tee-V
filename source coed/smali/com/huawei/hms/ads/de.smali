###### Class com.huawei.hms.ads.de (com.huawei.hms.ads.de)
.class public Lcom/huawei/hms/ads/de;
.super Lcom/huawei/hms/ads/fz;

# interfaces
.implements Lcom/huawei/hms/ads/df;


# static fields
.field private static final V:Ljava/lang/String; = "com.huawei.hms.ads.de"


# instance fields
.field private I:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/augreality/views/a;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/fz;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/de;->I:Landroid/content/Context;

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/k;Lcom/huawei/openalliance/ad/utils/am;)V
    .registers 6

    if-nez p1, :cond_d

    sget-object p1, Lcom/huawei/hms/ads/de;->V:Ljava/lang/String;

    const-string v0, "loadImage imageInfo is null"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/utils/am;->Code()V

    return-void

    :cond_d
    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    const-wide/32 v1, 0x3200000

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->S()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz p1, :cond_40

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v1

    goto :goto_42

    :cond_40
    const/4 p1, 0x0

    move-object v1, p1

    :goto_42
    iget-object v2, p0, Lcom/huawei/hms/ads/de;->I:Landroid/content/Context;

    invoke-static {v2, v0, p1, v1, p2}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void
.end method

.method private V(Ljava/lang/String;)V
    .registers 11

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v1, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/huawei/hms/ads/de;->I:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x1

    move-object v5, p1

    invoke-static/range {v0 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;IILjava/lang/String;ILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/k;Lcom/huawei/openalliance/ad/utils/am;)V
    .registers 6

    sget-object v0, Lcom/huawei/hms/ads/de;->V:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkArImageHashAndLoad "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_1b

    const-string p1, "checkArImageHashAndLoad imageInfo is null"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1b
    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/de;->V(Lcom/huawei/openalliance/ad/inter/data/k;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void
.end method

.method public Code()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/de;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    new-instance v2, Ljava/util/HashMap;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(I)V

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/de;->V(Ljava/lang/String;)V

    :cond_1b
    const/4 v0, 0x1

    return v0
.end method

.method public V()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
