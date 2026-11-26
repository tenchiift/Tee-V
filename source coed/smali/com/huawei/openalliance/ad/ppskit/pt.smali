###### Class com.huawei.openalliance.ad.ppskit.pt (com.huawei.openalliance.ad.ppskit.pt)
.class public Lcom/huawei/openalliance/ad/ppskit/pt;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qb;
.implements Lcom/huawei/openalliance/ad/ppskit/qp;


# static fields
.field public static final a:Ljava/lang/String; = "1.2.4"

.field private static final b:Ljava/lang/String; = "AdsessionAgent"

.field private static c:Z


# instance fields
.field private final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/iab/omid/library/huawei/adsession/AdSession;",
            ">;"
        }
    .end annotation
.end field

.field private e:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.adsession.AdSession"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/pt;->c:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    return-void
.end method

.method private static a(Lcom/iab/omid/library/huawei/adsession/AdSession;)Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;
    .registers 1

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lcom/iab/omid/library/huawei/adsession/AdSession;->getAdSessionStatePublisher()Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;

    move-result-object p0

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/qj;Lcom/huawei/openalliance/ad/ppskit/qt;)V
    .registers 6

    const-string v0, "AdsessionAgent"

    if-nez p2, :cond_a

    const-string p1, "init AdSessionContext failed"

    :goto_6
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qk;->a()Z

    move-result v1

    if-eqz v1, :cond_24

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/qk;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->e:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/qk;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/qk;->a(Lcom/huawei/openalliance/ad/ppskit/qt;Ljava/lang/String;)Lcom/iab/omid/library/huawei/adsession/AdSessionContext;

    move-result-object p2

    if-nez p2, :cond_21

    const-string p1, "adSessionContext is null"

    goto :goto_6

    :cond_21
    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/pt;->a(Lcom/iab/omid/library/huawei/adsession/AdSessionContext;Lcom/huawei/openalliance/ad/ppskit/qj;)V

    :cond_24
    return-void
.end method

