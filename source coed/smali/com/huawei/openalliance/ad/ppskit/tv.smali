###### Class com.huawei.openalliance.ad.ppskit.tv (com.huawei.openalliance.ad.ppskit.tv)
.class public Lcom/huawei/openalliance/ad/ppskit/tv;
.super Lcom/huawei/openalliance/ad/ppskit/tb;


# static fields
.field private static final e:Ljava/lang/String; = "PlacementPreloadProcessor"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tb;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;)V

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 12

    const-string v0, "PlacementPreloadProcessor"

    if-nez p2, :cond_11

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->c:Lcom/huawei/openalliance/ad/ppskit/vm;

    const/16 p2, 0x1f3

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vm;->a(I)V

    const-string p1, "response is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->h()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/tb;->b(Ljava/lang/String;Ljava/util/List;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_27

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->c:Lcom/huawei/openalliance/ad/ppskit/vm;

    const/16 v2, 0x320

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/vm;->a(I)V

    goto :goto_2d

    :cond_27
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->c:Lcom/huawei/openalliance/ad/ppskit/vm;

    const/4 v3, 0x0

    invoke-interface {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/vm;->a(Ljava/util/Map;Ljava/util/Map;)V

    :goto_2d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bn(Ljava/lang/String;)J

    move-result-wide v2

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bc(Ljava/lang/String;)I

    move-result v4

    int-to-long v4, v4

    const-wide/32 v6, 0xea60

    mul-long v4, v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v2

    cmp-long v8, v6, v4

    if-gez v8, :cond_65

    const-string p2, "AR Preload request time limit, timeInter="

    const-string v1, ", lastTime="

    invoke-static {p2, v4, v5, v1}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " callerPkg: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_65
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-interface {v1, p1, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;J)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sx;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->d:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;)V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/eg$a;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->d:Ljava/lang/String;

    invoke-direct {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/eg$a;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x3c

    const/4 v8, 0x1

    move-object v2, p1

    move-object v3, p2

    invoke-virtual/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/vl;IJZ)V

    return-void
.end method
