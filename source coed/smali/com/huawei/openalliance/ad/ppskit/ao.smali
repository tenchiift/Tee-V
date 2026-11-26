###### Class com.huawei.openalliance.ad.ppskit.ao (com.huawei.openalliance.ad.ppskit.ao)
.class public Lcom/huawei/openalliance/ad/ppskit/ao;
.super Lcom/huawei/openalliance/ad/ppskit/aq;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ay;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V
    .registers 5

    if-eqz p1, :cond_103

    if-nez p2, :cond_6

    goto/16 :goto_103

    :cond_6
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->l()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->a()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->k()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->d()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->c(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->b()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->d(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->c()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->e(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->f()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->f(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->e()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->g(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->n()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->h(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->o()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->i(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->p()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->j(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->z()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->k(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->A()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->m(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->h()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_84

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    :cond_84
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->i()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_a0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->M(Ljava/lang/String;)V

    :cond_a0
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->j()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->N(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->q()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->O(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->t()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->Q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->u()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->R(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->x()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_d9

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->S(Ljava/lang/String;)V

    :cond_d9
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->ao(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->w()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->y()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->ap(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->B()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_103

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->B()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->d(I)V

    :cond_103
    :goto_103
    return-void
.end method

.method private f(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;
    .registers 5

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public a(Lorg/json/JSONObject;Ljava/lang/Integer;)Ljava/lang/String;
    .registers 6

    const-string v0, ""

    if-eqz p1, :cond_4e

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-gtz v1, :cond_b

    goto :goto_4e

    :cond_b
    const-string v1, "contentId"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "slotId"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "reportCount"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "adType"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "deleteWhenUpdate"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "channelId"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "clickTimestamp"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "installTimestamp"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    if-eqz p2, :cond_43

    :try_start_35
    const-string v1, "accessType"

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3a
    .catchall {:try_start_35 .. :try_end_3a} :catchall_3b

    goto :goto_43

    :catchall_3b
    move-exception p2

    const-string v1, "AnalysisReport"

    const-string v2, "set access type error,"

    invoke-static {v2, v1, p2}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_43
    :goto_43
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result p2

    if-lez p2, :cond_4e

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4e
    :goto_4e
    return-object v0
.end method

.method public a(IJJ)V
    .registers 9

    const-string v0, "com.huawei.wisdomscreen"

    const/4 v1, 0x1

    :try_start_3
    invoke-virtual {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_a

    return-void

    :cond_a
    const-string v2, "118"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {v1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    invoke-virtual {v1, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->c(J)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p1, v0, v1, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2d

    return-void

    :catchall_2d
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string p3, "onNoAdOfInterval:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(ILjava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;)V
    .registers 9

    const-string v0, "AnalysisReport"

    if-nez p3, :cond_c

    :try_start_4
    const-string p1, "onImageLoadFailedEvent, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_58

    :cond_c
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, p3}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V

    if-nez v1, :cond_21

    return-void

    :cond_21
    const-string v2, "104"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->s(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    if-eqz p4, :cond_38

    const-string p1, "exsplash"

    goto :goto_3a

    :cond_38
    const-string p1, "normal"

    :goto_3a
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-virtual {v1, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p4

    invoke-static {p2, p4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p1, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, v1, p3, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_57
    .catchall {:try_start_4 .. :try_end_57} :catchall_a

    return-void

    :goto_58
    const-string p2, "onImageLoadFailedEvent:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(JILjava/lang/String;ILjava/lang/String;I)V
    .registers 11

    const-string v0, "com.huawei.wisdomscreen"

    const/4 v1, 0x1

    :try_start_3
    invoke-virtual {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_a

    return-void

    :cond_a
    const-string v2, "111"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-virtual {v1, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    invoke-virtual {v1, p7}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p1, v0, v1, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3e

    return-void

    :catchall_3e
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string p3, "onStartTvAdFailed:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(JJI)V
    .registers 9

    const-string v0, "com.huawei.wisdomscreen"

    const/4 v1, 0x1

    :try_start_3
    invoke-virtual {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_a

    return-void

    :cond_a
    const-string v2, "110"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    invoke-virtual {v1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->c(J)V

    invoke-virtual {v1, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p1, v0, v1, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2d

    return-void

    :catchall_2d
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string p3, "onReceiveTvAdStartEvent:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "onLandingPageBlocked, data is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_31

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "34"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, p1, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_30
    .catchall {:try_start_4 .. :try_end_30} :catchall_a

    return-void

    :goto_31
    const-string v1, "onLandingPageBlocked: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    .registers 7

    if-nez p1, :cond_3

    goto :goto_a

    :cond_3
    const/4 v0, 0x0

    :try_start_4
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_b

    :goto_a
    return-void

    :cond_b
    const-string v2, "175"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p2, v2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_31
    .catchall {:try_start_4 .. :try_end_31} :catchall_32

    return-void

    :catchall_32
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "AnalysisReport"

    const-string v0, "OnlinePlayInCacheMode ex: %s"

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IILjava/lang/String;Z)V
    .registers 10

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_d

    :try_start_4
    const-string p1, "onContentOrentationError, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto/16 :goto_88

    :cond_d
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_18

    return-void

    :cond_18
    const-string v3, "108"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v2, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ay()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    if-eqz p5, :cond_3e

    const-string p2, "exsplash"

    goto :goto_40

    :cond_3e
    const-string p2, "normal"

    :goto_40
    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->M(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p2

    if-eqz p2, :cond_53

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->n()Ljava/lang/Float;

    move-result-object p2

    if-eqz p2, :cond_6d

    :cond_53
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object p2

    if-eqz p2, :cond_71

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->e()I

    move-result p2

    if-eqz p2, :cond_6d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->f()I

    move-result p2

    if-nez p2, :cond_71

    :cond_6d
    const/4 p2, 0x1

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    :cond_71
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3, v1}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p1, v2, p3, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_87
    .catchall {:try_start_4 .. :try_end_87} :catchall_a

    return-void

    :goto_88
    const-string p2, "onContentOrrentationError:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JI)V
    .registers 10

    const-string v0, "AnalysisReport"

    const-string v1, "adType is "

    :try_start_4
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_b

    return-void

    :cond_b
    const-string v3, "142"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v2, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p2

    if-eqz p2, :cond_33

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mp;->a()Lcom/huawei/openalliance/ad/ppskit/mp;

    move-result-object p3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/mp;->a(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->d()I

    move-result p2

    int-to-long p2, p2

    invoke-virtual {v2, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    invoke-virtual {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->c(J)V

    goto :goto_33

    :catchall_31
    move-exception p1

    goto :goto_6e

    :cond_33
    :goto_33
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-static {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p2, p3, p4, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    const/4 p4, 0x1

    invoke-virtual {p2, p1, v2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_6d
    .catchall {:try_start_4 .. :try_end_6d} :catchall_31

    return-void

    :goto_6e
    const-string p2, "onRewardAdPopUpReport:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJI)V
    .registers 15

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_5

    goto :goto_d

    :cond_5
    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_7
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v3

    if-nez v3, :cond_e

    :goto_d
    return-void

    :cond_e
    const-string v4, "onVideoPlayEx, contentId: %s"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v5, v6, v1

    invoke-static {v0, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v4

    if-eqz v4, :cond_38

    const-string v4, "onVideoPlayEx, waitingTime: %s, playedTime: %s"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v1

    aput-object v6, v7, v2

    invoke-static {v0, v4, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_38

    :catchall_36
    move-exception p1

    goto :goto_65

    :cond_38
    :goto_38
    const-string v4, "160"

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v3, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {v3, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    invoke-static {p6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-static {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p2, p3, p4, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v3, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_64
    .catchall {:try_start_7 .. :try_end_64} :catchall_36

    return-void

    :goto_65
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "onVideoPlayException ex: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_a

    const-string p1, "onAppInstalled, contentRecord is null "

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    :try_start_a
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_11

    return-void

    :cond_11
    const-string v2, "50"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2d

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    goto :goto_2d

    :catchall_2b
    move-exception p1

    goto :goto_46

    :cond_2d
    :goto_2d
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p2, v2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p2, p1, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_45
    .catchall {:try_start_a .. :try_end_45} :catchall_2b

    return-void

    :goto_46
    const-string p2, "onAppInstalled:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_5

    goto :goto_f

    :cond_5
    :try_start_5
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->D()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_10

    :goto_f
    return-void

    :cond_10
    const-string v3, "158"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/aq;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->J(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->z()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->z()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    goto :goto_41

    :catchall_3a
    move-exception p1

    goto :goto_5d

    :cond_3c
    const-string p1, "AG download referrer is empty"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_41
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-direct {p1, v3, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v3, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_5c
    .catchall {:try_start_5 .. :try_end_5c} :catchall_3a

    return-void

    :goto_5d
    const-string v1, "onAgDownloadReferrer Exception:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "onSysIntegrityReport, result is null "

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_37

    :cond_c
    const-string v1, ""

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_15

    return-void

    :cond_15
    const-string v2, "67"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    const/4 v3, -0x1

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {p1, v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_a

    return-void

    :goto_37
    const-string v1, "onSysIntegrityReport:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 7

    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_8

    return-void

    :cond_8
    const-string v2, "90"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v1, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1d

    return-void

    :catchall_1d
    move-exception p1

    const-string v0, "AnalysisReport"

    const-string v1, "onExSplashEndWithDismiss:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .registers 7

    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_8

    return-void

    :cond_8
    const-string v2, "89"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_24

    return-void

    :catchall_24
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string v0, "onSetExSplashMaxTime:"

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;IZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_8

    return-void

    :cond_8
    if-eqz p3, :cond_12

    const-string p3, "102"

    :goto_c
    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    goto :goto_15

    :catchall_10
    move-exception p1

    goto :goto_49

    :cond_12
    const-string p3, "103"

    goto :goto_c

    :goto_15
    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    if-eqz p4, :cond_39

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    :cond_39
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p3, 0x0

    invoke-virtual {p2, p1, v1, p3, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_48
    .catchall {:try_start_1 .. :try_end_48} :catchall_10

    return-void

    :goto_49
    const-string p2, "AnalysisReport"

    const-string p3, "onExSplashRemovedOnHomeOrBack:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;J)V
    .registers 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_b

    return-void

    :cond_b
    const-string v3, "143"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/wn;

    invoke-direct {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/wn;-><init>(Landroid/content/Context;)V

    invoke-direct {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v2, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2d
    .catchall {:try_start_2 .. :try_end_2d} :catchall_2e

    return-void

    :catchall_2e
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "AnalysisReport"

    const-string p3, "onDbSizeReport ex: %s"

    invoke-static {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/lang/String;JILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const-string p4, "AnalysisReport"

    if-nez p5, :cond_c

    :try_start_4
    const-string p1, "onAgDownloadStartDuration, contentRecord is null"

    invoke-static {p4, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_36

    :cond_c
    invoke-virtual {p0, p1, p5}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_13

    return-void

    :cond_13
    const-string v0, "57"

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v0

    invoke-direct {p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p5}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p3

    const/4 p5, 0x1

    invoke-virtual {p2, p3, p1, p5, p5}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_35
    .catchall {:try_start_4 .. :try_end_35} :catchall_a

    return-void

    :goto_36
    const-string p2, "onAgDownloadStartDuration:"

    invoke-static {p2, p4, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;IZLjava/lang/String;Ljava/lang/String;)V
    .registers 9

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v0

    if-nez v0, :cond_11

    const/16 v0, 0x65

    if-ne v0, p3, :cond_11

    goto :goto_63

    :cond_11
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v0

    if-eqz v0, :cond_63

    if-nez p2, :cond_1a

    goto :goto_63

    :cond_1a
    const-string v1, "107"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ax;->d()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ax;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ax;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ax;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {v0, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {v0, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    if-eqz p4, :cond_4b

    const-string p3, "exsplash"

    goto :goto_4d

    :catchall_49
    move-exception p1

    goto :goto_64

    :cond_4b
    const-string p3, "normal"

    :goto_4d
    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ax;->d()I

    move-result p2

    invoke-static {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {p3, p4, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p3, p1, v0, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_63
    .catchall {:try_start_0 .. :try_end_63} :catchall_49

    :cond_63
    :goto_63
    return-void

    :goto_64
    const-string p2, "AnalysisReport"

    const-string p3, "onRecordSpareAdFailed:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onAgResolutionRequired, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_46

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_13

    return-void

    :cond_13
    const-string v1, "87"

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, p2, p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_45
    .catchall {:try_start_4 .. :try_end_45} :catchall_a

    return-void

    :goto_46
    const-string p2, "onAgResolutionRequired:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    .registers 6

    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const-string v1, "136"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {p3, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p3, p1, v0, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    return-void

    :catchall_23
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string p3, "onAdRequestSuccess:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IZ)V
    .registers 8

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onStartSpareSplashAd, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_6e

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "105"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ay()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    if-eqz p4, :cond_55

    const-string p3, "exsplash"

    goto :goto_57

    :cond_55
    const-string p3, "normal"

    :goto_57
    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {p3, p4, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p3, p1, v1, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_6d
    .catchall {:try_start_4 .. :try_end_6d} :catchall_a

    return-void

    :goto_6e
    const-string p2, "onStartSpareSplashAd:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJ)V
    .registers 13

    const-string v0, "AnalysisReport"

    :try_start_2
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    const-string v2, "86"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {v1, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    if-eqz p2, :cond_20

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aD()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    goto :goto_20

    :catchall_1e
    move-exception p1

    goto :goto_6c

    :cond_20
    :goto_20
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p3

    const/4 p4, 0x1

    const/4 p5, 0x0

    if-eqz p3, :cond_52

    const-string p3, "onVideoStartTimeCost duration: %s, bufferingDuration: %s, contentId: %s, fileSize:%s"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->A()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p6

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->B()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->r()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->D()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p6, v5, p5

    aput-object v2, v5, p4

    const/4 p6, 0x2

    aput-object v3, v5, p6

    const/4 p6, 0x3

    aput-object v4, v5, p6

    invoke-static {v0, p3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_52
    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {p6, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {p3, p6, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p3, p1, v1, p5, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_6b
    .catchall {:try_start_2 .. :try_end_6b} :catchall_1e

    return-void

    :goto_6c
    const-string p2, "onVideoStartTimeCost:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onAgNotAgreeProtocol, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_48

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_13

    return-void

    :cond_13
    const-string v1, "59"

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {p3, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    invoke-virtual {p3, p2, p1, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_47
    .catchall {:try_start_4 .. :try_end_47} :catchall_a

    return-void

    :goto_48
    const-string p2, "onAgNotAgreeProtocol:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V
    .registers 13

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_d

    :try_start_4
    const-string p1, "onFullScreenNotifyAction, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto/16 :goto_86

    :cond_d
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_14

    return-void

    :cond_14
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_25

    const-string v2, "onFullScreenNotifyAction, extraStr1: %s"

    new-array v5, v3, [Ljava/lang/Object;

    aput-object p3, v5, v4

    invoke-static {v0, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    if-eqz p4, :cond_4f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_41

    const-string v2, "onFullScreenNotifyAction, extraStr2: %s, extraStr3: %s"

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/ax;->e()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/ax;->f()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v4

    aput-object v6, v7, v3

    invoke-static {v0, v2, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_41
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/ax;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/ax;->f()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    :cond_4f
    const-string p4, "126"

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p3

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {p3, p4, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p3, p1, v1, v4, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_85
    .catchall {:try_start_4 .. :try_end_85} :catchall_a

    return-void

    :goto_86
    const-string p2, "onFullScreenNotifyAction:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V
    .registers 11

    const-string v0, "AnalysisReport"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_24

    :cond_f
    if-nez p2, :cond_19

    const-string p1, "onAdEventAddToCache, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_17
    move-exception p1

    goto :goto_81

    :cond_19
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_25

    :goto_24
    return-void

    :cond_25
    const-string v3, "100"

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aq()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->d(I)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->M(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->b(I)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p3

    const/4 v4, 0x0

    if-eqz p3, :cond_6e

    const-string p3, "cacheEvent, eventType: %s, result: %s"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->I()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p1, v6, v4

    aput-object v5, v6, v2

    invoke-static {v0, p3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_6e
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p1, p3, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_80
    .catchall {:try_start_2 .. :try_end_80} :catchall_17

    return-void

    :goto_81
    const-string p2, "onAdEventAddToCache:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V
    .registers 11

    const-string v0, "AnalysisReport"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_24

    :cond_f
    if-nez p4, :cond_19

    const-string p1, "onAdEventMonitor, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_17
    move-exception p1

    goto :goto_8d

    :cond_19
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_25

    :goto_24
    return-void

    :cond_25
    const-string v3, "99"

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aq()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->d(I)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    if-eqz p2, :cond_52

    invoke-virtual {p2}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    :cond_52
    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->M(Ljava/lang/String;)V

    invoke-virtual {v1, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->b(I)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_7a

    const-string p2, "filterEvent eventType: %s, result: %s"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->I()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, p3

    aput-object p5, v4, v2

    invoke-static {v0, p2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7a
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p5

    invoke-direct {p1, p2, p5}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_8c
    .catchall {:try_start_2 .. :try_end_8c} :catchall_17

    return-void

    :goto_8d
    const-string p2, "onAdEventMonitor:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    :cond_7
    const-string v0, "131"

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/wn;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/wn;-><init>(Landroid/content/Context;)V

    invoke-direct {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p2, v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_25

    return-void

    :catchall_25
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string v0, "onRewardAdPopUpReport:"

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    const-string v1, "85"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p2, v1, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p3, 0x0

    invoke-virtual {p2, p1, v0, p3, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    return-void

    :catchall_22
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string p3, "onExLinkedShow:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 10

    const-string v0, "errorcode:"

    const-string v1, "AnalysisReport"

    if-nez p5, :cond_e

    :try_start_6
    const-string p1, "onPlacementPlayError, contentRecord is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_c
    move-exception p1

    goto :goto_4c

    :cond_e
    invoke-virtual {p0, p1, p5}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_15

    return-void

    :cond_15
    const-string v3, "11"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->s(Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", extra:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p4

    invoke-static {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p5}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const/4 p3, 0x0

    const/4 p4, 0x1

    invoke-virtual {p2, p1, v2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_4b
    .catchall {:try_start_6 .. :try_end_4b} :catchall_c

    return-void

    :goto_4c
    const-string p2, "onPlacementPlayError:"

    invoke-static {p2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
    .registers 9

    const-string v0, "AnalysisReport"

    :try_start_2
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_a

    goto/16 :goto_87

    :cond_a
    const-string v1, "58"

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->y(Ljava/lang/String;)V

    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_37

    if-nez p2, :cond_6d

    :try_start_2d
    new-instance p2, Lorg/json/JSONObject;

    invoke-static {p5}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_36
    .catch Lorg/json/JSONException; {:try_start_2d .. :try_end_36} :catch_39
    .catchall {:try_start_2d .. :try_end_36} :catchall_37

    goto :goto_46

    :catchall_37
    move-exception p1

    goto :goto_82

    :catch_39
    :try_start_39
    const-string p2, "onAppActive transfer channel info to json error"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p5}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    const/4 p2, 0x0

    :goto_46
    if-eqz p2, :cond_6d

    const-string p3, "slotId"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    const-string p3, "contentId"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    const-string p3, "adType"

    const/4 p4, -0x1

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    const-string p3, "channelId"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    :cond_6d
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    new-instance p4, Lcom/huawei/openalliance/ad/ppskit/wn;

    invoke-direct {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/wn;-><init>(Landroid/content/Context;)V

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x1

    invoke-virtual {p2, p3, p1, p4, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_81
    .catchall {:try_start_39 .. :try_end_81} :catchall_37

    goto :goto_87

    :goto_82
    const-string p2, "onAppActive:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_87
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZZ)V
    .registers 10

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const-string v1, "135"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {v0, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_22

    const-string p2, "0"

    const-string p4, "1"

    if-eqz p7, :cond_24

    :try_start_1e
    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    goto :goto_27

    :catchall_22
    move-exception p1

    goto :goto_40

    :cond_24
    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    :goto_27
    if-eqz p6, :cond_2d

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    goto :goto_30

    :cond_2d
    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    :goto_30
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p2, p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p3, 0x0

    invoke-virtual {p2, p1, v0, p3, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_3f
    .catchall {:try_start_1e .. :try_end_3f} :catchall_22

    return-void

    :goto_40
    const-string p2, "AnalysisReport"

    const-string p3, "onAdRequestSuccess:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 12

    const-string v0, "AnalysisReport"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_16

    :cond_f
    const/4 v1, 0x1

    invoke-virtual {p0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_17

    :goto_16
    return-void

    :cond_17
    const-string v3, "101"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {v2, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {v2, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {v2, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->M(Ljava/lang/String;)V

    invoke-virtual {v2, p7}, Lcom/huawei/openalliance/ad/ppskit/am;->b(I)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p4

    const/4 p5, 0x0

    if-eqz p4, :cond_4c

    const-string p4, "rptEvent, eventType: %s, result: %s"

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->I()I

    move-result p6

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    const/4 p7, 0x2

    new-array p7, p7, [Ljava/lang/Object;

    aput-object p2, p7, p5

    aput-object p6, p7, v1

    invoke-static {v0, p4, p7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_4c

    :catchall_4a
    move-exception p1

    goto :goto_5b

    :cond_4c
    :goto_4c
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p2, p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1, v2, p5, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_5a
    .catchall {:try_start_2 .. :try_end_5a} :catchall_4a

    return-void

    :goto_5b
    const-string p2, "onUploadAdEvent:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;I)V
    .registers 14

    const-string v0, "43"

    const-string v1, "AnalysisReport"

    const-string v2, "onAidlCalledResult:"

    :try_start_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_23

    const-string p1, "onAidlCalledResult, exceptionType is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_21
    move-exception p1

    goto :goto_75

    :cond_23
    const-string v3, ""

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v3

    if-nez v3, :cond_2d

    goto :goto_6f

    :cond_2d
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3c

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->y(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->al(Ljava/lang/String;)V

    :cond_3c
    invoke-virtual {v3, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v3, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {v3, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->y(Ljava/lang/String;)V

    invoke-virtual {v3, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v3, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->H(Ljava/lang/String;)V

    invoke-virtual {v3, p7}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    new-instance p5, Lcom/huawei/openalliance/ad/ppskit/wn;

    invoke-direct {p5, p4}, Lcom/huawei/openalliance/ad/ppskit/wn;-><init>(Landroid/content/Context;)V

    invoke-direct {p3, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result p4

    if-eqz p4, :cond_70

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6f

    goto :goto_70

    :cond_6f
    :goto_6f
    return-void

    :cond_70
    :goto_70
    const/4 p2, 0x1

    invoke-virtual {p3, p1, v3, v4, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_74
    .catchall {:try_start_6 .. :try_end_74} :catchall_21

    return-void

    :goto_75
    invoke-static {v2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 14

    const-string v0, "AnalysisReport"

    :try_start_2
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    const-string v2, "65"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->e()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dm;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->b(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->g()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->I(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->C(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->D(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->c()I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->b(I)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->d()I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->k()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->m()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->n()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->l()I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->f()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->o()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->J(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ao;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ks;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/ks;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->E(Ljava/lang/String;)V

    const-string v2, "requestConsentUpdate"

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_e0

    const-string v2, "onApiStatisticsReport apiName: %s requestId: %s  adType: %s resultCode: %s e2e: %s"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->H()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->u()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->J()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->bl()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x5

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v4, v9, v3

    const/4 v4, 0x1

    aput-object v5, v9, v4

    const/4 v5, 0x2

    aput-object v6, v9, v5

    const/4 v5, 0x3

    aput-object v7, v9, v5

    const/4 v5, 0x4

    aput-object v8, v9, v5

    invoke-static {v0, v2, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v2, "rec engine cost time: %s"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->ak()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v5, v4, v3

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_e0

    :catchall_de
    move-exception p1

    goto :goto_ef

    :cond_e0
    :goto_e0
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v4, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {v2, v4, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v2, p1, v1, p3, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_ee
    .catchall {:try_start_2 .. :try_end_ee} :catchall_de

    return-void

    :goto_ef
    const-string p2, "onApiStatisticsReport:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;)V
    .registers 10

    if-nez p3, :cond_a

    const-string p1, "AnalysisReport"

    const-string p2, "onInstallDialogAction, channelInfo is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_11

    return-void

    :cond_11
    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->c()Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_42

    const-string p2, "slotId"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    const-string p2, "contentId"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    const-string p2, "adType"

    const/4 p3, -0x1

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Lorg/json/JSONObject;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    :cond_42
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/wn;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/wn;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v3, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZZ)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    const-string v0, "AnalysisReport"

    :try_start_2
    invoke-virtual {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    const-string v2, "88"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->D(Ljava/lang/String;)V

    invoke-virtual {v1, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-virtual {v1, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    invoke-virtual {v1, p8}, Lcom/huawei/openalliance/ad/ppskit/am;->M(Ljava/lang/String;)V

    invoke-virtual {v1, p7}, Lcom/huawei/openalliance/ad/ppskit/am;->N(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    const/4 p7, 0x1

    const/4 p8, 0x0

    if-eqz p2, :cond_50

    const-string p2, "onAgApiCalled additionInfo: %s apiName: %s, statusCode: %s"

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p6, v2, p8

    aput-object p4, v2, p7

    const/4 p4, 0x2

    aput-object p5, v2, p4

    invoke-static {v0, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_50

    :catchall_4e
    move-exception p1

    goto :goto_67

    :cond_50
    :goto_50
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    invoke-static {p4, p5}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p5

    invoke-direct {p2, p4, p5, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p2, p1, v1, p8, p7}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_66
    .catchall {:try_start_2 .. :try_end_66} :catchall_4e

    return-void

    :goto_67
    const-string p2, "onAgApiCalled:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    const-string v0, "AnalysisReport"

    :try_start_2
    invoke-virtual {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    const-string v2, "114"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->D(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    invoke-virtual {v1, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->M(Ljava/lang/String;)V

    invoke-virtual {v1, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->N(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    const/4 p5, 0x0

    const/4 p6, 0x1

    if-eqz p2, :cond_40

    const-string p2, "onAgDownload apiName: %s"

    new-array v2, p6, [Ljava/lang/Object;

    aput-object p4, v2, p5

    invoke-static {v0, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_40

    :catchall_3e
    move-exception p1

    goto :goto_57

    :cond_40
    :goto_40
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {p2, p4, v2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p2, p1, v1, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_56
    .catchall {:try_start_2 .. :try_end_56} :catchall_3e

    return-void

    :goto_57
    const-string p2, "onAgDownload:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    const-string v0, "47"

    const-string v1, "AnalysisReport"

    :try_start_4
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v2

    if-nez v2, :cond_11

    goto :goto_17

    :cond_11
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_18

    :goto_17
    return-void

    :cond_18
    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    if-nez v3, :cond_26

    const-string p1, "exception had occur, when durations string to long. "

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_24
    move-exception p1

    goto :goto_51

    :cond_26
    const-string v4, "exception id=%s durations=%s"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v7, 0x1

    aput-object p3, v5, v7

    invoke-static {v1, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->I(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    const/4 v0, -0x1

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v0

    invoke-direct {p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1, v2, v6, v6}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_50
    .catchall {:try_start_4 .. :try_end_50} :catchall_24

    return-void

    :goto_51
    const-string p2, "onAidlConnectDuration Exception:"

    invoke-static {p2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 11

    const-string v0, "AnalysisReport"

    if-nez p6, :cond_c

    :try_start_4
    const-string p1, "onUploadThirdPartyEventSuccess, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_4b

    :cond_c
    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {p0, p6}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_19

    return-void

    :cond_19
    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    const-string v3, "19"

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->x(Ljava/lang/String;)V

    invoke-virtual {v1, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x1

    invoke-virtual {p1, p2, v1, p3, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_4a
    .catchall {:try_start_4 .. :try_end_4a} :catchall_a

    return-void

    :goto_4b
    const-string p2, "onUploadThirdPartyEventSuccess:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 10

    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_8

    return-void

    :cond_8
    invoke-virtual {v1, p7}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {v1, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    if-eqz p6, :cond_32

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    goto :goto_38

    :catchall_30
    move-exception p1

    goto :goto_48

    :cond_32
    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    :goto_38
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p3, 0x0

    invoke-virtual {p2, p1, v1, p3, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_47
    .catchall {:try_start_1 .. :try_end_47} :catchall_30

    return-void

    :goto_48
    const-string p2, "AnalysisReport"

    const-string p3, "onExLinkedEvent:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    if-nez p4, :cond_3

    goto :goto_9

    :cond_3
    :try_start_3
    invoke-virtual {p0, p4}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v0

    if-nez v0, :cond_a

    :goto_9
    return-void

    :cond_a
    const-string v1, "22"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->y(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->s(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p3

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    const/4 p4, 0x1

    invoke-virtual {p1, p2, v0, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_31

    return-void

    :catchall_31
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string p3, "onLandPageOpenFail:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 11

    const-string v0, "AnalysisReport"

    if-nez p7, :cond_c

    :try_start_4
    const-string p1, "onUploadThirdPartyEventFail, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_4f

    :cond_c
    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {p0, p7}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_19

    return-void

    :cond_19
    const-string v2, "9"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->y(Ljava/lang/String;)V

    new-instance p3, Ljava/net/URL;

    invoke-direct {p3, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->x(Ljava/lang/String;)V

    invoke-virtual {v1, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p3

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x1

    const/4 p4, 0x0

    invoke-virtual {p1, p2, v1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_4e
    .catchall {:try_start_4 .. :try_end_4e} :catchall_a

    return-void

    :goto_4f
    const-string p2, "onUploadThirdPartyEventFail:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;II)V
    .registers 9

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;-><init>()V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->g(Ljava/lang/String;)V

    invoke-virtual {v0, p5}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V

    invoke-virtual {v0, p7}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b(I)V

    invoke-virtual {v0, p6}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->c(I)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void
.end method

.method public a(Ljava/lang/Throwable;)V
    .registers 9

    const-string v0, ","

    :try_start_2
    const-string v1, ""

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_b

    return-void

    :cond_b
    const-string v2, "1"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    array-length v3, p1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_34
    if-ge v5, v3, :cond_47

    aget-object v6, p1, v5

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_34

    :catchall_45
    move-exception p1

    goto :goto_68

    :cond_47
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    const/4 p1, -0x1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_67
    .catchall {:try_start_2 .. :try_end_67} :catchall_45

    return-void

    :goto_68
    const-string v0, "AnalysisReport"

    const-string v1, "onAnalysis:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(ZLjava/lang/String;)V
    .registers 6

    const-string v0, "com.huawei.wisdomscreen"

    const/4 v1, 0x1

    :try_start_3
    invoke-virtual {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_a

    return-void

    :cond_a
    const-string v2, "112"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    if-eqz p1, :cond_1b

    const-string p1, "true"

    goto :goto_1d

    :catchall_19
    move-exception p1

    goto :goto_33

    :cond_1b
    const-string p1, "false"

    :goto_1d
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {p1, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {p1, v0, v1, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_19

    return-void

    :goto_33
    const-string p2, "AnalysisReport"

    const-string v0, "onNotInSleepAllowList:"

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "onLandingUrlOverride, data is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_31

    :cond_c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_13

    return-void

    :cond_13
    const-string v2, "60"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, p1, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_30
    .catchall {:try_start_4 .. :try_end_30} :catchall_a

    return-void

    :goto_31
    const-string v1, "onLandingUrlOverrideError:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    if-nez p1, :cond_3

    goto :goto_a

    :cond_3
    const/4 v0, 0x0

    :try_start_4
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_b

    :goto_a
    return-void

    :cond_b
    const-string v2, "170"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p2, v2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2d
    .catchall {:try_start_4 .. :try_end_2d} :catchall_2e

    return-void

    :catchall_2e
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "AnalysisReport"

    const-string v0, "onRecallReport ex: %s"

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public b(Ljava/lang/String;I)V
    .registers 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v2

    if-nez v2, :cond_f

    goto :goto_15

    :cond_f
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_16

    :goto_15
    return-void

    :cond_16
    const-string v3, "125"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/wn;

    invoke-direct {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/wn;-><init>(Landroid/content/Context;)V

    invoke-direct {p2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1, v2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2d
    .catchall {:try_start_2 .. :try_end_2d} :catchall_2e

    return-void

    :catchall_2e
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "AnalysisReport"

    const-string v0, "onUserDetect\uff1a%s"

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_8

    return-void

    :cond_8
    if-eqz p2, :cond_14

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    goto :goto_14

    :catchall_12
    move-exception p1

    goto :goto_29

    :cond_14
    :goto_14
    const-string p2, "91"

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_12

    return-void

    :goto_29
    const-string p2, "AnalysisReport"

    const-string v0, "onExSplashNotEnd:"

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onAgOpenedPage, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_45

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_13

    return-void

    :cond_13
    const-string v1, "68"

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v2

    invoke-direct {p3, v1, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    invoke-virtual {p3, p2, p1, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_44
    .catchall {:try_start_4 .. :try_end_44} :catchall_a

    return-void

    :goto_45
    const-string p2, "onAgOpenedPage:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 8

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "onVideoNotDownloadInNonWifi, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_3c

    :cond_c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_17

    return-void

    :cond_17
    const-string v3, "121"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->I(Ljava/lang/String;)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v5

    invoke-direct {v3, v4, v5, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const/4 p1, 0x0

    const/4 v4, 0x1

    invoke-virtual {v3, v1, v2, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_3b
    .catchall {:try_start_4 .. :try_end_3b} :catchall_a

    return-void

    :goto_3c
    const-string v1, "onVideoNotDownloadInNonWifi:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_8

    return-void

    :cond_8
    if-eqz p2, :cond_14

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    goto :goto_14

    :catchall_12
    move-exception p1

    goto :goto_29

    :cond_14
    :goto_14
    const-string p2, "92"

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_12

    return-void

    :goto_29
    const-string p2, "AnalysisReport"

    const-string v0, "onExSplashEndWithMaxTime:"

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onArContentFormatFailed, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_2c

    :cond_c
    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ao;->f(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p3

    if-nez p3, :cond_13

    return-void

    :cond_13
    const-string v1, "97"

    invoke-virtual {p3, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {v1, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {v1, p1, p3, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2b
    .catchall {:try_start_4 .. :try_end_2b} :catchall_a

    return-void

    :goto_2c
    const-string p2, "onArContentFormatFailed:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 10

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_5

    goto :goto_d

    :cond_5
    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_7
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v3

    if-nez v3, :cond_e

    :goto_d
    return-void

    :cond_e
    const-string v4, "onWechatAppOpen, contentId: %s"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v5, v6, v1

    invoke-static {v0, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v4

    if-eqz v4, :cond_38

    const-string v4, "onWechatAppOpen, appId: %s, path: %s"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bd()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bc()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v1

    aput-object v6, v7, v2

    invoke-static {v0, v4, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_38

    :catchall_36
    move-exception p1

    goto :goto_5f

    :cond_38
    :goto_38
    const-string v4, "163"

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bd()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v5, v6}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v6

    invoke-direct {v4, v5, v6, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1, v3, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_5e
    .catchall {:try_start_7 .. :try_end_5e} :catchall_36

    return-void

    :goto_5f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    const-string p1, "onWechatAppOpen ex: %s"

    invoke-static {v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onArLandingPageAction, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_2c

    :cond_c
    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ao;->f(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p3

    if-nez p3, :cond_13

    return-void

    :cond_13
    const-string v1, "98"

    invoke-virtual {p3, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {v1, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {v1, p1, p3, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2b
    .catchall {:try_start_4 .. :try_end_2b} :catchall_a

    return-void

    :goto_2c
    const-string p2, "onArLandingPageAction:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public e(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 8

    if-nez p1, :cond_3

    goto :goto_b

    :cond_3
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_5
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_c

    :goto_b
    return-void

    :cond_c
    const-string v3, "166"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->v()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v5

    invoke-direct {v3, v4, v5, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1, v2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2b
    .catchall {:try_start_5 .. :try_end_2b} :catchall_2c

    return-void

    :catchall_2c
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    const-string p1, "AnalysisReport"

    const-string v0, "onNotifyReward ex: %s"

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public e(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p2, :cond_c

    :try_start_4
    const-string p1, "onArLandingPageResult, contentRecord is null."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_2c

    :cond_c
    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ao;->f(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p3

    if-nez p3, :cond_13

    return-void

    :cond_13
    const-string v1, "106"

    invoke-virtual {p3, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {v1, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p2, 0x0

    invoke-virtual {v1, p1, p3, p2, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2b
    .catchall {:try_start_4 .. :try_end_2b} :catchall_a

    return-void

    :goto_2c
    const-string p2, "onArLandingPageResult:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
