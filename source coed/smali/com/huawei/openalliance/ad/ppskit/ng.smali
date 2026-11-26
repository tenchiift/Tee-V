###### Class com.huawei.openalliance.ad.ppskit.ng (com.huawei.openalliance.ad.ppskit.ng)
.class public Lcom/huawei/openalliance/ad/ppskit/ng;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/huawei/openalliance/ad/ppskit/nc;

.field private final b:I

.field private final c:Lcom/huawei/openalliance/ad/ppskit/nb;

.field private final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/nc;ILcom/huawei/openalliance/ad/ppskit/nb;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->a:Lcom/huawei/openalliance/ad/ppskit/nc;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->b:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->c:Lcom/huawei/openalliance/ad/ppskit/nb;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/nc;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->a:Lcom/huawei/openalliance/ad/ppskit/nc;

    return-object v0
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->b:I

    return v0
.end method

.method public c()Lcom/huawei/openalliance/ad/ppskit/nb;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->c:Lcom/huawei/openalliance/ad/ppskit/nb;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->d:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HttpResponse{header="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->a:Lcom/huawei/openalliance/ad/ppskit/nc;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", body="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ng;->c:Lcom/huawei/openalliance/ad/ppskit/nb;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
