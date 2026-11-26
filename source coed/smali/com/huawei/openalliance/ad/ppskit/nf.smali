###### Class com.huawei.openalliance.ad.ppskit.nf (com.huawei.openalliance.ad.ppskit.nf)
.class public Lcom/huawei/openalliance/ad/ppskit/nf;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljava/lang/String;

.field private b:Lcom/huawei/openalliance/ad/ppskit/nc;

.field private c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nf;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/nc;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nf;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nf;->b:Lcom/huawei/openalliance/ad/ppskit/nc;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/nf;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nf;->a:Ljava/lang/String;

    return-object v0
.end method

.method public b()Lcom/huawei/openalliance/ad/ppskit/nc;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nf;->b:Lcom/huawei/openalliance/ad/ppskit/nc;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nf;->c:Ljava/lang/String;

    return-object v0
.end method