.method private a(Lcom/iab/omid/library/huawei/adsession/AdSessionContext;Lcom/huawei/openalliance/ad/ppskit/qj;)V
    .registers 5

    const-string v0, "AdsessionAgent"

    :try_start_2
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qj;->a()Z

    move-result v1

    if-eqz v1, :cond_30

    if-nez p2, :cond_b

    goto :goto_30

    :cond_b
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/qj;->b()Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    move-result-object p2

    if-nez p2, :cond_17

    const-string p1, "adSessionConfiguration is null"

    :goto_13
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/pt;->a(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-static {p2, p1}, Lcom/iab/omid/library/huawei/adsession/AdSession;->createAdSession(Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;Lcom/iab/omid/library/huawei/adsession/AdSessionContext;)Lcom/iab/omid/library/huawei/adsession/AdSession;

    move-result-object p1

    goto :goto_25

    :cond_24
    const/4 p1, 0x0

    :goto_25
    if-nez p1, :cond_2a

    const-string p1, "adSession is null"

    goto :goto_13

    :cond_2a
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_30
    :goto_30
    const-string p1, "init AdSession failed"
    :try_end_32
    .catchall {:try_start_2 .. :try_end_32} :catchall_33

    goto :goto_13

    :catchall_33
    const-string p1, "initAdSession error"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/qj;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Om;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/qj;",
            ")V"
        }
    .end annotation

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qt;->b()Z

    move-result v0

    const-string v1, "AdsessionAgent"

    if-nez v0, :cond_e

    const-string p1, "init VerficationScriptResourceWrapper failed"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Om;

    const-string v2, "Init Verfication Script"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/qt;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/qt;-><init>()V

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/qt;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Om;)V

    invoke-direct {p0, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/pt;->a(Lcom/huawei/openalliance/ad/ppskit/qj;Lcom/huawei/openalliance/ad/ppskit/qt;)V

    goto :goto_12

    :cond_2f
    return-void
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/pt;->c:Z

    return v0
.end method

.method private static a(Landroid/content/Context;)Z
    .registers 1

    nop

    const/4 p0, 0x1

    return p0
.end method

.method private static b(Lcom/iab/omid/library/huawei/adsession/AdSession;)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lcom/iab/omid/library/huawei/adsession/AdSession;->getAdSessionId()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/qj;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Om;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/qj;",
            ")V"
        }
    .end annotation

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/pt;->a()Z

    move-result v0

    const-string v1, "AdsessionAgent"

    if-eqz v0, :cond_26

    if-eqz p1, :cond_26

    if-nez p2, :cond_d

    goto :goto_26

    :cond_d
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_20

    if-eqz p3, :cond_20

    const-string v0, "begin init"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->e:Landroid/content/Context;

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/pt;->a(Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/qj;)V

    return-void

    :cond_20
    const-string p1, "oms is empty or sessionWrapper is null, not init"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_26
    :goto_26
    const-string p1, "not available, not init"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    :try_start_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-virtual {v1, p1}, Lcom/iab/omid/library/huawei/adsession/AdSession;->registerAdView(Landroid/view/View;)V
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_1e

    goto :goto_e

    :catchall_1e
    const-string p1, "AdsessionAgent"

    const-string v0, "registerAdView, fail"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method public a(Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/qo;Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    if-eqz p2, :cond_31

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qo;->a()Z

    move-result v0

    if-eqz v0, :cond_31

    :try_start_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/qo;->a(Lcom/huawei/openalliance/ad/ppskit/qo;)Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;

    move-result-object v2

    invoke-virtual {v1, p1, v2, p3}, Lcom/iab/omid/library/huawei/adsession/AdSession;->addFriendlyObstruction(Landroid/view/View;Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_2a

    goto :goto_16

    :catchall_2a
    const-string p1, "AdsessionAgent"

    const-string p2, "addFriendlyObstruction-f, fail"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/qn;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    if-eqz p1, :cond_31

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qn;->a()Z

    move-result v0

    if-eqz v0, :cond_31

    :try_start_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/qn;->a(Lcom/huawei/openalliance/ad/ppskit/qn;)Lcom/iab/omid/library/huawei/adsession/ErrorType;

    move-result-object v2

    invoke-virtual {v1, v2, p2}, Lcom/iab/omid/library/huawei/adsession/AdSession;->error(Lcom/iab/omid/library/huawei/adsession/ErrorType;Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_2a

    goto :goto_16

    :catchall_2a
    const-string p1, "AdsessionAgent"

    const-string p2, "error, fail"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    return-void
.end method

.method public b()V
    .registers 5

    const-string v0, "AdsessionAgent"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2a

    :try_start_a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iab/omid/library/huawei/adsession/AdSession;

    const-string v3, "adsession start"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/iab/omid/library/huawei/adsession/AdSession;->start()V
    :try_end_24
    .catchall {:try_start_a .. :try_end_24} :catchall_25

    goto :goto_10

    :catchall_25
    const-string v1, "start, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2a
    return-void
.end method

.method public b(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public c()V
    .registers 4

    const-string v0, "AdsessionAgent"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2a

    :try_start_a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-virtual {v2}, Lcom/iab/omid/library/huawei/adsession/AdSession;->finish()V

    const-string v2, " adSession finish"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_24
    .catchall {:try_start_a .. :try_end_24} :catchall_25

    goto :goto_10

    :catchall_25
    const-string v1, "finish, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public c(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    :try_start_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-virtual {v1, p1}, Lcom/iab/omid/library/huawei/adsession/AdSession;->removeFriendlyObstruction(Landroid/view/View;)V
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_1e

    goto :goto_e

    :catchall_1e
    const-string p1, "AdsessionAgent"

    const-string v0, "addFriendlyObstruction, fail"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method public d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    :try_start_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/AdSession;->removeAllFriendlyObstructions()V
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_1e

    goto :goto_e

    :catchall_1e
    const-string v0, "AdsessionAgent"

    const-string v1, "removeAllFriendlyObstructions, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method public e()Lcom/huawei/openalliance/ad/ppskit/ql;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/ql;->a()Z

    move-result v0

    if-eqz v0, :cond_21

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ql;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/pt;->a(Lcom/iab/omid/library/huawei/adsession/AdSession;)Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ql;-><init>(Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;)V

    return-object v0

    :cond_21
    const/4 v0, 0x0

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/pt;->b(Lcom/iab/omid/library/huawei/adsession/AdSession;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_16
    const/4 v0, 0x0

    return-object v0
.end method

.method public g()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/iab/omid/library/huawei/adsession/AdSession;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->d:Ljava/util/List;

    return-object v0
.end method

.method public h()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pt;->e:Landroid/content/Context;

    return-object v0
.end method
