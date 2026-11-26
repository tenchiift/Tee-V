###### Class com.huawei.openalliance.ad.uriaction.q (com.huawei.openalliance.ad.uriaction.q)
.class public abstract Lcom/huawei/openalliance/ad/uriaction/q;
.super Ljava/lang/Object;


# instance fields
.field protected B:Lcom/huawei/hms/ads/jq;

.field private Code:Ljava/lang/String;

.field protected I:Landroid/content/Context;

.field private V:Lcom/huawei/openalliance/ad/uriaction/q;

.field protected Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Code:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Code:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/hms/ads/jq;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/q;->B:Lcom/huawei/hms/ads/jq;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/uriaction/q;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/q;->V:Lcom/huawei/openalliance/ad/uriaction/q;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Code:Ljava/lang/String;

    return-void
.end method

.method public abstract Code()Z
.end method

.method public I()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Code:Ljava/lang/String;

    if-nez v0, :cond_c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/uriaction/q;->V:Lcom/huawei/openalliance/ad/uriaction/q;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v0

    :cond_c
    return-object v0
.end method

.method public V()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->V:Lcom/huawei/openalliance/ad/uriaction/q;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method
