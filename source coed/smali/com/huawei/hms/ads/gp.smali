###### Class com.huawei.hms.ads.gp (com.huawei.hms.ads.gp)
.class public Lcom/huawei/hms/ads/gp;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/gx;
.implements Lcom/huawei/hms/ads/hl;


# static fields
.field public static final Code:Ljava/lang/String; = "1.2.4"

.field private static I:Z = false

.field private static final V:Ljava/lang/String; = "AdsessionAgent"


# instance fields
.field private B:Landroid/content/Context;

.field private final Z:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/iab/omid/library/huawei/adsession/AdSession;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.adsession.AdSession"

    invoke-static {v0}, Lcom/huawei/hms/ads/hb;->Code(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/hms/ads/gp;->I:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    return-void
.end method

.method private static Code(Lcom/iab/omid/library/huawei/adsession/AdSession;)Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;
    .registers 1

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lcom/iab/omid/library/huawei/adsession/AdSession;->getAdSessionStatePublisher()Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;

    move-result-object p0

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method private Code(Lcom/huawei/hms/ads/hf;Lcom/huawei/hms/ads/hp;)V
    .registers 6

    const-string v0, "AdsessionAgent"

    if-nez p2, :cond_a

    const-string p1, "init AdSessionContext failed"

    :goto_6
    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {}, Lcom/huawei/hms/ads/hg;->Code()Z

    move-result v1

    if-eqz v1, :cond_24

    new-instance v1, Lcom/huawei/hms/ads/hg;

    iget-object v2, p0, Lcom/huawei/hms/ads/gp;->B:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/hms/ads/hg;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, p2, v2}, Lcom/huawei/hms/ads/hg;->Code(Lcom/huawei/hms/ads/hp;Ljava/lang/String;)Lcom/iab/omid/library/huawei/adsession/AdSessionContext;

    move-result-object p2

    if-nez p2, :cond_21

    const-string p1, "adSessionContext is null"

    goto :goto_6

    :cond_21
    invoke-direct {p0, p2, p1}, Lcom/huawei/hms/ads/gp;->Code(Lcom/iab/omid/library/huawei/adsession/AdSessionContext;Lcom/huawei/hms/ads/hf;)V

    :cond_24
    return-void
.end method

