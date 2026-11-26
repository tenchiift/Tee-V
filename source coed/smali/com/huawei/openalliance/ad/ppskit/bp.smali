###### Class com.huawei.openalliance.ad.ppskit.bp (com.huawei.openalliance.ad.ppskit.bp)
.class public Lcom/huawei/openalliance/ad/ppskit/bp;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final c:Ljava/lang/String; = "CmdBaseAdRequest"


# instance fields
.field protected b:J


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Ljava/util/Map;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_3

    goto :goto_36

    :cond_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_36

    :cond_a
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_12

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V

    :cond_36
    :goto_36
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/bp;->b:J

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/bp$1;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/bp$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/bp;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/huawei/android/hms/ppskit/d;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 5

    if-eqz p2, :cond_24

    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "adPreloadIntv"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->m()I

    move-result p2

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc9

    invoke-static {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_1c

    return-void

    :catchall_1c
    move-exception p1

    const-string p2, "CmdBaseAdRequest"

    const-string v0, "responseAdConfig "

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_24
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;JJJ)V
    .registers 8

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->a(J)V

    invoke-virtual {p1, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->j(J)V

    invoke-virtual {p1, p6, p7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->k(J)V

    return-void
.end method

.method public b()I
    .registers 2

    const/16 v0, 0xc

    return v0
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 6

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.bp.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.bp$1)
.class Lcom/huawei/openalliance/ad/ppskit/bp$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/huawei/android/hms/ppskit/d;

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/bp;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/bp;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->f:Lcom/huawei/openalliance/ad/ppskit/bp;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->d:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->e:Lcom/huawei/android/hms/ppskit/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->f:Lcom/huawei/openalliance/ad/ppskit/bp;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->d:Ljava/lang/String;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->e:Lcom/huawei/android/hms/ppskit/d;

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/bp;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return-void

    :catchall_10
    move-exception v0

    const-string v1, "CmdBaseAdRequest"

    const-string v2, "executeInNetworkThread exception"

    const/4 v3, 0x5

    invoke-static {v3, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->e:Lcom/huawei/android/hms/ppskit/d;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/bp$1;->f:Lcom/huawei/openalliance/ad/ppskit/bp;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, -0x1

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
