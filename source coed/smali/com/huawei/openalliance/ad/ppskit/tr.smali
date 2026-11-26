###### Class com.huawei.openalliance.ad.ppskit.tr (com.huawei.openalliance.ad.ppskit.tr)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/tr;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "tr"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;
    .registers 9

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->c(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->j()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->a(J)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->n()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->a(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->o()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->b(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->p()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->c(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->d(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->k()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->r()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->a(Ljava/util/List;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->s()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->b(Ljava/util/List;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->v()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->b(J)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->t()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->f(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->u()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->g(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->w()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->d(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->x()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->c(Ljava/util/List;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->y()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->e(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->z()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->f(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->B()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->g(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->C()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->h(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->q(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->X()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->r(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->D()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->i(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->E()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->j(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->F()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->h(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->J()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->k(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->I()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->h(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->d(Ljava/lang/Long;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->K()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->l(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->H()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->m(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->L()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->i(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->M()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->j(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->N()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->k(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->O()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->l(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->P()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->m(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->Q()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->n(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->R()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->o(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->S()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->n(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->T()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->o(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->aa()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->s(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ab()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->t(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ad()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->d(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->al()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->v(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->Y()I

    move-result v1

    const v2, -0x1b207

    if-eq v2, v1, :cond_165

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->Y()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->p(Ljava/lang/Integer;)V

    :cond_165
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->Z()I

    move-result v1

    if-eq v2, v1, :cond_176

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->Z()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->q(Ljava/lang/Integer;)V

    :cond_176
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->g()I

    move-result v1

    if-eq v2, v1, :cond_187

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->g()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->a(Ljava/lang/Integer;)V

    :cond_187
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a()J

    move-result-wide v3

    const-wide/32 v5, -0x1b207

    cmp-long v1, v5, v3

    if-eqz v1, :cond_19d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->a()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->a(Ljava/lang/Long;)V

    :cond_19d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->c()J

    move-result-wide v3

    cmp-long v1, v5, v3

    if-eqz v1, :cond_1b7

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->c()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->b(Ljava/lang/Long;)V

    :cond_1b7
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d()J

    move-result-wide v3

    cmp-long v1, v5, v3

    if-eqz v1, :cond_1ca

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->d()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->c(Ljava/lang/Long;)V

    :cond_1ca
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->e()I

    move-result v1

    if-eq v2, v1, :cond_1db

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->e()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->b(Ljava/lang/Integer;)V

    :cond_1db
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f()I

    move-result v1

    if-eq v2, v1, :cond_1ec

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->f()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->c(Ljava/lang/Integer;)V

    :cond_1ec
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ac()J

    move-result-wide v3

    cmp-long v1, v5, v3

    if-eqz v1, :cond_209

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ac()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_209

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ac()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->e(Ljava/lang/Long;)V

    :cond_209
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ae()I

    move-result v1

    if-eq v2, v1, :cond_21a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ae()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->r(Ljava/lang/Integer;)V

    :cond_21a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->af()I

    move-result v1

    if-eq v2, v1, :cond_22b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->af()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->s(Ljava/lang/Integer;)V

    :cond_22b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->ag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->u(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->m()Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    move-result-object v1

    if-eqz v1, :cond_25e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bm()[B

    move-result-object v2

    if-eqz v2, :cond_245

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a([B)Ljava/lang/Object;

    move-result-object v1

    :goto_242
    check-cast v1, Ljava/lang/String;

    goto :goto_24a

    :cond_245
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_242

    :goto_24a
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_25e

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;)V

    :cond_25e
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->q()Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    move-result-object v1

    if-eqz v1, :cond_27f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bm()[B

    move-result-object p0

    if-eqz p0, :cond_271

    invoke-virtual {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a([B)Ljava/lang/Object;

    move-result-object p0

    :goto_26e
    check-cast p0, Ljava/lang/String;

    goto :goto_276

    :cond_271
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_26e

    :goto_276
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_27f

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->e(Ljava/lang/String;)V

    :cond_27f
    return-object v0
.end method

.method private static a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 9

    const/4 v0, 0x0

    if-eqz p1, :cond_358

    if-nez p4, :cond_d

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_d

    goto/16 :goto_358

    :cond_d
    new-instance p4, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(I)V

    const-string v2, "yyyy-MM-dd"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->k()I

    move-result v2

    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->e()I

    move-result v2

    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->j(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f(Ljava/lang/String;)V

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->i()J

    move-result-wide v2

    invoke-virtual {p4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->j()J

    move-result-wide v2

    invoke-virtual {p4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->h()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(I)V

    invoke-virtual {p4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i(I)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v2

    invoke-virtual {p4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->I()I

    move-result p0

    if-eqz p0, :cond_65

    const/4 p0, 0x1

    goto :goto_66

    :cond_65
    const/4 p0, 0x0

    :goto_66
    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(Z)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->L()J

    move-result-wide v2

    invoke-virtual {p4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->N()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->L(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->z()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->n()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_aa

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_aa

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_93
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_93

    :cond_a7
    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Ljava/util/List;)V

    :cond_aa
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->o()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_d6

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_d6

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_bf
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_bf

    :cond_d3
    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(Ljava/util/List;)V

    :cond_d6
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->A()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->s(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->m()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    move-result-object p0

    if-eqz p0, :cond_ea

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->k(Ljava/lang/String;)V

    :cond_ea
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->C()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;

    move-result-object p0

    if-eqz p0, :cond_fe

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->D(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;->b()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->m(I)V

    :cond_fe
    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->b()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->s()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->m(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->G()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Skip;

    move-result-object p0

    if-eqz p0, :cond_140

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Skip;->a()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_126

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Skip;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->m(Ljava/lang/String;)V

    :cond_126
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Skip;->b()I

    move-result p2

    if-lez p2, :cond_133

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Skip;->b()I

    move-result p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->o(I)V

    :cond_133
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Skip;->c()I

    move-result p2

    if-lez p2, :cond_140

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Skip;->c()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->n(I)V

    :cond_140
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->d()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p0

    if-eqz p0, :cond_1c2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->l()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->l(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->f()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->j(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->F()I

    move-result p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->u(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->t()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f(Ljava/util/List;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p2

    if-eqz p2, :cond_186

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->n()Ljava/lang/Float;

    move-result-object p2

    if-eqz p2, :cond_1ad

    const/16 v1, 0x2d0

    int-to-float v2, v1

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float v2, v2, v3

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    div-float/2addr v2, p2

    float-to-int p2, v2

    invoke-virtual {p4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(I)V

    goto :goto_1aa

    :cond_186
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->m()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_1ad

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1ad

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->e()I

    move-result v1

    invoke-virtual {p4, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->f()I

    move-result p2

    :goto_1aa
    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f(I)V

    :cond_1ad
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->z()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->B()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->C()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h(Ljava/util/List;)V

    :cond_1c2
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->p()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->q()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->n(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->t()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->o(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->r()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->k(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->u()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->v()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->q(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->w()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->r(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->B()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->u(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->O()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->M(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->D()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->y(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->E()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->F()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->A(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->H()Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_22f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->H()Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_22f
    invoke-virtual {p4, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->E(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->M()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->r(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->x()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->l(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->K()Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_251

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->K()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->t(I)V

    :cond_251
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->J()Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_262

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->J()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->s(I)V

    :cond_262
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->P()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->Q()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->j(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->R()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->T()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InteractCfg;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InteractCfg;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->U()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_2c8

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_294
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2c5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/NegativeFb;

    if-nez p3, :cond_2a3

    goto :goto_294

    :cond_2a3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;-><init>()V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/NegativeFb;->a()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->a(J)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/NegativeFb;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->a(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/NegativeFb;->c()I

    move-result p3

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FeedbackInfo;->a(I)V

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_294

    :cond_2c5
    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->k(Ljava/util/List;)V

    :cond_2c8
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->X()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateV3;

    move-result-object p0

    if-eqz p0, :cond_2ef

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->X()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateV3;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateV3;->a()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->X()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateV3;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateV3;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->X()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateV3;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateV3;->c()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->W(Ljava/lang/String;)V

    :cond_2ef
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->W()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->l(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->V()Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_2fe

    const/4 p0, -0x1

    goto :goto_306

    :cond_2fe
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->V()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_306
    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->Y()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->R(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->Z()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->S(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->aa()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->m(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->ab()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DefaultTemplate;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DefaultTemplate;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->t(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->ac()I

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->ae()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->V(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->ah()Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h(Z)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->ag()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->X(Ljava/lang/String;)V

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p4

    :cond_358
    :goto_358
    return-object v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 7

    const/4 v0, 0x0

    invoke-static {p2, p3, p4, p5, v0}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    if-eqz p2, :cond_11

    invoke-virtual {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->B(Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(I)V

    :cond_11
    return-object p2
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Precontent;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    invoke-direct {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Precontent;)V

    const/4 p3, 0x0

    const/4 v1, 0x1

    invoke-static {p2, v0, p4, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    if-eqz p2, :cond_17

    invoke-virtual {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->B(Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-virtual {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(I)V

    :cond_17
    return-object p2
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Template;)Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Template;->a()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Template;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Template;->c()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->c(Ljava/lang/String;)V

    return-object v0
.end method

.method public static a(Ljava/util/Collection;Landroid/content/Context;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ">;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_c

    return-object v0

    :cond_c
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->l(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-static {v0, p0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/util/List;Ljava/util/Collection;[BLandroid/content/Context;)V

    return-object v0

    :cond_1a
    invoke-static {v0, p0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/tr;->b(Ljava/util/List;Ljava/util/Collection;[BLandroid/content/Context;)V

    return-object v0
.end method

.method private static a(Landroid/content/Context;Ljava/util/List;Ljava/util/Map;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;>;)V"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_8
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-string v3, ""

    const/4 v4, 0x1

    :goto_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;)Z

    move-result v6

    if-nez v6, :cond_3a

    goto :goto_27

    :cond_3a
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_48

    if-ltz v4, :cond_48

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/wl;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v4, -0x1

    :cond_48
    invoke-virtual {v5, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->p(Ljava/lang/String;)V

    goto :goto_27

    :cond_4c
    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_8

    :cond_50
    return-void
.end method

.method private static a(Ljava/util/List;Ljava/util/Collection;[BLandroid/content/Context;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;",
            "Ljava/util/Collection<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ">;[B",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->G()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    invoke-static {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;

    move-result-object v1

    if-nez v1, :cond_23

    goto :goto_9

    :cond_23
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_31

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_31
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_3b
    invoke-static {p3, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Landroid/content/Context;Ljava/util/List;Ljava/util/Map;)V

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;)Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->i()Ljava/lang/String;

    move-result-object p0

    const-string v0, "click"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "imp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "install"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "download"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_27

    :cond_25
    const/4 p0, 0x0

    return p0

    :cond_27
    :goto_27
    const/4 p0, 0x1

    return p0
.end method

.method private static b(Ljava/util/List;Ljava/util/Collection;[BLandroid/content/Context;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;",
            "Ljava/util/Collection<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;",
            ">;[B",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;

    move-result-object v0

    if-nez v0, :cond_1a

    goto :goto_4

    :cond_1a
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_1e
    return-void
.end method
