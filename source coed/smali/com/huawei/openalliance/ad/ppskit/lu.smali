###### Class com.huawei.openalliance.ad.ppskit.lu (com.huawei.openalliance.ad.ppskit.lu)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/lu;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/mc;


# instance fields
.field protected a:Lcom/huawei/openalliance/ad/ppskit/mc;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/mc;)Lcom/huawei/openalliance/ad/ppskit/mc;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lu;->a:Lcom/huawei/openalliance/ad/ppskit/mc;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lu;->a:Lcom/huawei/openalliance/ad/ppskit/mc;

    return-object v0
.end method
