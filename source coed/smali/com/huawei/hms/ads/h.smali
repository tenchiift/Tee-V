###### Class com.huawei.hms.ads.h (com.huawei.hms.ads.h)
.class public Lcom/huawei/hms/ads/h;
.super Ljava/lang/Object;


# instance fields
.field private I:Landroid/content/Context;

.field private V:Lcom/huawei/openalliance/ad/inter/data/m;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/m;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/hms/ads/h;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    iput-object p1, p0, Lcom/huawei/hms/ads/h;->I:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/h;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/hms/ads/h;->I:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_d
    return-void
.end method

.method public Code(JI)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/h;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/hms/ads/h;->I:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-static {v1, v0, p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V

    :cond_d
    return-void
.end method

.method public Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 12

    iget-object v0, p0, Lcom/huawei/hms/ads/h;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_11

    iget-object v1, p0, Lcom/huawei/hms/ads/h;->I:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-static/range {v1 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/hms/ads/h;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_c

    const-string p1, "AdEventProcessor"

    const-string v0, " native ad is empty"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    iget-object v1, p0, Lcom/huawei/hms/ads/h;->I:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/hms/ads/h;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_11

    iget-object v1, p0, Lcom/huawei/hms/ads/h;->I:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, p1

    move-object v6, p2

    invoke-static/range {v1 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public Code(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/h;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_e

    iget-object v1, p0, Lcom/huawei/hms/ads/h;->I:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2, v2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/util/List;)V

    :cond_e
    return-void
.end method

.method public V(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/h;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_e

    iget-object v1, p0, Lcom/huawei/hms/ads/h;->I:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2, v2, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/util/List;)V

    :cond_e
    return-void
.end method
