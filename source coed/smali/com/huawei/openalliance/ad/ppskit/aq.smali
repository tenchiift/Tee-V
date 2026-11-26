###### Class com.huawei.openalliance.ad.ppskit.aq (com.huawei.openalliance.ad.ppskit.aq)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/aq;
.super Ljava/lang/Object;


# static fields
.field protected static final a:Ljava/lang/String; = "AnalysisReport"


# instance fields
.field protected b:Landroid/content/Context;

.field protected c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;
    .registers 3

    if-eqz p1, :cond_45

    if-nez p0, :cond_5

    goto :goto_45

    :cond_5
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->L(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->b(Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aq()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->d(I)V

    :cond_45
    :goto_45
    return-object p0
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V
    .registers 4

    if-eqz p1, :cond_29

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/xs;->a()Lcom/huawei/openalliance/ad/ppskit/utils/be;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/be;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    if-eqz p0, :cond_29

    iget-object v0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1d

    const-string v0, "0"

    goto :goto_1f

    :cond_1d
    const-string v0, "1"

    :goto_1f
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->F(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/am;->G(Ljava/lang/String;)V

    :cond_29
    return-void
.end method

.method public static b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V
    .registers 3

    if-eqz p1, :cond_23

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;

    move-result-object p0

    if-eqz p0, :cond_23

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->am(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;->b()Z

    move-result p0

    if-eqz p0, :cond_1e

    const-string p0, "0"

    goto :goto_20

    :cond_1e
    const-string p0, "1"

    :goto_20
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/am;->an(Ljava/lang/String;)V

    :cond_23
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/am;
    .registers 9

    const-string v0, "AnalysisReport"

    const-string v1, "createAnalysisInfo enable: "

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v3

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/jw;->v()Z

    move-result v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v4

    invoke-interface {v4}, Lcom/huawei/openalliance/ad/ppskit/aj;->d()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_2d

    if-nez v3, :cond_2d

    return-object v2

    :cond_2d
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    if-nez p2, :cond_3e

    const-string p1, "createAnalysisInfo - manager is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :catchall_3b
    move-exception p1

    goto/16 :goto_f8

    :cond_3e
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/am;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/am;-><init>()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dm;->f()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->b(Ljava/lang/String;)V

    const-string v3, "3.4.66.300"

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->c(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    :cond_5b
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->m(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->H(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->I(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_88

    const/16 v3, 0x4000

    invoke-virtual {p2, p1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p2

    iget-object p2, p2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->l(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->k(Ljava/lang/String;)V

    :cond_88
    const-string p1, "android"

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->d(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->i(Ljava/lang/String;)V

    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->h()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->j(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->f(Ljava/lang/String;)V

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_b9

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->h()Ljava/lang/String;

    move-result-object v4

    :cond_b9
    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->h(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->G(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->ax(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->H(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->g(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->d(Landroid/content/Context;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->n(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->f(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_f7

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    if-eqz p1, :cond_f7

    iget-object p2, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->o(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->p(Ljava/lang/String;)V
    :try_end_f7
    .catchall {:try_start_5 .. :try_end_f7} :catchall_3b

    :cond_f7
    return-object v1

    :goto_f8
    const-string p2, "createAnalysisInfo:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v2
.end method

.method public b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;
    .registers 4

    const/4 v0, 0x1

    invoke-virtual {p0, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/aq;->a(Ljava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p2

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/aq;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V

    :cond_c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/am;)V

    return-object p2
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    return-void
.end method

.method public c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/am;
    .registers 4

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->d(I)V

    :cond_a
    return-object p1
.end method

.method public d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/aq;->a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    return-object p1
.end method

.method public f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;
    .registers 3

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_7
    const-string v0, ""

    :goto_9
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    return-object p1
.end method
