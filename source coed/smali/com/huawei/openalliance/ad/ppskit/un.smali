###### Class com.huawei.openalliance.ad.ppskit.un (com.huawei.openalliance.ad.ppskit.un)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/un;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/uq;


# static fields
.field private static final a:Ljava/lang/String; = "BaseEventReporter"

.field private static final b:I = 0xdbba0


# instance fields
.field private c:Landroid/content/Context;

.field private d:Lcom/huawei/openalliance/ad/ppskit/kb;

.field private e:Lcom/huawei/openalliance/ad/ppskit/wz;

.field private f:Lcom/huawei/openalliance/ad/ppskit/kg;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un;->c:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/r;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/r;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/un;->e:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/un;->f:Lcom/huawei/openalliance/ad/ppskit/kg;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/un;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/un;->c:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)Ljava/util/List;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V
    .registers 6

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/un;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_1b

    :cond_d
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Z)V
    .registers 12

    if-eqz p1, :cond_30

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/un;->f(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_30

    :cond_d
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un;->c:Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->l()I

    move-result v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->V()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->k()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->U()Ljava/lang/String;

    move-result-object v7

    move v8, p2

    invoke-virtual/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_30
    :goto_30
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/un;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/un;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->e(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/Runnable;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/dj;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dj;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->b()Ljava/util/concurrent/Executor;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ">;)V"
        }
    .end annotation

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_43

    :cond_7
    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_b
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->a()Ljava/lang/Class;

    move-result-object v2

    if-nez p2, :cond_31

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->u()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    goto :goto_32

    :cond_31
    move-object v4, p2

    :goto_32
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->v()J

    move-result-wide v5

    const-wide/16 v8, 0x1

    add-long/2addr v5, v8

    move-object v3, p1

    invoke-interface/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/kb;->a(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Z)V

    move-object p1, v3

    goto :goto_b

    :cond_43
    :goto_43
    return-void
.end method

.method private a(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_12

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_9

    goto :goto_12

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->a()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kb;->a(Ljava/lang/Class;Ljava/util/List;)V

    :cond_12
    :goto_12
    return-void
.end method

.method private a(Ljava/util/List;Ljava/util/ArrayList;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResultV2;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1a
    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResultV2;

    if-eqz p3, :cond_1a

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResultV2;->a()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_30
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private a(Ljava/util/Map;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;I)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    invoke-interface {p1, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-static {p6}, Lcom/huawei/openalliance/ad/ppskit/un;->a(I)Z

    move-result v0

    if-eqz v0, :cond_26

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->v()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->e(J)V

    invoke-static {p6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->h(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->g(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_25
    return-void

    :cond_26
    invoke-virtual {p3, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Z)V

    return-void
.end method

.method private static a(I)Z
    .registers 2

    const/16 v0, 0xc8

    if-eq v0, p0, :cond_e

    const/16 v0, 0x259

    if-eq v0, p0, :cond_e

    const/16 v0, 0x263

    if-eq v0, p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z
    .registers 1

    if-eqz p0, :cond_8

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    if-nez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p2, :cond_52

    :try_start_3
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->V()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_52

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_52

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_52

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz p1, :cond_13

    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_25} :catch_2b
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_25} :catch_29

    if-eqz v2, :cond_13

    const/4 v0, 0x1

    goto :goto_52

    :catch_29
    move-exception v1

    goto :goto_2d

    :catch_2b
    move-exception v1

    goto :goto_43

    :goto_2d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isDiscard, Exception:"

    :goto_3b
    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_52

    :goto_43
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isDiscard, RuntimeException:"

    goto :goto_3b

    :cond_52
    :goto_52
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->c()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "isDiscard:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", eventType:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", contentId:"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_71

    const/4 p1, 0x0

    goto :goto_75

    :cond_71
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p1

    :goto_75
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method private a(Ljava/util/Map;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;",
            ")Z"
        }
    .end annotation

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_2
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->a()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->c()Ljava/util/List;

    move-result-object v3

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->b()Ljava/lang/Integer;

    move-result-object v4
    :try_end_18
    .catchall {:try_start_2 .. :try_end_18} :catchall_74

    if-eqz v4, :cond_34

    :try_start_1a
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->b()Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    if-nez p3, :cond_34

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_2b
    .catchall {:try_start_1a .. :try_end_2b} :catchall_2f

    move-object v4, p0

    move-object v6, p2

    goto/16 :goto_ae

    :catchall_2f
    move-exception v0

    move-object p1, v0

    move-object v4, p0

    goto/16 :goto_b6

    :cond_34
    :try_start_34
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p3
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_74

    if-eqz p3, :cond_4a

    :try_start_3a
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p3

    if-eqz p3, :cond_4a

    const-string p3, "no result"

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p2, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V
    :try_end_49
    .catchall {:try_start_3a .. :try_end_49} :catchall_2f

    return v1

    :cond_4a
    :try_start_4a
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p3

    if-nez p3, :cond_8d

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_54
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7d

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResultV2;

    if-eqz v0, :cond_77

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResultV2;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResultV2;->b()I

    move-result v10
    :try_end_6a
    .catchall {:try_start_4a .. :try_end_6a} :catchall_74

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    :try_start_6d
    invoke-direct/range {v4 .. v10}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/util/Map;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;I)V

    goto :goto_7a

    :catchall_71
    move-exception v0

    :goto_72
    move-object p1, v0

    goto :goto_b6

    :catchall_74
    move-exception v0

    move-object v4, p0

    goto :goto_72

    :cond_77
    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    :goto_7a
    move-object p1, v5

    move-object p2, v6

    goto :goto_54

    :cond_7d
    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, p1, v7, v3}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/util/List;Ljava/util/ArrayList;Ljava/util/List;)V

    goto :goto_ae

    :cond_8d
    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_94
    :goto_94
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_ae

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;

    if-eqz p2, :cond_94

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;->b()I

    move-result v10

    invoke-direct/range {v4 .. v10}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/util/Map;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;I)V

    goto :goto_94

    :cond_ae
    :goto_ae
    invoke-direct {p0, v7}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/util/List;)V

    const/4 p1, 0x0

    invoke-direct {p0, v6, p1, v8}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V
    :try_end_b5
    .catchall {:try_start_6d .. :try_end_b5} :catchall_71

    return v2

    :goto_b6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "BaseEventReporter"

    const-string p3, "dealEventRsp err, %s"

    invoke-static {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/un;)Lcom/huawei/openalliance/ad/ppskit/wz;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/un;->e:Lcom/huawei/openalliance/ad/ppskit/wz;

    return-object p0
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/uu$a;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/wp;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/wp;-><init>(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/wr;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/wr;-><init>(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 8

    if-nez p1, :cond_c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->c()Ljava/lang/String;

    move-result-object p1

    const-string p2, "fail to add event to cache"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addEventToCache, event:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " showId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->k()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " reqId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->V()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", contentId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_3f

    const/4 v2, 0x0

    goto :goto_43

    :cond_3f
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    :goto_43
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un;->c:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Ljava/lang/String;Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->a()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kb;->a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_68

    const/4 v0, 0x1

    goto :goto_69

    :cond_68
    const/4 v0, 0x0

    :goto_69
    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/un;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Ljava/lang/String;)V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/un;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->f()Z

    move-result p0

    return p0
.end method

.method private c(Ljava/lang/String;)Z
    .registers 8

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    return v2

    :cond_c
    const/4 v1, 0x1

    :try_start_d
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/un;->c:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v3

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/jw;->bh()Ljava/util/HashSet;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_3f

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_31
    .catchall {:try_start_d .. :try_end_31} :catchall_35

    if-eqz v4, :cond_21

    const/4 v0, 0x1

    goto :goto_40

    :catchall_35
    move-exception v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "isInBlackList, Exception:"

    invoke-static {v4, v3, v0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3f
    const/4 v0, 0x0

    :goto_40
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v2

    aput-object p1, v5, v1

    const-string p1, "isInBlackList, result: %s, eventType: %s"

    invoke-static {v3, p1, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private d(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p1, ""

    return-object p1

    :cond_9
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/constant/bk;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_20
    return-object v0
.end method

.method private e(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->a()Ljava/lang/Class;

    move-result-object v1

    const/16 v2, 0x32

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kb;->a(Ljava/lang/Class;I)Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/un;->c:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/util/Collection;Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/un;->f:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {v3, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;

    move-result-object p1

    if-nez p1, :cond_27

    return-void

    :cond_27
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z

    move-result v2

    if-nez v2, :cond_40

    iget-object v2, p1, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->errorReason:Ljava/lang/String;

    if-eqz v2, :cond_32

    goto :goto_38

    :cond_32
    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_38
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)V

    return-void

    :cond_40
    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/util/Map;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z

    return-void
.end method

.method private f()Z
    .registers 8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/un;->d()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/32 v4, 0xdbba0

    cmp-long v6, v2, v4

    if-lez v6, :cond_16

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(J)V

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method private f(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "imp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "click"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_13

    :cond_11
    const/4 p1, 0x0

    return p1

    :cond_13
    :goto_13
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public abstract a()Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ">;"
        }
    .end annotation
.end method

.method public abstract a(J)V
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/un$5;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/un$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/un;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/un$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/un$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/un;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    if-eqz p2, :cond_1a

    if-eqz p3, :cond_b

    invoke-direct {p0, p1, p4}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p3

    if-eqz p3, :cond_b

    goto :goto_1a

    :cond_b
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    goto :goto_1a

    :cond_12
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/un$3;

    invoke-direct {p1, p0, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/un$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/un;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    :cond_1a
    :goto_1a
    return-void
.end method

.method public a(Ljava/lang/String;Z)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/un$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/un$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/un;ZLjava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public abstract b()Ljava/util/concurrent/Executor;
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    if-eqz p2, :cond_1d

    if-eqz p3, :cond_b

    invoke-direct {p0, p1, p4}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p3

    if-eqz p3, :cond_b

    goto :goto_1d

    :cond_b
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    goto :goto_1d

    :cond_12
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/un$4;

    invoke-direct {p1, p0, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/un$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/un;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_1d
    :goto_1d
    return-void
.end method

.method public abstract c()Ljava/lang/String;
.end method

.method public c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    if-eqz p2, :cond_15

    if-eqz p3, :cond_b

    invoke-direct {p0, p1, p4}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p3

    if-eqz p3, :cond_b

    goto :goto_15

    :cond_b
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    goto :goto_15

    :cond_12
    invoke-direct {p0, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_15
    :goto_15
    return-void
.end method

.method public abstract d()J
.end method

.method public e()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.un.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.un$1)
.class Lcom/huawei/openalliance/ad/ppskit/un$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/un;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/un;ZLjava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->a:Z

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/un;->e()Z

    move-result v0

    if-nez v0, :cond_2d

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->a:Z

    if-eqz v0, :cond_25

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uu;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/un;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Lcom/huawei/openalliance/ad/ppskit/un;)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uu;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Ljava/lang/String;)V

    goto :goto_25

    :catchall_23
    move-exception v0

    goto :goto_41

    :cond_25
    :goto_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/un;Ljava/lang/String;)V

    return-void

    :cond_2d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/un;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Lcom/huawei/openalliance/ad/ppskit/un;)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->a:Z

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/us;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/wz;Z)V
    :try_end_40
    .catchall {:try_start_0 .. :try_end_40} :catchall_23

    return-void

    :goto_41
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$1;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/un;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "onAnalysis.reportCachedEvents exception"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.un.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.un$2)
.class Lcom/huawei/openalliance/ad/ppskit/un$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/un;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/un;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/un$2;->b:Lcom/huawei/openalliance/ad/ppskit/un;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/un$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$2;->b:Lcom/huawei/openalliance/ad/ppskit/un;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$2;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/un;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.un.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.un$3)
.class Lcom/huawei/openalliance/ad/ppskit/un$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/un;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/un;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/un$3;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/un$3;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/un$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$3;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$3;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/un$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/un;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$3;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/un;->c(Lcom/huawei/openalliance/ad/ppskit/un;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$3;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Lcom/huawei/openalliance/ad/ppskit/un;Ljava/lang/String;)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.un.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.un$4)
.class Lcom/huawei/openalliance/ad/ppskit/un$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/un;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/un;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/un$4;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/un$4;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/un$4;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$4;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$4;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/un$4;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/un;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$4;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/un;->a(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/un$4;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$4;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Lcom/huawei/openalliance/ad/ppskit/un;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.un.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.un$5)
.class Lcom/huawei/openalliance/ad/ppskit/un$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/un;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/un;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/un$5;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/un$5;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/un$5;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uu;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$5;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/un;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/un$5;->c:Lcom/huawei/openalliance/ad/ppskit/un;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/un;->b(Lcom/huawei/openalliance/ad/ppskit/un;)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uu;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$5;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Ljava/util/List;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/un$5;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/un$5;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method
