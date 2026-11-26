###### Class com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiAdSourceInfo (com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiAdSourceInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdSourceInfo;
.super Ljava/lang/Object;


# instance fields
.field private dp:I

.field private n:Ljava/lang/String;

.field private u:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdSourceInfo;->u:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdSourceInfo;->dp:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdSourceInfo;->u:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdSourceInfo;->n:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdSourceInfo;->n:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdSourceInfo;->dp:I

    return v0
.end method
