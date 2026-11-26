###### Class com.huawei.openalliance.ad.uriaction.FaParams (com.huawei.openalliance.ad.uriaction.FaParams)
.class public Lcom/huawei/openalliance/ad/uriaction/FaParams;
.super Ljava/lang/Object;


# instance fields
.field private hwChannelId:Ljava/lang/String;

.field private prdPkgName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/FaParams;->prdPkgName:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/uriaction/FaParams;->hwChannelId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/FaParams;->hwChannelId:Ljava/lang/String;

    return-object v0
.end method

.method public I()Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/FaParams;->prdPkgName:Ljava/lang/String;

    return-object v0
.end method
