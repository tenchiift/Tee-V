###### Class com.huawei.openalliance.ad.ppskit.td (com.huawei.openalliance.ad.ppskit.td)
.class public Lcom/huawei/openalliance/ad/ppskit/td;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vc;


# static fields
.field private static final a:Ljava/lang/String; = "ConsentConfirmProcessor"

.field private static final b:I = 0x19


# instance fields
.field private final c:Landroid/content/Context;

.field private final d:Lha/o;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-static {p1}, Lha/o;->a(Landroid/content/Context;)Lha/o;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;
    .registers 6

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p2, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    goto :goto_13

    :cond_12
    const/4 p2, 0x0

    :goto_13
    if-eqz p2, :cond_1b

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_20

    :cond_1b
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;-><init>()V

    :cond_20
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v2, 0x19

    if-lt v0, v2, :cond_33

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_33
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0}, Lha/o;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lha/o;->l(Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;)V
    .registers 4

    if-eqz p2, :cond_13

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_13
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/td$a;)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0}, Lha/o;->g()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v1}, Lha/o;->i()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v2}, Lha/o;->c()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v3}, Lha/o;->e()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v4}, Lha/o;->m()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v5}, Lha/o;->o()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v6}, Lha/o;->p()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->a()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v0, v7}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v7, "ConsentConfirmProcessor"

    const-string v8, ""

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0, v8}, Lha/o;->h(Ljava/lang/String;)V

    const-string v0, "clear switch consent confirm result"

    invoke-static {v7, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_42
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->b()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0, v8}, Lha/o;->j(Ljava/lang/String;)V

    const-string v0, "clear reset consent confirm result"

    invoke-static {v7, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_56
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->c()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0, v8}, Lha/o;->d(Ljava/lang/String;)V

    const-string v0, "clear location consent confirm result"

    invoke-static {v7, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->d()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0, v8}, Lha/o;->f(Ljava/lang/String;)V

    const-string v0, "clear legal interest consent confirm result"

    invoke-static {v7, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->e()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_92

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0, v8}, Lha/o;->k(Ljava/lang/String;)V

    const-string v0, "clear recommendation consent confirm result"

    invoke-static {v7, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_92
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->f()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v5, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0, v8}, Lha/o;->l(Ljava/lang/String;)V

    const-string v0, "clear mainAppTrack consent confirm result"

    invoke-static {v7, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a6
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->g()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v6, p1}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_ba

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {p1, v8}, Lha/o;->n(Ljava/lang/String;)V

    const-string p1, "clear subAppTrack consent confirm result"

    invoke-static {v7, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_ba
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/td;Lcom/huawei/openalliance/ad/ppskit/td$a;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/td$a;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method private b(ILcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "consent type is: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConsentConfirmProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    packed-switch p1, :pswitch_data_3c

    return-void

    :pswitch_17
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/td;->b(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    :pswitch_1b
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    :pswitch_1f
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/td;->j(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    :pswitch_23
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/td;->c()V

    return-void

    :pswitch_27
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/td;->c(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    :pswitch_2b
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/td;->d(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    :pswitch_2f
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/td;->f(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    :pswitch_33
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/td;->i(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    :pswitch_37
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/td;->h(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    nop

    :pswitch_data_3c
    .packed-switch 0x1
        :pswitch_37
        :pswitch_33
        :pswitch_2f
        :pswitch_2b
        :pswitch_27
        :pswitch_23
        :pswitch_1f
        :pswitch_1b
        :pswitch_17
    .end packed-switch
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0}, Lha/o;->p()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lha/o;->n(Ljava/lang/String;)V

    return-void
.end method

.method private c()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lha/o;->d:[B

    monitor-enter v1

    :try_start_8
    invoke-virtual {v0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "legal_interest_more_info_kit_ver"

    const v3, 0x1d0e0fc

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v1

    return-void

    :catchall_1e
    move-exception v0

    monitor-exit v1
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_1e

    throw v0
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v1, :cond_e

    goto :goto_23

    :cond_e
    sget-object v2, Lha/o;->d:[B

    monitor-enter v2

    :try_start_11
    invoke-virtual {v0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "legal_interest_open_oaid"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v2
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_2a

    :goto_23
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/td;->e(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/td;->g(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    :catchall_2a
    move-exception p1

    :try_start_2b
    monitor-exit v2
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p1
.end method

.method private d()Lcom/huawei/openalliance/ad/ppskit/td$a;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/td$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/td$1;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v1}, Lha/o;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v1}, Lha/o;->i()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v1}, Lha/o;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v1}, Lha/o;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->d(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v1}, Lha/o;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->e(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v1}, Lha/o;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->f(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v1}, Lha/o;->p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td$a;->g(Ljava/lang/String;)V

    return-object v0
.end method

.method private d(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v1, :cond_e

    goto :goto_23

    :cond_e
    sget-object v2, Lha/o;->d:[B

    monitor-enter v2

    :try_start_11
    invoke-virtual {v0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "legal_interest_click_next"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v2
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_2a

    :goto_23
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/td;->e(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/td;->g(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void

    :catchall_2a
    move-exception p1

    :try_start_2b
    monitor-exit v2
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p1
.end method

.method private e(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    sget v1, Lha/q;->a:I

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lha/q;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v0

    if-nez v0, :cond_f

    return-void

    :cond_f
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->e(Ljava/lang/String;)V

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_23

    const-string v0, "0"

    goto :goto_25

    :cond_23
    const-string v0, "1"

    :goto_25
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->f(Ljava/lang/String;)V
    :try_end_28
    .catch Lha/r; {:try_start_0 .. :try_end_28} :catch_29

    return-void

    :catch_29
    const-string p1, "ConsentConfirmProcessor"

    const-string v0, "cache legal interest result failed"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private f(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0}, Lha/o;->c()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lha/o;->d(Ljava/lang/String;)V

    return-void
.end method

.method private g(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0}, Lha/o;->e()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lha/o;->f(Ljava/lang/String;)V

    return-void
.end method

.method private h(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0}, Lha/o;->g()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lha/o;->h(Ljava/lang/String;)V

    return-void
.end method

.method private i(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0}, Lha/o;->i()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lha/o;->j(Ljava/lang/String;)V

    return-void
.end method

.method private j(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-virtual {v0}, Lha/o;->m()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->d:Lha/o;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lha/o;->k(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 6

    const-string v0, "report oaid consent cache in oobe processor"

    const-string v1, "ConsentConfirmProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "cache consent result must in persistent processor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/td$b;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/td$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/td$1;)V

    const-class v3, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultRsp;

    const-string v4, "reportSettingConfirmResult"

    invoke-virtual {v0, v4, v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void
.end method

.method public a(ILjava/lang/String;)V
    .registers 6

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "ConsentConfirmProcessor"

    if-eqz v0, :cond_1a

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "consent result is empty: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_30

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->m(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_30

    const-string p1, "cache consent result must in persistent/oobe processor"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_30
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-static {p2, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    if-nez p2, :cond_43

    const-string p1, "consent result parse failed"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_43
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-static {v0}, Lha/q;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4e

    const-string v0, "0"

    goto :goto_50

    :cond_4e
    const-string v0, "1"

    :goto_50
    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->f(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/td;->b(ILcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void
.end method

.method public a(ILcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)Z
    .registers 7

    const-string v0, "ConsentConfirmProcessor"

    const/4 v1, 0x0

    if-nez p2, :cond_b

    const-string p1, "consent result is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_b
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "consent_result_type"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p1, "consent_result"

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    const-string p2, "/consent_result/update"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p2

    if-nez p2, :cond_38

    const-string p1, "provider uri invalid."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_38
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v2, v0, v0}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_47

    const/4 p1, 0x1

    return p1

    :cond_47
    return v1
.end method

.method public b()V
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "oobe: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ConsentConfirmProcessor"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_21

    const-string v0, "not report consent result in oobe"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "report consent result must in persistent processor"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/td;->d()Lcom/huawei/openalliance/ad/ppskit/td$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/td$a;->h()Z

    move-result v1

    if-eqz v1, :cond_dd

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;-><init>()V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/td$a;->a()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-static {v3, v6, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/td$a;->b()Ljava/lang/String;

    move-result-object v5

    new-array v7, v4, [Ljava/lang/Class;

    invoke-static {v5, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/td$a;->c()Ljava/lang/String;

    move-result-object v7

    new-array v8, v4, [Ljava/lang/Class;

    invoke-static {v7, v6, v8}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/td$a;->d()Ljava/lang/String;

    move-result-object v8

    new-array v9, v4, [Ljava/lang/Class;

    invoke-static {v8, v6, v9}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/td$a;->e()Ljava/lang/String;

    move-result-object v9

    new-array v10, v4, [Ljava/lang/Class;

    invoke-static {v9, v6, v10}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/td$a;->f()Ljava/lang/String;

    move-result-object v10

    new-array v11, v4, [Ljava/lang/Class;

    invoke-static {v10, v6, v11}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/td$a;->g()Ljava/lang/String;

    move-result-object v11

    new-array v4, v4, [Ljava/lang/Class;

    invoke-static {v11, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    invoke-direct {p0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;)V

    invoke-direct {p0, v1, v5}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;)V

    invoke-direct {p0, v1, v7}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;)V

    invoke-direct {p0, v1, v8}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;)V

    invoke-direct {p0, v1, v9}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;)V

    invoke-direct {p0, v1, v10}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;)V

    invoke-direct {p0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_d8

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_bb

    goto :goto_d8

    :cond_bb
    const-string v3, "report oaid and location switch consent cache in persistent"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/td;->c:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/td$1;

    invoke-direct {v4, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/td$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/td;Lcom/huawei/openalliance/ad/ppskit/td$a;)V

    const-string v0, "3.4.66.300"

    invoke-interface {v2, v3, v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/bd;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/vn;)V

    return-void

    :cond_d8
    :goto_d8
    const-string v0, "oaid and location switch consent has no cache"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_dd
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.td.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.td$1)
.class Lcom/huawei/openalliance/ad/ppskit/td$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vn;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/td$a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/td;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/td;Lcom/huawei/openalliance/ad/ppskit/td$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td$1;->b:Lcom/huawei/openalliance/ad/ppskit/td;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/td$1;->a:Lcom/huawei/openalliance/ad/ppskit/td$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$1;->b:Lcom/huawei/openalliance/ad/ppskit/td;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/td$1;->a:Lcom/huawei/openalliance/ad/ppskit/td$a;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td;->a(Lcom/huawei/openalliance/ad/ppskit/td;Lcom/huawei/openalliance/ad/ppskit/td$a;)V

    const-string v0, "ConsentConfirmProcessor"

    const-string v1, "report oaid and location switch consent cache in persistent success"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.td.a (com.huawei.openalliance.ad.ppskit.td$a)
.class Lcom/huawei/openalliance/ad/ppskit/td$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/td$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/td$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->a:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->b:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->c:Ljava/lang/String;

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->c:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->d:Ljava/lang/String;

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->d:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->e:Ljava/lang/String;

    return-object v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->e:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->f:Ljava/lang/String;

    return-object v0
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->f:Ljava/lang/String;

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->g:Ljava/lang/String;

    return-object v0
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->g:Ljava/lang/String;

    return-void
.end method

.method public h()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->e:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/td$a;->g:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_39

    goto :goto_3b

    :cond_39
    const/4 v0, 0x0

    return v0

    :cond_3b
    :goto_3b
    const/4 v0, 0x1

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.td.b (com.huawei.openalliance.ad.ppskit.td$b)
.class Lcom/huawei/openalliance/ad/ppskit/td$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultRsp;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/td$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/td$b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultRsp;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/16 p2, 0xc8

    const-string v0, "ConsentConfirmProcessor"

    if-ne p1, p2, :cond_10

    const-string p1, "send report setting consent cache in oobe processor success"

    :goto_c
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    const-string p1, "send report setting consent cache in oobe processor failed"

    goto :goto_c
.end method
