###### Class com.huawei.openalliance.ad.ppskit.hp (com.huawei.openalliance.ad.ppskit.hp)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/hp;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/huawei/openalliance/ad/ppskit/hp;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/hp;->a:Lcom/huawei/openalliance/ad/ppskit/hp;

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/hp;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/hp;->a:Lcom/huawei/openalliance/ad/ppskit/hp;

    return-void
.end method

.method public abstract a(Ljava/lang/String;)Z
.end method

.method public b(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/hp;->a:Lcom/huawei/openalliance/ad/ppskit/hp;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/hp;->a(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method
