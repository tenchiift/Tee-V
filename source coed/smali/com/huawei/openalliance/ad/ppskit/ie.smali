###### Class com.huawei.openalliance.ad.ppskit.ie (com.huawei.openalliance.ad.ppskit.ie)
.class public final Lcom/huawei/openalliance/ad/ppskit/ie;
.super Lcom/huawei/openalliance/ad/ppskit/ig;


# static fields
.field private static final d:Ljava/lang/String; = "BFEDbUpdateHelper"


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/id;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ig;-><init>(Lcom/huawei/openalliance/ad/ppskit/if;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->b:Ljava/util/List;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->c:Ljava/util/List;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/String;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ig;->a(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "BFEDbUpdateHelper"

    return-object v0
.end method

.method public c()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_17

    goto :goto_3f

    :cond_17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    :cond_3e
    return-object v0

    :cond_3f
    :goto_3f
    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic d()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/ig;->d()V

    return-void
.end method

.method public bridge synthetic e()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/ig;->e()V

    return-void
.end method
