###### Class com.huawei.openalliance.ad.ppskit.uriaction.f (com.huawei.openalliance.ad.ppskit.uriaction.f)
.class public Lcom/huawei/openalliance/ad/ppskit/uriaction/f;
.super Lcom/huawei/openalliance/ad/ppskit/uriaction/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/uriaction/j;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;Ljava/util/Map;)V

    move-object p1, p0

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/uriaction/j;->a(Z)V

    return-void
.end method