.method private Code(Lcom/iab/omid/library/huawei/adsession/AdSessionContext;Lcom/huawei/hms/ads/hf;)V
    .registers 5

    const-string v0, "AdsessionAgent"

    :try_start_2
    invoke-static {}, Lcom/huawei/hms/ads/hf;->Code()Z

    move-result v1

    if-eqz v1, :cond_35

    if-nez p2, :cond_b

    goto :goto_35

    :cond_b
    invoke-virtual {p2}, Lcom/huawei/hms/ads/hf;->V()Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;

    move-result-object p2

    if-nez p2, :cond_17

    const-string p1, "adSessionConfiguration is null"

    :goto_13
    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    const-string v1, "initAdSession"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/gp;->B:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/hms/ads/gp;->Code(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-static {p2, p1}, Lcom/iab/omid/library/huawei/adsession/AdSession;->createAdSession(Lcom/iab/omid/library/huawei/adsession/AdSessionConfiguration;Lcom/iab/omid/library/huawei/adsession/AdSessionContext;)Lcom/iab/omid/library/huawei/adsession/AdSession;

    move-result-object p1

    goto :goto_2a

    :cond_29
    const/4 p1, 0x0

    :goto_2a
    if-nez p1, :cond_2f

    const-string p1, "adSession is null"

    goto :goto_13

    :cond_2f
    iget-object p2, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_35
    :goto_35
    const-string p1, "init AdSession failed"
    :try_end_37
    .catchall {:try_start_2 .. :try_end_37} :catchall_38

    goto :goto_13

    :catchall_38
    const-string p1, "initAdSession error"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private Code(Ljava/util/List;Lcom/huawei/hms/ads/hf;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/beans/metadata/Om;",
            ">;",
            "Lcom/huawei/hms/ads/hf;",
            ")V"
        }
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/hp;->Code()Z

    move-result v0

    const-string v1, "AdsessionAgent"

    if-nez v0, :cond_e

    const-string p1, "init VerficationScriptResourceWrapper failed"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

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

    check-cast v0, Lcom/huawei/openalliance/ad/beans/metadata/Om;

    const-string v2, "Init Verfication Script"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/hms/ads/hp;

    invoke-direct {v2}, Lcom/huawei/hms/ads/hp;-><init>()V

    invoke-virtual {v2, v0}, Lcom/huawei/hms/ads/hp;->Code(Lcom/huawei/openalliance/ad/beans/metadata/Om;)V

    invoke-direct {p0, p2, v2}, Lcom/huawei/hms/ads/gp;->Code(Lcom/huawei/hms/ads/hf;Lcom/huawei/hms/ads/hp;)V

    goto :goto_12

    :cond_2f
    return-void
.end method

.method public static Code()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/hms/ads/gp;->I:Z

    return v0
.end method

.method private static Code(Landroid/content/Context;)Z
    .registers 1

    nop

    const/4 p0, 0x1

    return p0
.end method

.method private static V(Lcom/iab/omid/library/huawei/adsession/AdSession;)Ljava/lang/String;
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
.method public B()V
    .registers 4

    const-string v0, "AdsessionAgent"

    iget-object v1, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2a

    :try_start_a
    iget-object v1, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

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

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_24
    .catchall {:try_start_a .. :try_end_24} :catchall_25

    goto :goto_10

    :catchall_25
    const-string v1, "finish, fail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2a
    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public C()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    :try_start_8
    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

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

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method public Code(Landroid/content/Context;Ljava/util/List;Lcom/huawei/hms/ads/hf;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/beans/metadata/Om;",
            ">;",
            "Lcom/huawei/hms/ads/hf;",
            ")V"
        }
    .end annotation

    invoke-static {}, Lcom/huawei/hms/ads/gp;->Code()Z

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

    const-string v0, "init"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/gp;->B:Landroid/content/Context;

    invoke-direct {p0, p2, p3}, Lcom/huawei/hms/ads/gp;->Code(Ljava/util/List;Lcom/huawei/hms/ads/hf;)V

    return-void

    :cond_20
    const-string p1, "oms is empty or sessionWrapper is null, not init"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_26
    :goto_26
    const-string p1, "not available, not init"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    :try_start_8
    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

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

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method public Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    if-eqz p2, :cond_31

    invoke-static {}, Lcom/huawei/hms/ads/hk;->Code()Z

    move-result v0

    if-eqz v0, :cond_31

    :try_start_10
    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-static {p2}, Lcom/huawei/hms/ads/hk;->Code(Lcom/huawei/hms/ads/hk;)Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;

    move-result-object v2

    invoke-virtual {v1, p1, v2, p3}, Lcom/iab/omid/library/huawei/adsession/AdSession;->addFriendlyObstruction(Landroid/view/View;Lcom/iab/omid/library/huawei/adsession/FriendlyObstructionPurpose;Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_2a

    goto :goto_16

    :catchall_2a
    const-string p1, "AdsessionAgent"

    const-string p2, "addFriendlyObstruction-f, fail"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/hj;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    if-eqz p1, :cond_31

    invoke-static {}, Lcom/huawei/hms/ads/hj;->Code()Z

    move-result v0

    if-eqz v0, :cond_31

    :try_start_10
    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-static {p1}, Lcom/huawei/hms/ads/hj;->Code(Lcom/huawei/hms/ads/hj;)Lcom/iab/omid/library/huawei/adsession/ErrorType;

    move-result-object v2

    invoke-virtual {v1, v2, p2}, Lcom/iab/omid/library/huawei/adsession/AdSession;->error(Lcom/iab/omid/library/huawei/adsession/ErrorType;Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_2a

    goto :goto_16

    :catchall_2a
    const-string p1, "AdsessionAgent"

    const-string p2, "error, fail"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    return-void
.end method

.method public F()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-static {v0}, Lcom/huawei/hms/ads/gp;->V(Lcom/iab/omid/library/huawei/adsession/AdSession;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_16
    const/4 v0, 0x0

    return-object v0
.end method

.method public I()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->B:Landroid/content/Context;

    return-object v0
.end method

.method public I(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    :try_start_8
    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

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

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method public S()Lcom/huawei/hms/ads/hh;
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-static {}, Lcom/huawei/hms/ads/hh;->Code()Z

    move-result v0

    if-eqz v0, :cond_21

    new-instance v0, Lcom/huawei/hms/ads/hh;

    iget-object v1, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdSession;

    invoke-static {v1}, Lcom/huawei/hms/ads/gp;->Code(Lcom/iab/omid/library/huawei/adsession/AdSession;)Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/hh;-><init>(Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;)V

    return-object v0

    :cond_21
    const/4 v0, 0x0

    return-object v0
.end method

.method public V()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/iab/omid/library/huawei/adsession/AdSession;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    return-object v0
.end method

.method public V(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public Z()V
    .registers 5

    const-string v0, "AdsessionAgent"

    iget-object v1, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2a

    :try_start_a
    iget-object v1, p0, Lcom/huawei/hms/ads/gp;->Z:Ljava/util/List;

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

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/iab/omid/library/huawei/adsession/AdSession;->start()V
    :try_end_24
    .catchall {:try_start_a .. :try_end_24} :catchall_25

    goto :goto_10

    :catchall_25
    const-string v1, "start, fail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2a
    return-void
.end method
