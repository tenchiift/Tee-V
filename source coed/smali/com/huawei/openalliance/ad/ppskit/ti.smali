###### Class com.huawei.openalliance.ad.ppskit.ti (com.huawei.openalliance.ad.ppskit.ti)
.class public Lcom/huawei/openalliance/ad/ppskit/ti;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ve;


# static fields
.field private static final a:Ljava/lang/String; = "EventProcessor"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/wz;

.field private c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private d:Lcom/huawei/openalliance/ad/ppskit/vd;

.field private e:Lcom/huawei/openalliance/ad/ppskit/kg;

.field private f:Lcom/huawei/openalliance/ad/ppskit/kl;

.field private g:Lcom/huawei/openalliance/ad/ppskit/kj;

.field private h:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->e:Lcom/huawei/openalliance/ad/ppskit/kg;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/te;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->d:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->f:Lcom/huawei/openalliance/ad/ppskit/kl;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/ad;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->g:Lcom/huawei/openalliance/ad/ppskit/kj;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->f:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "EventProcessor"

    if-nez v0, :cond_17

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "fail to create %s analysis event, not enable userInfo."

    invoke-static {v4, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_17
    :try_start_17
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;-><init>()V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_2b

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_2c

    :cond_2b
    const/4 v5, -0x1

    :goto_2c
    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(I)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->c(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/am;->bk()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->q(Ljava/lang/String;)V

    const-string v5, "pkg: %s, create event, type is : %s, rt : %d"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/am;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/am;->aS()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v6, v7, v1

    aput-object p1, v7, v2

    const/4 p1, 0x2

    aput-object p2, v7, p1

    invoke-static {v4, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_7a} :catch_81
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_7a} :catch_7b

    return-object v0

    :catch_7b
    const-string p1, "createAnalysisEvent error"

    invoke-static {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    :catch_81
    const-string p1, "createAnalysisEvent RuntimeException"

    invoke-static {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p1, :cond_c

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_32

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_32
    const/4 v3, 0x2

    if-ne p3, v3, :cond_40

    :goto_35
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4a

    :cond_40
    const/4 v3, 0x1

    if-ne p3, v3, :cond_4a

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_4a

    goto :goto_35

    :cond_4a
    :goto_4a
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private a(ILcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/ul;)V
    .registers 11

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_67

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_c

    return-void

    :cond_c
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v5, "EventProcessor"

    const-string v6, "onAdClick key: %s"

    invoke-static {v5, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/nt;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/nt;

    move-result-object v4

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v6

    invoke-virtual {v4, v6, v0}, Lcom/huawei/openalliance/ad/ppskit/nt;->a(ILjava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4c

    new-array v2, v3, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v3, "onAdClick key: %s report event"

    invoke-static {v5, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/ul;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->g()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->d(Ljava/lang/String;)V

    goto :goto_73

    :cond_4c
    new-array v4, v3, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v1, "onAdClick key: %s repeated event"

    invoke-static {v5, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->f:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->aI(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_65

    const-string v1, "repeatedClick"

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->c(Ljava/lang/String;)V

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/ul;)V

    :cond_65
    const/4 v1, 0x1

    goto :goto_73

    :cond_67
    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/ul;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/ul;->g()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->d(Ljava/lang/String;)V

    const-string v0, ""

    :goto_73
    const-string p2, "click"

    invoke-direct {p0, p2, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;ILjava/lang/String;Z)V

    return-void
.end method

.method private a(ILjava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V
    .registers 25

    move/from16 v0, p1

    move-object/from16 v3, p2

    move-object/from16 v9, p6

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto/16 :goto_e3

    :cond_12
    if-eqz p7, :cond_1b

    invoke-virtual/range {p7 .. p7}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(J)V

    :cond_1b
    const-string v10, "imp"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v11, 0x0

    if-eqz v1, :cond_aa

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(I)Z

    move-result v1

    if-eqz v1, :cond_aa

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v1, :cond_30

    goto/16 :goto_e3

    :cond_30
    invoke-direct {p0, v1, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    const/4 v13, 0x1

    new-array v4, v13, [Ljava/lang/Object;

    aput-object v12, v4, v11

    const-string v5, "EventProcessor"

    const-string v6, "onAdImp key: %s"

    invoke-static {v5, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/nt;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/nt;

    move-result-object v4

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v6

    invoke-virtual {v4, v6, v12}, Lcom/huawei/openalliance/ad/ppskit/nt;->a(ILjava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7e

    new-array v1, v13, [Ljava/lang/Object;

    aput-object v12, v1, v11

    const-string v4, "onAdImp key: %s report event"

    invoke-static {v5, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v1, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    invoke-direct/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    move-object v14, v3

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v1, v14}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_a8

    :cond_7e
    move-object v14, v3

    move-object v3, v2

    new-array v4, v13, [Ljava/lang/Object;

    aput-object v12, v4, v11

    const-string v6, "onAdImp key: %s repeated event"

    invoke-static {v5, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->f:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aI(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a7

    const-string v1, "repeatedImp"

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->c(Ljava/lang/String;)V

    move-object v2, v3

    const-string v3, "repeatedImp"

    move-object v1, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    invoke-direct/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    :cond_a7
    const/4 v11, 0x1

    :goto_a8
    move-object v3, v14

    goto :goto_da

    :cond_aa
    move-object v14, v3

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c9

    move-object v1, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move-object v3, v14

    invoke-direct/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_d8

    :cond_c9
    move-object v1, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move-object v3, v14

    invoke-direct/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    :goto_d8
    const-string v12, ""

    :goto_da
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e3

    invoke-direct {p0, v3, v0, v12, v11}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;ILjava/lang/String;Z)V

    :cond_e3
    :goto_e3
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 5

    if-eqz p1, :cond_57

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    const/16 v1, 0xc

    if-eq v0, v1, :cond_12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_12

    goto :goto_57

    :cond_12
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_57

    const-string v0, "imp"

    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_25

    goto :goto_57

    :cond_25
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->aH(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_57

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p2

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result p2

    if-nez p2, :cond_57

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "EventProcessor"

    const-string v1, "use Cached Content is %s "

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->d:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/vd;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_57
    :goto_57
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;

    move-result-object p1

    if-nez p1, :cond_7

    goto :goto_f

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    :goto_f
    return-void

    :cond_10
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$4;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/ul;)V
    .registers 12

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->b()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->e(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->c()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->e()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->l(Ljava/lang/String;)V

    :cond_26
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->e()Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onAdClick"

    const-string v4, "cacheAndReportEvent, clickSource: %s"

    invoke-static {v1, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->i()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_5a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->i()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_54

    goto :goto_5a

    :cond_54
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v1, v0, p1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_5f

    :cond_5a
    :goto_5a
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v1, v0, p1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :goto_5f
    const-string v1, "click"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_87

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/tc;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v3, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/tc;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->j()I

    move-result v4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->k()I

    move-result v5

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->l()I

    move-result v6

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->d()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul;->e()Ljava/lang/Integer;

    move-result-object v8

    invoke-interface/range {v3 .. v8}, Lcom/huawei/openalliance/ad/ppskit/vb;->a(IIILjava/lang/String;Ljava/lang/Integer;)V

    :cond_87
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_95

    const-string p2, "repeatedClick"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_98

    :cond_95
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Ljava/lang/String;)V

    :cond_98
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V
    .registers 14

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "EventProcessor"

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_11

    const-string v0, ""

    goto :goto_15

    :cond_11
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v0

    :goto_15
    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p2, v4, v1

    aput-object p3, v4, v2

    const/4 v5, 0x2

    aput-object p4, v4, v5

    const/4 v5, 0x3

    aput-object v0, v4, v5

    const/4 v0, 0x4

    aput-object p5, v4, v0

    const-string v0, "onAdImpEvent type: %s duration: %s ratio: %s showId: %s source: %s"

    invoke-static {v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_47

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    if-eq v0, v2, :cond_3e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    const/16 v4, 0x12

    if-ne v0, v4, :cond_47

    :cond_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->R()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i(Ljava/lang/String;)V

    :cond_47
    if-eqz p3, :cond_50

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {p1, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(J)V

    :cond_50
    if-eqz p4, :cond_59

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->c(I)V

    :cond_59
    if-eqz p5, :cond_62

    invoke-static {p5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->o(Ljava/lang/String;)V

    :cond_62
    const-string v0, "imp"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "supplementImp"

    if-nez v4, :cond_72

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_75

    :cond_72
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V

    :cond_75
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_81

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_bc

    :cond_81
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v4, :cond_bc

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v4

    if-eqz v4, :cond_bc

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_bc

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a6

    const/16 v4, 0xa

    goto :goto_a8

    :cond_a6
    const/16 v4, 0xb

    :goto_a8
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->n(Ljava/lang/String;)V

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v1

    const-string v1, "appStatus: %s"

    invoke-static {v3, v1, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_bc
    if-eqz p7, :cond_f0

    const-string v1, "add eventExtInfo data"

    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/tg;->e()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_d6

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ltz v3, :cond_d6

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->k(I)V

    :cond_d6
    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/tg;->d()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_e9

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ltz v3, :cond_e9

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->J(Ljava/lang/String;)V

    :cond_e9
    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/tg;->f()Ljava/lang/String;

    move-result-object p7

    invoke-virtual {p1, p7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->K(Ljava/lang/String;)V

    :cond_f0
    iget-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-static {p7, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p7

    if-eqz p6, :cond_10c

    invoke-virtual {p6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p6

    if-eqz p6, :cond_101

    goto :goto_10c

    :cond_101
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    xor-int/2addr p6, v2

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p7, p2, p1, p6, v1}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_116

    :cond_10c
    :goto_10c
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    xor-int/2addr p6, v2

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p7, p2, p1, p6, v1}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :goto_116
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_131

    iget-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G()Ljava/lang/String;

    move-result-object p7

    invoke-interface {p6, p7}, Lcom/huawei/openalliance/ad/ppskit/wz;->b(Ljava/lang/String;)V

    new-instance p6, Lcom/huawei/openalliance/ad/ppskit/tc;

    iget-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p6, p7, v1}, Lcom/huawei/openalliance/ad/ppskit/tc;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-interface {p6, p3, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/vb;->a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_131
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_13f

    const-string p3, "repeatedImp"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_142

    :cond_13f
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Ljava/lang/String;)V

    :cond_142
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->y(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->z(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p2, p3, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/ul;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->d(Lcom/huawei/openalliance/ad/ppskit/ul;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 11

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-object v1, p1

    move-object v3, p3

    move v5, p4

    invoke-interface/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    return-void
.end method

.method private a(Ljava/lang/String;JJIILjava/lang/String;)V
    .registers 21

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    const/4 v7, 0x1

    aput-object v0, v5, v7

    const/4 v0, 0x2

    aput-object v2, v5, v0

    const/4 v0, 0x3

    aput-object v3, v5, v0

    const/4 v0, 0x4

    aput-object v4, v5, v0

    const-string v0, "EventProcessor"

    const-string v2, "reportVideoPlayState eventType: %s startTime: %d, endtime: %d startProgress: %d endProgress: %d"

    invoke-static {v0, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_34

    return-void

    :cond_34
    move-wide v2, p2

    invoke-virtual {v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->b(J)V

    move-wide/from16 v4, p4

    invoke-virtual {v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->c(J)V

    move/from16 v7, p6

    invoke-virtual {v0, v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(I)V

    move/from16 v8, p7

    invoke-virtual {v0, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->b(I)V

    move-object/from16 v9, p8

    invoke-virtual {v0, v9}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->y(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V

    iget-object v9, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v10, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v9, v10, v0, v6, v11}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tc;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v9, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v0, v6, v9}, Lcom/huawei/openalliance/ad/ppskit/tc;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    move-object v1, p1

    move v6, v7

    move v7, v8

    invoke-interface/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/vb;->a(Ljava/lang/String;JJII)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V
    .registers 12

    if-nez p2, :cond_3

    return-void

    :cond_3
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->d()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->e()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->f()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->z()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->F()Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->B()Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->W()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tg;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/tg;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/tg;->b(Ljava/lang/String;)V

    :goto_2d
    move-object v1, p1

    move-object v8, v0

    move-object v0, p0

    goto :goto_33

    :cond_31
    const/4 v0, 0x0

    goto :goto_2d

    :goto_33
    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 19

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tg;)V
    .registers 14

    if-nez p1, :cond_3

    goto :goto_d

    :cond_3
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    :goto_d
    return-void

    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " install source="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "EventProcessor"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v1, v3

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 v3, 0x2

    aput-object p6, v1, v3

    const/4 v3, 0x3

    aput-object p7, v1, v3

    const-string v3, "reportInstallEvent type: %s source: %s agVerifyCode: %s installType: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_3e

    invoke-virtual {p2}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->m(Ljava/lang/String;)V

    :cond_3e
    if-eqz p3, :cond_47

    invoke-virtual {p3}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->l(Ljava/lang/String;)V

    :cond_47
    if-eqz p6, :cond_4c

    invoke-virtual {v0, p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->F(Ljava/lang/String;)V

    :cond_4c
    if-eqz p7, :cond_51

    invoke-virtual {v0, p7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G(Ljava/lang/String;)V

    :cond_51
    if-eqz p9, :cond_5a

    invoke-virtual {p9}, Lcom/huawei/openalliance/ad/ppskit/tg;->c()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->y(Ljava/lang/String;)V

    :cond_5a
    invoke-static {p8}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->I(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-static {p2, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p4, :cond_71

    invoke-interface {p2, p1, v0, p5, p3}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_71
    invoke-interface {p2, p1, v0, p5, p3}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZZLjava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    if-nez p1, :cond_3

    goto :goto_d

    :cond_3
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    :goto_d
    return-void

    :cond_e
    const-string v1, "download"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aG()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->y(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aH()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->z(Ljava/lang/String;)V

    :cond_2a
    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p6, v1, p1

    const/4 p1, 0x3

    aput-object p7, v1, p1

    const/4 p1, 0x4

    aput-object p3, v1, p1

    const/4 p1, 0x5

    aput-object p8, v1, p1

    const/4 p1, 0x6

    aput-object p9, v1, p1

    const-string p1, "EventProcessor"

    const-string v2, "reportDownloadOrOpenEvent type: %s source: %s reason: %s blockInfo: %s installActionSource: %s agVerifyCode: %s installType: %s"

    invoke-static {p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "source="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_63

    invoke-virtual {p2}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->l(Ljava/lang/String;)V

    :cond_63
    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->m(Ljava/lang/String;)V

    if-eqz p6, :cond_6f

    invoke-static {p6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->r(Ljava/lang/String;)V

    :cond_6f
    if-eqz p8, :cond_74

    invoke-virtual {v0, p8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->F(Ljava/lang/String;)V

    :cond_74
    if-eqz p9, :cond_79

    invoke-virtual {v0, p9}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G(Ljava/lang/String;)V

    :cond_79
    invoke-static {p10}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->I(Ljava/lang/String;)V

    if-eqz p7, :cond_a3

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->c()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->s(Ljava/lang/String;)V

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->d()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->t(Ljava/lang/String;)V

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->e()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->u(Ljava/lang/String;)V

    :cond_a3
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p4, :cond_bb

    invoke-interface {p1, p2, v0, p5, p3}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_bb
    invoke-interface {p1, p2, v0, p5, p3}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V
    .registers 19

    if-nez p1, :cond_3

    goto :goto_1e

    :cond_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/tf;->h(Ljava/lang/String;)I

    move-result v1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(ILjava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    :cond_1e
    :goto_1e
    return-void
.end method

.method private a(I)Z
    .registers 4

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v0, :cond_9

    if-ne p1, v1, :cond_7

    goto :goto_9

    :cond_7
    const/4 p1, 0x0

    return p1

    :cond_9
    :goto_9
    return v1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/lang/Integer;Z)Z
    .registers 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "EventProcessor"

    const-string v4, "isSupplementImp(), impSource= %s"

    invoke-static {v3, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ti;->v()Z

    move-result v1

    if-nez v1, :cond_14

    return v2

    :cond_14
    if-nez p2, :cond_17

    return v2

    :cond_17
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->a(Ljava/lang/Integer;)Z

    move-result p2

    if-nez p2, :cond_25

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->b(Ljava/lang/Integer;)Z

    move-result p1

    if-eqz p1, :cond_24

    goto :goto_25

    :cond_24
    return v0

    :cond_25
    :goto_25
    return v2
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;
    .registers 5

    if-eqz p1, :cond_4e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_7

    goto :goto_4e

    :cond_7
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->b(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->e(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->U()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->k()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->d(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->g()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->a(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->a(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->j()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->b(J)V

    return-object v0

    :cond_4e
    :goto_4e
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    if-eqz p1, :cond_24

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_24

    :cond_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_24

    :cond_1c
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    :cond_24
    :goto_24
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$6;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z
    .registers 6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->b()Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->b()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_12

    return v1

    :cond_12
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->a()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->c()Ljava/util/List;

    move-result-object p1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2f

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_2f

    const-string p1, "EventProcessor"

    const-string v0, "real time report failed"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_2f
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_36

    return v3

    :cond_36
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;

    if-eqz v0, :cond_3a

    const/16 v2, 0xc8

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEventResult;->b()I

    move-result v0

    if-eq v2, v0, :cond_3a

    return v3

    :cond_51
    return v1
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    new-array v1, p0, [Ljava/lang/Object;

    aput-object p1, v1, v0

    const-string p1, "EventProcessor"

    const-string v0, "fail to create %s event record"

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return p0

    :cond_10
    return v0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/ul;)Z
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ti;->v()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    if-eqz p1, :cond_32

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->a()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_32

    :cond_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->e()Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    if-nez p1, :cond_19

    return v0

    :cond_19
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0xc

    if-eq v2, v3, :cond_32

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v2, 0xd

    if-ne p1, v2, :cond_2a

    goto :goto_32

    :cond_2a
    const-string p1, "EventProcessor"

    const-string v1, "is need delay"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_32
    :goto_32
    return v1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/ti;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ti;->x()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aD()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->s(Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/ul;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$5;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/ul;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ti;->w()I

    move-result p1

    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;J)V

    return-void
.end method

.method private c(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bg()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-string v1, "EventProcessor"

    const-string v4, "onAdRecallReport, eventType:%s, recallSource:%s"

    invoke-static {v1, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-ne v0, v3, :cond_2a

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/ay;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    :cond_2a
    return-void
.end method

.method private static c(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z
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

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/kg;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->e:Lcom/huawei/openalliance/ad/ppskit/kg;

    return-object p0
.end method

.method private d(Lcom/huawei/openalliance/ad/ppskit/ul;)V
    .registers 6

    const-string v0, "click"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_d7

    :cond_e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->h()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->h()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(J)V

    :cond_1f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    if-eqz v0, :cond_c8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->e()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_3a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->e()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(Ljava/lang/Integer;)V

    :cond_3a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->f()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_4f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->f()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->b(Ljava/lang/Integer;)V

    :cond_4f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->g()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_64

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->H(Ljava/lang/String;)V

    :cond_64
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->d()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_7d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->d()Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(F)V

    :cond_7d
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_96

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->l(I)V

    :cond_96
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->b()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_af

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->b()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->m(I)V

    :cond_af
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->c()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_c8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ul;->f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->c()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->n(I)V

    :cond_c8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_d7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->h(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(ILcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/ul;)V

    :cond_d7
    :goto_d7
    return-void
.end method

.method private d(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$7;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    return-void
.end method

.method private e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "EventProcessor"

    if-eqz v0, :cond_f

    const-string p1, "event is null"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_1f

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const-string p1, "fail to create %s event record"

    invoke-static {v2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->f:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    if-nez v0, :cond_31

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const-string p1, "fail to create %s event record, not enable userInfo."

    invoke-static {v2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :cond_31
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->q(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/wz;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->B()Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bm()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->v(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->w(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aq()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->h(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->E(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->D(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aR()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_c8

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->p(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c8

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i(I)V

    :cond_c8
    const-string v1, "imp"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d8

    const-string v1, "supplementImp"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e1

    :cond_d8
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->au()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->C(Ljava/lang/String;)V

    :cond_e1
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_fd

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aq()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v3

    aput-object v1, v5, v4

    const-string p1, "create event, type is : %s, rt : %d"

    invoke-static {v2, p1, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_fd
    return-object v0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/wz;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    return-object p0
.end method

.method private f(Ljava/lang/String;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_64

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aT()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_64

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/tf;->h(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v2, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v5, "EventProcessor"

    const-string v6, "vastMonitor, key: %s"

    invoke-static {v5, v6, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/nt;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/nt;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v3

    invoke-virtual {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/nt;->a(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_64

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p1, v0, v4

    const-string p1, "event %s has reported"

    invoke-static {v5, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_50
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v0

    if-nez v0, :cond_57

    goto :goto_64

    :cond_57
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-static {v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_64
    :goto_64
    return-void
.end method

.method private v()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bi()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;

    move-result-object v0

    :goto_a
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;)Z

    move-result v0

    return v0
.end method

.method private w()I
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->g:Lcom/huawei/openalliance/ad/ppskit/kj;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kj;->a()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->g:Lcom/huawei/openalliance/ad/ppskit/kj;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/kj;->b()I

    move-result v1

    const/4 v2, 0x0

    if-ltz v0, :cond_13

    if-lez v1, :cond_13

    if-lt v0, v1, :cond_16

    :cond_13
    const/16 v1, 0x7d0

    const/4 v0, 0x0

    :cond_16
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cq;->a(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v2

    const-string v1, "EventProcessor"

    const-string v2, "clk millis: %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private x()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->as()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->as()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object v0
.end method

.method public a(II)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(IILjava/util/List;)V

    return-void
.end method

.method public a(IILjava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "userclose"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const-string v8, "onAdClose"

    if-eqz v5, :cond_59

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->E()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_40

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v2, v5, v7

    const-string v2, "fullDoseKeyWords: %s"

    invoke-static {v8, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_40
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->F()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_59

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v9, v6, [Ljava/lang/Object;

    aput-object v5, v9, v7

    const-string v5, "fullDoseKeyWordsType: %s"

    invoke-static {v8, v5, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_59
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_85

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v5

    if-eqz v5, :cond_66

    goto :goto_85

    :cond_66
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    if-ne v5, v9, :cond_85

    const/4 v5, 0x0

    :goto_71
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v5, v9, :cond_85

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v3, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_71

    :cond_85
    :goto_85
    invoke-virtual {v3}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a9

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_a9

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_95
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_95

    :cond_a9
    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_bc

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v0, v2, v7

    const-string v0, "selectedKeyWords: %s"

    invoke-static {v8, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_bc
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_cf

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v0, v2, v7

    const-string v0, "selectedKeyWordsType: %s"

    invoke-static {v8, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_cf
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->e(I)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f(I)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(Ljava/util/List;)V

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->b(Ljava/util/List;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2, v1, v7, v3}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/wz;->c(Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tc;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/tc;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/vb;->a(IILjava/util/List;)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V

    return-void
.end method

.method public a(IILjava/util/List;Ljava/lang/Boolean;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Boolean;",
            ")V"
        }
    .end annotation

    if-eqz p4, :cond_15

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    if-eqz p4, :cond_15

    new-instance p4, Lcom/huawei/openalliance/ad/ppskit/tc;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p4, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tc;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-interface {p4, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/vb;->a(IILjava/util/List;)V

    return-void

    :cond_15
    invoke-virtual {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(IILjava/util/List;)V

    return-void
.end method

.method public a(IJ)V
    .registers 6

    const-string v0, "webclose"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->g(I)V

    invoke-virtual {v1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, p2, v1, p3}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(ILjava/lang/String;)V
    .registers 8

    const-string v0, "adPreCheck"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v2, v3, v0

    const-string v0, "EventProcessor"

    const-string v2, "onPreCheckResult result: %d contentid: %s"

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2d
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_36

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->p(Ljava/lang/String;)V

    :cond_36
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->n(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(JILcom/huawei/openalliance/ad/ppskit/tg;)V
    .registers 14

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "phyImp"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v8, p4

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void
.end method

.method public a(JJII)V
    .registers 16

    const-string v1, "playBtnPause"

    const/4 v8, 0x0

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public a(JJIILjava/lang/String;)V
    .registers 17

    const-string v1, "interactEnd"

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    move v6, p5

    move v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V
    .registers 4

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->f()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->Z()Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/Integer;Z)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "supplementImp"

    :goto_12
    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void

    :cond_16
    const-string v0, "imp"

    goto :goto_12
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ul;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/ul;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Lcom/huawei/openalliance/ad/ppskit/ul;)V

    return-void

    :cond_d
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->d(Lcom/huawei/openalliance/ad/ppskit/ul;)V

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 13

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v1, "appOpen"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZZLjava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/vb;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/vb;->b()V

    return-void
.end method

.method public a(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 13

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "install"

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v8, p3

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p2, v0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/vb;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/vb;->a()V

    return-void
.end method

.method public a(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tg;)V
    .registers 15

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "installFail"

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v8, p3

    move-object v9, p4

    invoke-direct/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void
.end method

.method public a(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    const/4 v4, 0x1

    const/4 v5, 0x0

    const-string v1, "install"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p2, v0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/vb;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/vb;->a()V

    return-void
.end method

.method public a(Ljava/lang/Integer;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 19

    const/4 v5, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v1, "downloadPause"

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZZLjava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 18

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v1, "downloadCancel"

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v7, p3

    move-object v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    invoke-direct/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZZLjava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 17

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "downloadstart"

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v8, p3

    move-object v9, p4

    move-object/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZZLjava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/Long;Ljava/lang/Boolean;)V
    .registers 7

    const-string v0, "showstart"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(J)V

    :cond_16
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p2, :cond_36

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_2c

    goto :goto_36

    :cond_2c
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, p2, v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_36
    :goto_36
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, p2, v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(Ljava/lang/Long;Ljava/lang/Integer;)V
    .registers 12

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v1, "phyImp"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void
.end method

.method public a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Ljava/lang/String;)V
    .registers 18

    invoke-static/range {p7 .. p7}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tg;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/tg;-><init>()V

    move-object/from16 v1, p7

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tg;->b(Ljava/lang/String;)V

    :goto_10
    move-object v9, v0

    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    goto :goto_10

    :goto_14
    const/4 v0, 0x1

    invoke-direct {p0, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/Integer;Z)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v2, "supplementImp"

    :goto_1d
    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v1 .. v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void

    :cond_29
    const-string v2, "imp"

    goto :goto_1d
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    .registers 11

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZZ)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZZ)V
    .registers 14

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$10;

    move-object v1, p0

    move-object v4, p1

    move-object v2, p2

    move v5, p3

    move v7, p4

    move v6, p5

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ti$10;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;ZZZ)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 7

    if-nez p1, :cond_3

    goto :goto_d

    :cond_3
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    :goto_d
    return-void

    :cond_e
    if-eqz p2, :cond_17

    invoke-virtual {p2}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->j(Ljava/lang/String;)V

    :cond_17
    if-eqz p3, :cond_20

    invoke-virtual {p3}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->k(Ljava/lang/String;)V

    :cond_20
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-static {p2, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p2

    const-string p3, "intentSuccess"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p2, p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/vb;

    move-result-object p1

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/vb;->a(Ljava/lang/String;)V

    return-void

    :cond_42
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p2, p1, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    const-string v0, "adRewarded"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    invoke-direct {p0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_39

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_39

    :cond_d
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object p1

    if-nez p1, :cond_14

    return-void

    :cond_14
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p2

    if-eqz p3, :cond_2f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p2, p3, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_2f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p2, p3, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_39
    :goto_39
    const-string p1, "EventProcessor"

    const-string p2, "param is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/vn;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/am;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/vn;",
            ")V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$8;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ti$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vn;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "EventProcessor"

    const-string v1, "userclose"

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-void

    :cond_f
    const/4 v1, 0x1

    const/4 v3, 0x0

    :try_start_11
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v6

    if-nez v6, :cond_56

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_25
    :goto_25
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_56

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;

    if-eqz v6, :cond_25

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->b()I

    move-result v7

    if-eq v1, v7, :cond_43

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->b()I

    move-result v7

    const/4 v8, 0x3

    if-ne v8, v7, :cond_25

    goto :goto_43

    :catchall_41
    move-exception p1

    goto :goto_b6

    :cond_43
    :goto_43
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->a()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->c()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_56
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_69

    const-string p1, "onAdClose, selectedKeyWords: %s"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v1, [Ljava/lang/Object;

    aput-object v6, v7, v3

    invoke-static {v0, p1, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_69
    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_7c

    const-string p1, "onAdClose, selectedKeyWordsType: %s"

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v1, [Ljava/lang/Object;

    aput-object v6, v7, v3

    invoke-static {v0, p1, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7c
    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->e(I)V

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f(I)V

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(Ljava/util/List;)V

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->b(Ljava/util/List;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p1

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, v5, v2, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5}, Lcom/huawei/openalliance/ad/ppskit/wz;->c(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/tc;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p1, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/tc;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-interface {p1, v3, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/vb;->a(IILjava/util/List;)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V
    :try_end_b5
    .catchall {:try_start_11 .. :try_end_b5} :catchall_41

    return-void

    :goto_b6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    const-string p1, "onAdClose error, %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Z)V
    .registers 5

    if-eqz p1, :cond_5

    const-string p1, "soundClickOff"

    goto :goto_7

    :cond_5
    const-string p1, "soundClickOn"

    :goto_7
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    return-void

    :cond_12
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public b()V
    .registers 3

    const/4 v0, 0x0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/Long;Ljava/lang/Boolean;)V

    return-void
.end method

.method public b(II)V
    .registers 6

    const-string v0, "easterEggClose"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->e(I)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, p2, v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/wz;->c(Ljava/lang/String;)V

    return-void
.end method

.method public b(JJII)V
    .registers 16

    const-string v1, "playPause"

    const/4 v8, 0x0

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V
    .registers 3

    const-string v0, "easterEggImp"

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public b(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 13

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "installStart"

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v8, p3

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string v1, "installStart"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/Integer;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 19

    const/4 v5, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v1, "downloadFail"

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZZLjava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 18

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v1, "download"

    const/4 v4, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v7, p3

    move-object v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    invoke-direct/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZZLjava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 17

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "downloadResume"

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v8, p3

    move-object v9, p4

    move-object/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ZZLjava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    .registers 12

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$9;

    move-object v1, p0

    move-object v6, p1

    move-object v2, p2

    move v5, p3

    move v3, p4

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ti$9;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/am;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "positiveFeedback"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_49

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_21
    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;

    if-eqz v3, :cond_21

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->b()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_21

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->c()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_21

    :cond_49
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    const/4 v3, 0x1

    const-string v4, "EventProcessor"

    const/4 v5, 0x0

    if-nez p1, :cond_60

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v6, v3, [Ljava/lang/Object;

    aput-object p1, v6, v5

    const-string p1, "onAdPositiveFeedback, selectedKeyWords: %s"

    invoke-static {v4, p1, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_60
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_73

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v5

    const-string p1, "onAdPositiveFeedback, selectedKeyWordsType: %s"

    invoke-static {v4, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_73
    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->e(I)V

    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f(I)V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a(Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->b(Ljava/util/List;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object p1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, v0, v1, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public c()V
    .registers 6

    const-string v0, "imp"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public c(JJII)V
    .registers 16

    const-string v1, "playEnd"

    const/4 v8, 0x0

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V
    .registers 3

    const-string v0, "interactImp"

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)V

    return-void
.end method

.method public c(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 13

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "installFail"

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v8, p3

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    const/4 v4, 0x1

    const/4 v5, 0x1

    const-string v1, "installFail"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d()V
    .registers 10

    const v7, -0x1b207

    const/4 v8, 0x0

    const-string v1, "playStart"

    const-wide/32 v2, -0x1b207

    const-wide/32 v4, -0x1b207

    const v6, -0x1b207

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public e()V
    .registers 10

    const v7, -0x1b207

    const/4 v8, 0x0

    const-string v1, "playBtnStart"

    const-wide/32 v2, -0x1b207

    const-wide/32 v4, -0x1b207

    const v6, -0x1b207

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public f()V
    .registers 10

    const v7, -0x1b207

    const/4 v8, 0x0

    const-string v1, "rePlay"

    const-wide/32 v2, -0x1b207

    const-wide/32 v4, -0x1b207

    const v6, -0x1b207

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public g()V
    .registers 10

    const v7, -0x1b207

    const/4 v8, 0x0

    const-string v1, "easterEggEnd"

    const-wide/32 v2, -0x1b207

    const-wide/32 v4, -0x1b207

    const v6, -0x1b207

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public h()V
    .registers 10

    const v7, -0x1b207

    const/4 v8, 0x0

    const-string v1, "playResume"

    const-wide/32 v2, -0x1b207

    const-wide/32 v4, -0x1b207

    const v6, -0x1b207

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public i()V
    .registers 10

    const v7, -0x1b207

    const/4 v8, 0x0

    const-string v1, "linkedContinuePlay"

    const-wide/32 v2, -0x1b207

    const-wide/32 v4, -0x1b207

    const v6, -0x1b207

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;JJIILjava/lang/String;)V

    return-void
.end method

.method public j()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    const-string v2, "webopen"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public k()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    const-string v2, "webloadfinish"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public l()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ti$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public m()V
    .registers 5

    const-string v0, "response"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public n()V
    .registers 5

    const-string v0, "adLoaded"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public o()V
    .registers 9

    const-string v0, "serve"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const-string v2, "EventProcessor"

    if-eqz v0, :cond_27

    const-string v0, "serve monitor is empty, cancel report ad serve event."

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->h(Ljava/lang/String;)I

    move-result v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const-string v7, "onAdServe key: %s"

    invoke-static {v2, v7, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    invoke-static {v5, v3}, Lcom/huawei/openalliance/ad/ppskit/nt;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/nt;

    move-result-object v3

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v5

    invoke-virtual {v3, v5, v0}, Lcom/huawei/openalliance/ad/ppskit/nt;->a(ILjava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7d

    new-array v3, v4, [Ljava/lang/Object;

    aput-object v0, v3, v6

    const-string v0, "onAdServe key: %s report  event"

    invoke-static {v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2, v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/uq;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_7d
    new-array v1, v4, [Ljava/lang/Object;

    aput-object v0, v1, v6

    const-string v0, "onAdServe key: %s don\'t report event"

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public p()V
    .registers 5

    const-string v0, "clickPlay"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->h:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->b:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public q()V
    .registers 2

    const-string v0, "vastFirstQuart"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->f(Ljava/lang/String;)V

    return-void
.end method

.method public r()V
    .registers 2

    const-string v0, "vastMidPoint"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->f(Ljava/lang/String;)V

    return-void
.end method

.method public s()V
    .registers 2

    const-string v0, "vastThirdQuart"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->f(Ljava/lang/String;)V

    return-void
.end method

.method public t()V
    .registers 2

    const-string v0, "vastPlayStart"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->f(Ljava/lang/String;)V

    return-void
.end method

.method public u()V
    .registers 2

    const-string v0, "vastPlayComplete"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->f(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ti$1)
.class Lcom/huawei/openalliance/ad/ppskit/ti$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$1;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$1;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jy;->d(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.ti$10)
.class Lcom/huawei/openalliance/ad/ppskit/ti$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/am;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Z

.field final synthetic e:Z

.field final synthetic f:Z

.field final synthetic g:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;ZZZ)V
    .registers 8

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->g:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->a:Lcom/huawei/openalliance/ad/ppskit/am;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->c:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->d:Z

    iput-boolean p6, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->e:Z

    iput-boolean p7, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->f:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, "EventProcessor"

    const-string v1, "exception"

    :try_start_4
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->g:Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->a:Lcom/huawei/openalliance/ad/ppskit/am;

    invoke-static {v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13

    goto :goto_6f

    :cond_13
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v3, :cond_21

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aq()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->h(I)V

    goto :goto_21

    :catchall_1f
    move-exception v1

    goto :goto_70

    :cond_21
    :goto_21
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->q(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->g:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->g:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-static {v3, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->a:Lcom/huawei/openalliance/ad/ppskit/am;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->d:Z

    if-eqz v4, :cond_60

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->e:Z

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v1, v3, v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/uq;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_65

    :cond_60
    const-string v2, "do not report this event"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_65
    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->f:Z

    if-eqz v2, :cond_6f

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$10;->c:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Z)V
    :try_end_6f
    .catchall {:try_start_4 .. :try_end_6f} :catchall_1f

    :cond_6f
    :goto_6f
    return-void

    :goto_70
    const-string v2, "onAnalysis.addEventToCache exception"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x5

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.ti$2)
.class Lcom/huawei/openalliance/ad/ppskit/ti$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$2;->a:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$2;->a:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$2;->a:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Ljava/lang/String;Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$2;->a:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$2;->a:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v1

    const-string v2, "exception"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$2;->a:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Z)V
    :try_end_33
    .catchall {:try_start_0 .. :try_end_33} :catchall_34

    return-void

    :catchall_34
    move-exception v0

    const-string v1, "EventProcessor"

    const-string v2, "onAnalysis.onCacheEventReport exception"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.ti$3)
.class Lcom/huawei/openalliance/ad/ppskit/ti$3;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$3;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$3;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$3;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    if-nez v0, :cond_10

    const-string v0, "EventProcessor"

    const-string v1, "contentRecord is null, can\'t report HA show event"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$3;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Lcom/huawei/openalliance/ad/ppskit/ti;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$3;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$3;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$3;->a:Ljava/lang/String;

    const-string v4, "$DisplayAd"

    invoke-static {v1, v0, v4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/m;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.ti$4)
.class Lcom/huawei/openalliance/ad/ppskit/ti$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$4;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$4;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$4;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$4;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$4;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$4;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/PostBackEvent;)V

    :cond_1d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.ti$5)
.class Lcom/huawei/openalliance/ad/ppskit/ti$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/ul;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/ul;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$5;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$5;->a:Lcom/huawei/openalliance/ad/ppskit/ul;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$5;->a:Lcom/huawei/openalliance/ad/ppskit/ul;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ul;->a(Ljava/lang/Long;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$5;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$5;->a:Lcom/huawei/openalliance/ad/ppskit/ul;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/ul;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.ti$6)
.class Lcom/huawei/openalliance/ad/ppskit/ti$6;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$6;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$6;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$6;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    if-nez v0, :cond_10

    const-string v0, "EventProcessor"

    const-string v1, "contentRecord is null, can\'t report HA show event"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$6;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Lcom/huawei/openalliance/ad/ppskit/ti;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$6;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$6;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$6;->a:Ljava/lang/String;

    const-string v4, "$ObtainAdAward"

    invoke-static {v1, v0, v4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/m;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.ti$7)
.class Lcom/huawei/openalliance/ad/ppskit/ti$7;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$7;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$7;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$7;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    if-nez v0, :cond_10

    const-string v0, "EventProcessor"

    const-string v1, "contentRecord is null, can\'t report HA show event"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$7;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->c(Lcom/huawei/openalliance/ad/ppskit/ti;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$7;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$7;->b:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$7;->a:Ljava/lang/String;

    const-string v4, "$ClickAd"

    invoke-static {v1, v0, v4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/m;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.ti$8)
.class Lcom/huawei/openalliance/ad/ppskit/ti$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/vn;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vn;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->d:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->c:Lcom/huawei/openalliance/ad/ppskit/vn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "exception"

    :try_start_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->a:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_31

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/am;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->d:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v4, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v3

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_26

    goto :goto_5a

    :cond_26
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->q(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :catchall_2f
    move-exception v0

    goto :goto_5b

    :cond_31
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->d:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/util/Collection;Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->d:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->d(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->b:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z

    move-result v1

    if-eqz v1, :cond_5a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->d:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)Z

    move-result v0

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$8;->c:Lcom/huawei/openalliance/ad/ppskit/vn;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vn;->a()V
    :try_end_5a
    .catchall {:try_start_2 .. :try_end_5a} :catchall_2f

    :cond_5a
    :goto_5a
    return-void

    :goto_5b
    const-string v1, "EventProcessor"

    const-string v2, "onRealTimeAnalysis exception"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.ti$9)
.class Lcom/huawei/openalliance/ad/ppskit/ti$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/am;

.field final synthetic b:Z

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic d:Z

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti;Lcom/huawei/openalliance/ad/ppskit/am;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->f:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->a:Lcom/huawei/openalliance/ad/ppskit/am;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->b:Z

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->d:Z

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "exception"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->f:Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->a:Lcom/huawei/openalliance/ad/ppskit/am;

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;)Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_55

    :cond_11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->a:Lcom/huawei/openalliance/ad/ppskit/am;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->f:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ti;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->f:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/ti;->e(Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-static {v3, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/up;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uq;

    move-result-object v0

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->b:Z

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/uq;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9;->d:Z

    if-eqz v1, :cond_55

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ti$9$1;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti$9$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ti$9;Lcom/huawei/openalliance/ad/ppskit/uq;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V
    :try_end_52
    .catchall {:try_start_2 .. :try_end_52} :catchall_53

    return-void

    :catchall_53
    move-exception v0

    goto :goto_56

    :cond_55
    :goto_55
    return-void

    :goto_56
    const-string v1, "EventProcessor"

    const-string v2, "onThirdPartException onAnalysis.addEventToCache exception"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ti.AnonymousClass9.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ti$9$1)
.class Lcom/huawei/openalliance/ad/ppskit/ti$9$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/uq;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ti$9;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ti$9;Lcom/huawei/openalliance/ad/ppskit/uq;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/ti$9;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9$1;->a:Lcom/huawei/openalliance/ad/ppskit/uq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9$1;->a:Lcom/huawei/openalliance/ad/ppskit/uq;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ti$9$1;->b:Lcom/huawei/openalliance/ad/ppskit/ti$9;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/ti$9;->e:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uq;->a(Ljava/lang/String;Z)V

    return-void
.end method
