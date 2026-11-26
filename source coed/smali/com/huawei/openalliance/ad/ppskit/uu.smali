###### Class com.huawei.openalliance.ad.ppskit.uu (com.huawei.openalliance.ad.ppskit.uu)
.class public Lcom/huawei/openalliance/ad/ppskit/uu;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "ThirdMonitorReporter"

.field private static final b:Ljava/util/concurrent/Executor;


# instance fields
.field private c:Landroid/content/Context;

.field private d:Lcom/huawei/openalliance/ad/ppskit/kb;

.field private e:Lcom/huawei/openalliance/ad/ppskit/tp;

.field private f:Lcom/huawei/openalliance/ad/ppskit/kg;

.field private g:Lcom/huawei/openalliance/ad/ppskit/wz;

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/uu$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/xw;

    const-string v1, "ThirdMonitor-Event"

    invoke-direct {v7, v1}, Lcom/huawei/openalliance/ad/ppskit/xw;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-wide/16 v3, 0x3c

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/uu;->b:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uu;->c:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/r;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/r;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uu;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/tp;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uu;->e:Lcom/huawei/openalliance/ad/ppskit/tp;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uu;->f:Lcom/huawei/openalliance/ad/ppskit/kg;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uu;->g:Lcom/huawei/openalliance/ad/ppskit/wz;

    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Landroid/content/Context;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->G()Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    move-result-object p1

    if-nez p1, :cond_b

    return-object v0

    :cond_b
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_3d

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_3d

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_22
    :goto_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :cond_3c
    return-object p2

    :cond_3d
    return-object v0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;)V
    .registers 12

    if-nez p6, :cond_3

    return-void

    :cond_3
    move-object v0, p0

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p7, :cond_2f

    const-string v1, "httpCode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v1, p7, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->errorReason:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_32

    const-string v1, ", errorReason:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p7, p7, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->errorReason:Ljava/lang/String;

    :goto_2b
    invoke-virtual {v0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_32

    :cond_2f
    const-string p7, "httpCode:-1"

    goto :goto_2b

    :cond_32
    :goto_32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p7

    move-wide v2, p4

    move-object p4, p3

    move-object p3, p7

    move-object p7, p6

    move-wide p5, v2

    invoke-virtual/range {p0 .. p7}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
    .registers 10

    if-nez p4, :cond_3

    return-void

    :cond_3
    move-object v0, p0

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    move-wide v1, p5

    move-object p6, p4

    move-wide p4, v1

    invoke-virtual/range {p0 .. p6}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/uu;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uu;->b(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/uu;Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method private a(Ljava/lang/Runnable;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/dj;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dj;-><init>(Ljava/lang/Runnable;)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/uu;->b:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    const-string v9, "ThirdMonitorReporter"

    if-eqz p1, :cond_13e

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_13e

    :cond_10
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v10

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->b()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_137

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_34

    goto/16 :goto_137

    :cond_34
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->c()I

    move-result v12

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3c
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_133

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_12f

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    const/4 v7, 0x1

    aput-object v3, v5, v7

    const-string v3, "report third party event\uff0cexcute origin url, eventType:%s, originUrl:%s"

    invoke-static {v9, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->e:Lcom/huawei/openalliance/ad/ppskit/tp;

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aR()J

    move-result-wide v14

    invoke-virtual {v3, v5, v1, v14, v15}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(Ljava/lang/String;Ljava/lang/String;J)Lcom/huawei/openalliance/ad/ppskit/tp$a;

    move-result-object v3

    if-nez v3, :cond_75

    goto :goto_3c

    :cond_75
    move-object v5, v3

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_86

    const-string v1, "url is empty when format third party url "

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3c

    :cond_86
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v6

    aput-object v8, v4, v7

    const-string v6, "report third party event, eventType:%s, url:%s"

    invoke-static {v9, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v14

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->f:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6, v3}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;

    move-result-object v8

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v16

    sub-long v16, v16, v14

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;)Z

    move-result v4

    if-nez v4, :cond_115

    if-ne v12, v7, :cond_12f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v4

    if-eqz v4, :cond_bc

    const-string v4, "reportThird failed, add event"

    invoke-static {v9, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_bc
    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;

    iget-object v6, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->g:Lcom/huawei/openalliance/ad/ppskit/wz;

    invoke-interface {v6}, Lcom/huawei/openalliance/ad/ppskit/wz;->a()I

    move-result v6

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v6, v1, v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->f(Ljava/lang/String;)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->e(Ljava/lang/String;)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->d(Ljava/lang/String;)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v1

    invoke-virtual {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->a(I)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aq()I

    move-result v1

    invoke-virtual {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->b(I)V

    invoke-virtual {v4, v10}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    invoke-virtual {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->g(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->b(J)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aR()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->d(J)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-interface {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/kb;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->c:Landroid/content/Context;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v7, p3

    move-wide/from16 v5, v16

    invoke-static/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;)V

    goto :goto_12f

    :cond_115
    move-wide/from16 v6, v16

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_122

    const-string v1, "reportThird success"

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_122
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->c:Landroid/content/Context;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v2, p2

    move-object/from16 v5, p3

    invoke-static/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V

    :cond_12f
    :goto_12f
    move-object/from16 v2, p2

    goto/16 :goto_3c

    :cond_133
    :goto_133
    move-object/from16 v2, p2

    goto/16 :goto_1a

    :cond_137
    :goto_137
    const-string v1, "thirdParty monitor urls is empty "

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_133

    :cond_13d
    return-void

    :cond_13e
    :goto_13e
    const-string v1, "fail to report to thirdParty event, thirdParty  is empty"

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;)Z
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

.method private static b(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1d
    return-object v0
.end method

.method private b(Ljava/lang/String;)V
    .registers 22

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    const-wide/32 v2, 0x1d4c0

    const/16 v4, 0x1e

    invoke-interface {v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/kb;->b(JI)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "uploadThirdPartyCacheEvents size: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ThirdMonitorReporter"

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_2b

    return-void

    :cond_2b
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/uu;->b(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v5

    invoke-interface {v4, v5, v6, v2}, Lcom/huawei/openalliance/ad/ppskit/kb;->a(JLjava/util/List;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->c:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v5

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_11c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->b()Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    move-result-object v7

    if-nez v7, :cond_6b

    const-string v7, "urlField is empty"

    :goto_60
    invoke-static {v3, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_63
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4c

    :cond_6b
    invoke-virtual {v7, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a([B)Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Ljava/lang/String;

    iget-object v8, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->e:Lcom/huawei/openalliance/ad/ppskit/tp;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->f()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->m()J

    move-result-wide v12

    move-object/from16 v9, p1

    invoke-virtual/range {v8 .. v13}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/huawei/openalliance/ad/ppskit/tp$a;

    move-result-object v7

    if-nez v7, :cond_87

    const-string v7, "monitorUrl is empty"

    goto :goto_60

    :cond_87
    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_97

    const-string v7, "formatThirdPartyUrl is empty when format third party cache url "

    invoke-static {v3, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_63

    :cond_97
    new-instance v11, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;-><init>()V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->d()I

    move-result v8

    invoke-virtual {v11, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(I)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->g()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->h()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->l()I

    move-result v8

    invoke-virtual {v11, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->q(I)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->m()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(J)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v12

    iget-object v8, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->f:Lcom/huawei/openalliance/ad/ppskit/kg;

    move-object/from16 v15, p1

    invoke-interface {v8, v15, v9}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;

    move-result-object v14

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v16

    sub-long v12, v16, v12

    invoke-static {v14}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;)Z

    move-result v8

    if-nez v8, :cond_101

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->a()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v8, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->a()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v16, v1

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v8, v10, v1}, Lcom/huawei/openalliance/ad/ppskit/kb;->a(Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v7

    iget-object v7, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->c:Landroid/content/Context;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->k()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b()Ljava/lang/String;

    move-result-object v10

    move-wide/from16 v18, v12

    move-object v13, v11

    move-wide/from16 v11, v18

    invoke-static/range {v7 .. v14}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;)V

    goto :goto_118

    :cond_101
    move-object/from16 v16, v1

    move-object v1, v7

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->a()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v7, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->c:Landroid/content/Context;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ThirdPartyEventRecord;->k()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b()Ljava/lang/String;

    move-result-object v10

    invoke-static/range {v7 .. v13}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V

    :goto_118
    move-object/from16 v1, v16

    goto/16 :goto_4c

    :cond_11c
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v5

    invoke-interface {v1, v5, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/kb;->b(JLjava/util/List;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/uu;->d:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kb;->c(Ljava/util/List;)V

    return-void
.end method

.method private c(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uu;->h:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_27

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uu;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/uu$a;

    if-eqz v1, :cond_14

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/uu$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_14

    :cond_27
    return-object p1
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uu$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uu$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/uu;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uu;->c:Landroid/content/Context;

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    :cond_d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-string v1, "ThirdMonitorReporter"

    const-string v3, "reportThirdMonitor, eventType: %s, monitors: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2b
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/uu$1;

    invoke-direct {v1, p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/uu$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/uu;Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/uu$a;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uu;->h:Ljava/util/List;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.uu.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.uu$1)
.class Lcom/huawei/openalliance/ad/ppskit/uu$1;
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

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/uu;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/uu;Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uu$1;->d:Lcom/huawei/openalliance/ad/ppskit/uu;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uu$1;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/uu$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/uu$1;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uu$1;->d:Lcom/huawei/openalliance/ad/ppskit/uu;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uu$1;->a:Ljava/util/List;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/uu$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/uu$1;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Lcom/huawei/openalliance/ad/ppskit/uu;Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.uu.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.uu$2)
.class Lcom/huawei/openalliance/ad/ppskit/uu$2;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/uu;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/uu;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uu$2;->b:Lcom/huawei/openalliance/ad/ppskit/uu;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uu$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uu$2;->b:Lcom/huawei/openalliance/ad/ppskit/uu;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uu$2;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Lcom/huawei/openalliance/ad/ppskit/uu;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.uu.a (com.huawei.openalliance.ad.ppskit.uu$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/uu$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/String;)Ljava/lang/String;
.end method
