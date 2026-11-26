###### Class com.huawei.openalliance.ad.ppskit.ox (com.huawei.openalliance.ad.ppskit.ox)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/ox;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/pa;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/lang/Object;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;)",
            "Ljava/lang/String;"
        }
    .end annotation
.end method

.method public a(Ljava/lang/Object;Lcom/huawei/openalliance/ad/ppskit/ow;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;",
            "Lcom/huawei/openalliance/ad/ppskit/ow;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p2, :cond_5

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ow;->a(Ljava/lang/Object;)V

    :cond_5
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ox;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
