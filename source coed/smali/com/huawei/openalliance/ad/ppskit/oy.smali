###### Class com.huawei.openalliance.ad.ppskit.oy (com.huawei.openalliance.ad.ppskit.oy)
.class public Lcom/huawei/openalliance/ad/ppskit/oy;
.super Lcom/huawei/openalliance/ad/ppskit/ox;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ox;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "text/plain"

    return-object v0
.end method

.method public a(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
