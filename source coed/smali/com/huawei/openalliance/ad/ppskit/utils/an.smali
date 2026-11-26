###### Class com.huawei.openalliance.ad.ppskit.utils.an (com.huawei.openalliance.ad.ppskit.utils.an)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/an;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "FeedbackUtil"

.field private static b:J = 0x0L

.field private static c:J = 0x0L

.field private static final d:I = 0x5dc


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 11

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "FeedbackUtil"

    if-eq p4, v0, :cond_e

    :try_start_7
    invoke-static {p0, p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    goto :goto_f

    :catchall_c
    move-exception p0

    goto :goto_52

    :cond_e
    const/4 v0, 0x0

    :goto_f
    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/ComplainAddInfo;

    invoke-direct {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/ComplainAddInfo;-><init>()V

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;

    invoke-direct {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;-><init>()V

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    if-eqz p0, :cond_27

    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    :goto_23
    invoke-virtual {v4, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/ComplainAddInfo;->a(Ljava/lang/String;)V

    goto :goto_2c

    :cond_27
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a()Ljava/lang/String;

    move-result-object p0

    goto :goto_23

    :goto_2c
    invoke-static {p3, p4, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/an;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;->e(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;->c(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/ComplainAddInfo;->a(Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;)V

    const-string p0, "add info: %s"

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;->toString()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    invoke-static {v3, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_c

    return-object p0

    :goto_52
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    aput-object p0, p1, v1

    const-string p0, "get add info err: %s"

    invoke-static {v3, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, ""

    return-object p0
.end method

.method private static a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;)V
    .registers 6

    invoke-virtual {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;->b(Ljava/lang/String;)V

    if-eqz p2, :cond_58

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p0

    const/4 v0, 0x3

    if-eqz p0, :cond_45

    if-eq v0, p1, :cond_45

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_23

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;->a(Ljava/lang/String;)V

    :cond_23
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->K()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_34

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->K()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p3, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;->a(Ljava/util/List;)V

    :cond_34
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->J()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_45

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->J()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;->b(Ljava/util/List;)V

    :cond_45
    if-eq v0, p1, :cond_58

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_58

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/feedback/AdditionalContext;->d(Ljava/lang/String;)V

    :cond_58
    return-void
.end method

.method public static a()Z
    .registers 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/huawei/openalliance/ad/ppskit/utils/an;->b:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/huawei/openalliance/ad/ppskit/utils/an;->c:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x5dc

    cmp-long v4, v0, v2

    if-gez v4, :cond_23

    goto :goto_2b

    :cond_23
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/huawei/openalliance/ad/ppskit/utils/an;->b:J

    const/4 v0, 0x0

    return v0

    :cond_2b
    :goto_2b
    const/4 v0, 0x1

    return v0
.end method

.method public static b()V
    .registers 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/huawei/openalliance/ad/ppskit/utils/an;->c:J

    return-void
.end method
