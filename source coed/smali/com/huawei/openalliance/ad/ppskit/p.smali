###### Class com.huawei.openalliance.ad.ppskit.p (com.huawei.openalliance.ad.ppskit.p)
.class public Lcom/huawei/openalliance/ad/ppskit/p;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AppDataCollectionManager"

.field private static final b:Ljava/lang/String; = "install"

.field private static final c:Ljava/lang/String; = "unInstall"

.field private static final d:Ljava/lang/String; = "fullSdk"

.field private static e:Lcom/huawei/openalliance/ad/ppskit/p;

.field private static final f:[B


# instance fields
.field private g:Landroid/content/Context;

.field private h:Lcom/huawei/openalliance/ad/ppskit/kl;

.field private i:Lcom/huawei/openalliance/ad/ppskit/js;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/p;->f:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p;->g:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p;->h:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/e;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/js;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/p;->i:Lcom/huawei/openalliance/ad/ppskit/js;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/p;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/p;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/p;->e:Lcom/huawei/openalliance/ad/ppskit/p;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/p;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/p;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/p;->e:Lcom/huawei/openalliance/ad/ppskit/p;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/p;->e:Lcom/huawei/openalliance/ad/ppskit/p;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private a(Z)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p;->i:Lcom/huawei/openalliance/ad/ppskit/js;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/js;->d()Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_10

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_10

    :cond_f
    return-object v0

    :cond_10
    :goto_10
    const-string p1, "AppDataCollectionManager"

    const-string v0, "update UUID "

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p;->i:Lcom/huawei/openalliance/ad/ppskit/js;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/js;->b(Ljava/lang/String;)V

    return-object p1
.end method

.method private a()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p;->i:Lcom/huawei/openalliance/ad/ppskit/js;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/js;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "AppDataCollectionManager"

    if-eqz v1, :cond_15

    const-string v0, "local InstallList list is empty"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_15
    :try_start_15
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_20

    return-object v0

    :catchall_20
    const-string v0, "fromString Exception"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/p;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/p;->c(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_4b

    if-nez p4, :cond_4b

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_c
    :goto_c
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_4b

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_24

    invoke-interface {p2, p4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    :cond_24
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;-><init>()V

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;->a(Ljava/lang/String;)V

    const-string v1, "unInstall"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;->g(Ljava/lang/String;)V

    const-string v1, "fullSdk"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;->h(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/p;->g:Landroid/content/Context;

    invoke-static {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_44

    const-string p4, ""

    :cond_44
    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;->b(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_4b
    return-void
.end method

.method private a(Ljava/util/List;Ljava/util/Set;Ljava/util/List;Ljava/util/List;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;",
            ">;",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->a()Ljava/lang/String;

    move-result-object v1

    if-nez p5, :cond_22

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_46

    invoke-interface {p4, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    :cond_22
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;-><init>()V

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;->a(Ljava/lang/String;)V

    const-string v3, "install"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;->g(Ljava/lang/String;)V

    const-string v3, "fullSdk"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;->h(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/InnerPackageInfo;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_40

    const-string v0, ""

    :cond_40
    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;->b(Ljava/lang/String;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_46
    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_4a
    return-void
.end method

.method private a(JJJ)Z
    .registers 11

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    cmp-long v3, p1, v0

    if-eqz v3, :cond_22

    sub-long/2addr p3, p1

    const-wide/32 p1, 0xea60

    mul-long p1, p1, p5

    cmp-long v0, p3, p1

    if-gez v0, :cond_22

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    const/4 p3, 0x0

    aput-object p1, p2, p3

    const-string p1, "AppDataCollectionManager"

    const-string p4, "The reporting appinstall list interval is less than %s min"

    invoke-static {p1, p4, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return p3

    :cond_22
    return v2
.end method

.method private a(Ljava/lang/String;J)Z
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p;->g:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aK(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_15

    const-string p1, "AppDataCollectionManager"

    const-string p2, "clctInstAppList is off"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p;->i:Lcom/huawei/openalliance/ad/ppskit/js;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/js;->a()J

    move-result-wide v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p;->h:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aJ(Ljava/lang/String;)I

    move-result p1

    int-to-long v7, p1

    move-object v2, p0

    move-wide v5, p2

    invoke-direct/range {v2 .. v8}, Lcom/huawei/openalliance/ad/ppskit/p;->a(JJJ)Z

    move-result p1

    if-nez p1, :cond_2b

    return v1

    :cond_2b
    const/4 p1, 0x0

    return p1
.end method

.method private a(Ljava/lang/String;JLjava/util/List;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p;->h:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aY(Ljava/lang/String;)I

    move-result p1

    int-to-long v0, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/p;->i:Lcom/huawei/openalliance/ad/ppskit/js;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/js;->c()J

    move-result-wide v2

    sub-long/2addr p2, v2

    const-wide/32 v2, 0x5265c00

    mul-long v0, v0, v2

    cmp-long p1, p2, v0

    if-gtz p1, :cond_20

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 p1, 0x0

    return p1

    :cond_20
    :goto_20
    const-string p1, "AppDataCollectionManager"

    const-string p2, "report All App Install List "

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/p;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/p;->d(Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized c(Ljava/lang/String;)V
    .registers 15

    monitor-enter p0

    :try_start_1
    const-string v0, "AppDataCollectionManager"

    const-string v1, "report App Install List"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/p;->a(Ljava/lang/String;J)Z

    move-result v2
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_92

    if-eqz v2, :cond_14

    monitor-exit p0

    return-void

    :cond_14
    :try_start_14
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/p;->i:Lcom/huawei/openalliance/ad/ppskit/js;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/js;->b(J)V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V
    :try_end_22
    .catchall {:try_start_14 .. :try_end_22} :catchall_92

    :try_start_22
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/p;->a()Ljava/util/List;

    move-result-object v9

    invoke-direct {p0, p1, v0, v1, v9}, Lcom/huawei/openalliance/ad/ppskit/p;->a(Ljava/lang/String;JLjava/util/List;)Z

    move-result v10
    :try_end_34
    .catchall {:try_start_22 .. :try_end_34} :catchall_85

    move-object v5, p0

    :try_start_35
    invoke-direct/range {v5 .. v10}, Lcom/huawei/openalliance/ad/ppskit/p;->a(Ljava/util/List;Ljava/util/Set;Ljava/util/List;Ljava/util/List;Z)V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_83

    move-object v1, v5

    move-object v0, v8

    :try_start_3a
    invoke-direct {p0, v10}, Lcom/huawei/openalliance/ad/ppskit/p;->a(Z)Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v6, v0, v9, v10}, Lcom/huawei/openalliance/ad/ppskit/p;->a(Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)V

    const-string v2, "AppDataCollectionManager"

    const-string v3, "report App Install List size: %s"

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v4, v5, v7

    invoke-static {v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/sz;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/p;->g:Landroid/content/Context;

    invoke-direct {v5, v2}, Lcom/huawei/openalliance/ad/ppskit/sz;-><init>(Landroid/content/Context;)V

    move v9, v10

    const-string v10, "appInstallList"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    move-object v7, v6

    move-object v6, p1

    invoke-interface/range {v5 .. v12}, Lcom/huawei/openalliance/ad/ppskit/uz;->a(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_8d

    const-string p1, ","

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/p;->i:Lcom/huawei/openalliance/ad/ppskit/js;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/js;->a(Ljava/lang/String;)V

    if-eqz v9, :cond_8d

    iget-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/p;->i:Lcom/huawei/openalliance/ad/ppskit/js;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/js;->a(J)V
    :try_end_82
    .catchall {:try_start_3a .. :try_end_82} :catchall_86

    goto :goto_8d

    :catchall_83
    move-object v1, v5

    goto :goto_86

    :catchall_85
    move-object v1, p0

    :catchall_86
    :goto_86
    :try_start_86
    const-string p1, "AppDataCollectionManager"

    const-string v0, "reportAppInstallList Exception"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8d
    .catchall {:try_start_86 .. :try_end_8d} :catchall_8f

    :cond_8d
    :goto_8d
    monitor-exit p0

    return-void

    :catchall_8f
    move-exception v0

    :goto_90
    move-object p1, v0

    goto :goto_95

    :catchall_92
    move-exception v0

    move-object v1, p0

    goto :goto_90

    :goto_95
    :try_start_95
    monitor-exit p0
    :try_end_96
    .catchall {:try_start_95 .. :try_end_96} :catchall_8f

    throw p1
.end method

.method private declared-synchronized d(Ljava/lang/String;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    const-string v0, "AppDataCollectionManager"

    const-string v1, "report App Install List to Ads Server"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->j()Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sz;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/p;->g:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sz;-><init>(Landroid/content/Context;)V

    const-string v2, "insAppsList"

    invoke-interface {v1, p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/uz;->a(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Z
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_1a

    monitor-exit p0

    return-void

    :catchall_1a
    move-exception p1

    :try_start_1b
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw p1
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/p$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/p$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/p;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/p$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/p$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/p;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.p.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.p$1)
.class Lcom/huawei/openalliance/ad/ppskit/p$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/p;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/p;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/p$1;->b:Lcom/huawei/openalliance/ad/ppskit/p;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/p$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p$1;->b:Lcom/huawei/openalliance/ad/ppskit/p;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/p$1;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/p;->a(Lcom/huawei/openalliance/ad/ppskit/p;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.p.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.p$2)
.class Lcom/huawei/openalliance/ad/ppskit/p$2;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/p;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/p;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/p$2;->b:Lcom/huawei/openalliance/ad/ppskit/p;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/p$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/p$2;->b:Lcom/huawei/openalliance/ad/ppskit/p;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/p$2;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/p;->b(Lcom/huawei/openalliance/ad/ppskit/p;Ljava/lang/String;)V

    return-void
.end method
