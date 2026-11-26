###### Class com.applovin.impl.n4 (com.applovin.impl.n4)
.class public Lcom/applovin/impl/n4;
.super Lcom/applovin/impl/h4;


# static fields
.field static final synthetic p:Z = true


# instance fields
.field private final h:Lcom/applovin/impl/r7;

.field private final i:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

.field private final k:Lcom/iab/omid/library/applovin/adsession/media/VastProperties;

.field private final l:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final m:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final n:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final o:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/r7;)V
    .registers 8

    invoke-direct {p0, p1}, Lcom/applovin/impl/h4;-><init>(Lcom/applovin/impl/sdk/AppLovinAdBase;)V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/n4;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/n4;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/n4;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/n4;->n:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/n4;->o:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Lcom/applovin/impl/n4;->h:Lcom/applovin/impl/r7;

    invoke-virtual {p1}, Lcom/applovin/impl/r7;->m1()J

    move-result-wide v0

    long-to-float v0, v0

    invoke-virtual {p1}, Lcom/applovin/impl/r7;->m1()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    const/4 p1, 0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_41

    sget-object v0, Lcom/iab/omid/library/applovin/adsession/media/Position;->STANDALONE:Lcom/iab/omid/library/applovin/adsession/media/Position;

    invoke-static {p1, v0}, Lcom/iab/omid/library/applovin/adsession/media/VastProperties;->createVastPropertiesForNonSkippableMedia(ZLcom/iab/omid/library/applovin/adsession/media/Position;)Lcom/iab/omid/library/applovin/adsession/media/VastProperties;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/n4;->k:Lcom/iab/omid/library/applovin/adsession/media/VastProperties;

    return-void

    :cond_41
    sget-object v1, Lcom/iab/omid/library/applovin/adsession/media/Position;->STANDALONE:Lcom/iab/omid/library/applovin/adsession/media/Position;

    invoke-static {v0, p1, v1}, Lcom/iab/omid/library/applovin/adsession/media/VastProperties;->createVastPropertiesForSkippableMedia(FZLcom/iab/omid/library/applovin/adsession/media/Position;)Lcom/iab/omid/library/applovin/adsession/media/VastProperties;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/n4;->k:Lcom/iab/omid/library/applovin/adsession/media/VastProperties;

    return-void
.end method

.method private synthetic a(FZ)V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    if-eqz p2, :cond_6

    const/4 p2, 0x0

    goto :goto_8

    :cond_6
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_8
    invoke-virtual {v0, p1, p2}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->start(FF)V

    return-void
.end method

.method private synthetic a(Z)V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    if-eqz p1, :cond_6

    const/4 p1, 0x0

    goto :goto_8

    :cond_6
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_8
    invoke-virtual {v0, p1}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->volumeChange(F)V

    return-void
.end method

.method public static synthetic i(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->s()V

    return-void
.end method

.method public static synthetic j(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->u()V

    return-void
.end method

.method private synthetic k()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    invoke-virtual {v0}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->bufferFinish()V

    return-void
.end method

.method public static synthetic k(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->n()V

    return-void
.end method

.method private synthetic l()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    invoke-virtual {v0}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->bufferStart()V

    return-void
.end method

.method public static synthetic l(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->k()V

    return-void
.end method

.method private synthetic m()V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/media/InteractionType;->CLICK:Lcom/iab/omid/library/applovin/adsession/media/InteractionType;

    invoke-virtual {v0, v1}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->adUserInteraction(Lcom/iab/omid/library/applovin/adsession/media/InteractionType;)V

    return-void
.end method

.method public static synthetic m(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->o()V

    return-void
.end method

.method private synthetic n()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    invoke-virtual {v0}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->complete()V

    return-void
.end method

.method public static synthetic n(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->l()V

    return-void
.end method

.method private synthetic o()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    invoke-virtual {v0}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->firstQuartile()V

    return-void
.end method

.method public static synthetic o(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->p()V

    return-void
.end method

.method private synthetic p()V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/h4;->g:Lcom/iab/omid/library/applovin/adsession/AdEvents;

    iget-object v1, p0, Lcom/applovin/impl/n4;->k:Lcom/iab/omid/library/applovin/adsession/media/VastProperties;

    nop

    return-void
.end method

.method public static synthetic p(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->r()V

    return-void
.end method

.method private synthetic q()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    invoke-virtual {v0}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->midpoint()V

    return-void
.end method

.method public static synthetic q(Lcom/applovin/impl/n4;FZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/applovin/impl/n4;->a(FZ)V

    return-void
.end method

.method private synthetic r()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    invoke-virtual {v0}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->pause()V

    return-void
.end method

.method public static synthetic r(Lcom/applovin/impl/n4;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/applovin/impl/n4;->a(Z)V

    return-void
.end method

.method private synthetic s()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    invoke-virtual {v0}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->resume()V

    return-void
.end method

.method public static synthetic s(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->m()V

    return-void
.end method

.method private synthetic t()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    invoke-virtual {v0}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->skipped()V

    return-void
.end method

.method public static synthetic t(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->q()V

    return-void
.end method

.method private synthetic u()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    invoke-virtual {v0}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->thirdQuartile()V

    return-void
.end method

.method public static synthetic u(Lcom/applovin/impl/n4;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/n4;->t()V

    return-void
.end method


# virtual methods
.method public A()V
    .registers 3

    new-instance v0, Lc5/k0;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lc5/k0;-><init>(Ljava/lang/Object;I)V

    const-string v1, "track resumed"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public B()V
    .registers 3

    new-instance v0, Lah/a5;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lah/a5;-><init>(Ljava/lang/Object;I)V

    const-string v1, "track skipped"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public C()V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/n4;->o:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Lab/d;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lab/d;-><init>(Ljava/lang/Object;I)V

    const-string v1, "track third quartile"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_15
    return-void
.end method

.method public a()Lcom/iab/omid/library/applovin/adsession/AdSessionConfiguration;
    .registers 5

    :try_start_0
    sget-object v0, Lcom/iab/omid/library/applovin/adsession/CreativeType;->VIDEO:Lcom/iab/omid/library/applovin/adsession/CreativeType;

    sget-object v1, Lcom/iab/omid/library/applovin/adsession/ImpressionType;->BEGIN_TO_RENDER:Lcom/iab/omid/library/applovin/adsession/ImpressionType;

    sget-object v2, Lcom/iab/omid/library/applovin/adsession/Owner;->NATIVE:Lcom/iab/omid/library/applovin/adsession/Owner;

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v2, v3}, Lcom/iab/omid/library/applovin/adsession/AdSessionConfiguration;->createAdSessionConfiguration(Lcom/iab/omid/library/applovin/adsession/CreativeType;Lcom/iab/omid/library/applovin/adsession/ImpressionType;Lcom/iab/omid/library/applovin/adsession/Owner;Lcom/iab/omid/library/applovin/adsession/Owner;Z)Lcom/iab/omid/library/applovin/adsession/AdSessionConfiguration;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    return-object v0

    :catchall_c
    move-exception v0

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lcom/applovin/impl/h4;->c:Lcom/applovin/impl/sdk/p;

    iget-object v2, p0, Lcom/applovin/impl/h4;->d:Ljava/lang/String;

    const-string v3, "Failed to create ad session configuration"

    invoke-virtual {v1, v2, v3, v0}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1c
    const/4 v0, 0x0

    return-object v0
.end method

.method public a(Landroid/webkit/WebView;)Lcom/iab/omid/library/applovin/adsession/AdSessionContext;
    .registers 13

    sget-boolean p1, Lcom/applovin/impl/n4;->p:Z

    if-nez p1, :cond_13

    iget-object p1, p0, Lcom/applovin/impl/n4;->h:Lcom/applovin/impl/r7;

    invoke-virtual {p1}, Lcom/applovin/impl/r7;->e1()Lcom/applovin/impl/t7;

    move-result-object p1

    if-eqz p1, :cond_d

    goto :goto_13

    :cond_d
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :cond_13
    :goto_13
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/applovin/impl/n4;->h:Lcom/applovin/impl/r7;

    invoke-virtual {v0}, Lcom/applovin/impl/r7;->e1()Lcom/applovin/impl/t7;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/t7;->b()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_26
    :goto_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_107

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/applovin/impl/s7;

    invoke-virtual {v1}, Lcom/applovin/impl/s7;->c()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_48

    invoke-virtual {v1}, Lcom/applovin/impl/s7;->b()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/applovin/impl/w7;->e:Lcom/applovin/impl/w7;

    iget-object v3, p0, Lcom/applovin/impl/h4;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v1, v2, v3}, Lcom/applovin/impl/d8;->a(Ljava/util/Set;Lcom/applovin/impl/w7;Lcom/applovin/impl/sdk/l;)V

    goto :goto_26

    :cond_48
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_51
    :goto_51
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/applovin/impl/y7;

    invoke-virtual {v4}, Lcom/applovin/impl/y7;->b()Ljava/lang/String;

    move-result-object v5

    const-string v6, "omid"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_51

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_51

    :cond_6d
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7f

    invoke-virtual {v1}, Lcom/applovin/impl/s7;->b()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/applovin/impl/w7;->d:Lcom/applovin/impl/w7;

    iget-object v3, p0, Lcom/applovin/impl/h4;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v1, v2, v3}, Lcom/applovin/impl/d8;->a(Ljava/util/Set;Lcom/applovin/impl/w7;Lcom/applovin/impl/sdk/l;)V

    goto :goto_26

    :cond_7f
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_8a
    :goto_8a
    if-ge v6, v4, :cond_b2

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lcom/applovin/impl/y7;

    :try_start_94
    new-instance v8, Ljava/net/URL;

    invoke-virtual {v7}, Lcom/applovin/impl/y7;->c()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v8, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_a0
    .catchall {:try_start_94 .. :try_end_a0} :catchall_a1

    goto :goto_8a

    :catchall_a1
    move-exception v7

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v8

    if-eqz v8, :cond_8a

    iget-object v8, p0, Lcom/applovin/impl/h4;->c:Lcom/applovin/impl/sdk/p;

    iget-object v9, p0, Lcom/applovin/impl/h4;->d:Ljava/lang/String;

    const-string v10, "Failed to parse JavaScript resource url"

    invoke-virtual {v8, v9, v10, v7}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8a

    :cond_b2
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_c5

    invoke-virtual {v1}, Lcom/applovin/impl/s7;->b()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/applovin/impl/w7;->e:Lcom/applovin/impl/w7;

    iget-object v3, p0, Lcom/applovin/impl/h4;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v1, v2, v3}, Lcom/applovin/impl/d8;->a(Ljava/util/Set;Lcom/applovin/impl/w7;Lcom/applovin/impl/sdk/l;)V

    goto/16 :goto_26

    :cond_c5
    invoke-virtual {v1}, Lcom/applovin/impl/s7;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/applovin/impl/s7;->d()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e6

    invoke-static {v4}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_e6

    invoke-virtual {v1}, Lcom/applovin/impl/s7;->b()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/applovin/impl/w7;->e:Lcom/applovin/impl/w7;

    iget-object v3, p0, Lcom/applovin/impl/h4;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v1, v2, v3}, Lcom/applovin/impl/d8;->a(Ljava/util/Set;Lcom/applovin/impl/w7;Lcom/applovin/impl/sdk/l;)V

    goto/16 :goto_26

    :cond_e6
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_ea
    if-ge v5, v1, :cond_26

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/net/URL;

    invoke-static {v3}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_ff

    invoke-static {v4, v6, v3}, Lcom/iab/omid/library/applovin/adsession/VerificationScriptResource;->createVerificationScriptResourceWithParameters(Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;)Lcom/iab/omid/library/applovin/adsession/VerificationScriptResource;

    move-result-object v6

    goto :goto_103

    :cond_ff
    invoke-static {v6}, Lcom/iab/omid/library/applovin/adsession/VerificationScriptResource;->createVerificationScriptResourceWithoutParameters(Ljava/net/URL;)Lcom/iab/omid/library/applovin/adsession/VerificationScriptResource;

    move-result-object v6

    :goto_103
    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ea

    :cond_107
    iget-object v0, p0, Lcom/applovin/impl/h4;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->g0()Lcom/applovin/impl/l4;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/l4;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_128

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p1

    if-eqz p1, :cond_127

    iget-object p1, p0, Lcom/applovin/impl/h4;->c:Lcom/applovin/impl/sdk/p;

    iget-object v0, p0, Lcom/applovin/impl/h4;->d:Ljava/lang/String;

    const-string v1, "JavaScript SDK content not loaded successfully"

    invoke-virtual {p1, v0, v1}, Lcom/applovin/impl/sdk/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_127
    return-object v2

    :cond_128
    :try_start_128
    iget-object v1, p0, Lcom/applovin/impl/h4;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/l;->g0()Lcom/applovin/impl/l4;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/l4;->b()Lcom/iab/omid/library/applovin/adsession/Partner;

    move-result-object v1

    iget-object v3, p0, Lcom/applovin/impl/n4;->h:Lcom/applovin/impl/r7;

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/ad/b;->getOpenMeasurementContentUrl()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/applovin/impl/n4;->h:Lcom/applovin/impl/r7;

    invoke-virtual {v4}, Lcom/applovin/impl/sdk/ad/b;->getOpenMeasurementCustomReferenceData()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v0, p1, v3, v4}, Lcom/iab/omid/library/applovin/adsession/AdSessionContext;->createNativeAdSessionContext(Lcom/iab/omid/library/applovin/adsession/Partner;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lcom/iab/omid/library/applovin/adsession/AdSessionContext;

    move-result-object v2
    :try_end_142
    .catchall {:try_start_128 .. :try_end_142} :catchall_143

    goto :goto_153

    :catchall_143
    move-exception p1

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    if-eqz v0, :cond_153

    iget-object v0, p0, Lcom/applovin/impl/h4;->c:Lcom/applovin/impl/sdk/p;

    iget-object v1, p0, Lcom/applovin/impl/h4;->d:Ljava/lang/String;

    const-string v3, "Failed to create ad session context"

    invoke-virtual {v0, v1, v3, p1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_153
    :goto_153
    return-object v2
.end method

.method public a(Lcom/iab/omid/library/applovin/adsession/AdSession;)V
    .registers 5

    :try_start_0
    invoke-static {p1}, Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;->createMediaEvents(Lcom/iab/omid/library/applovin/adsession/AdSession;)Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/n4;->j:Lcom/iab/omid/library/applovin/adsession/media/MediaEvents;
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-void

    :catchall_7
    move-exception p1

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/applovin/impl/h4;->c:Lcom/applovin/impl/sdk/p;

    iget-object v1, p0, Lcom/applovin/impl/h4;->d:Ljava/lang/String;

    const-string v2, "Failed to create media events"

    invoke-virtual {v0, v1, v2, p1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_17
    return-void
.end method

.method public b(FZ)V
    .registers 6

    iget-object v0, p0, Lcom/applovin/impl/n4;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_14

    new-instance v0, Lcom/applovin/impl/ja;

    invoke-direct {v0, p0, p1, p2}, Lcom/applovin/impl/ja;-><init>(Lcom/applovin/impl/n4;FZ)V

    const-string p1, "track started"

    invoke-virtual {p0, p1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_14
    return-void
.end method

.method public b(Z)V
    .registers 3

    new-instance v0, Lcom/applovin/impl/ha;

    invoke-direct {v0, p0, p1}, Lcom/applovin/impl/ha;-><init>(Lcom/applovin/impl/n4;Z)V

    const-string p1, "track volume changed"

    invoke-virtual {p0, p1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public h()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/xa;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/applovin/impl/xa;-><init>(Ljava/lang/Object;I)V

    const-string v1, "track loaded"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public i()V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/n4;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Lcom/applovin/impl/a9;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/applovin/impl/a9;-><init>(Ljava/lang/Object;I)V

    const-string v1, "buffer finished"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_15
    return-void
.end method

.method public j()V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/n4;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Landroidx/mediarouter/media/c0;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Landroidx/mediarouter/media/c0;-><init>(Ljava/lang/Object;I)V

    const-string v1, "buffer started"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_15
    return-void
.end method

.method public v()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/ia;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/applovin/impl/ia;-><init>(Ljava/lang/Object;I)V

    const-string v1, "track clicked"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public w()V
    .registers 3

    new-instance v0, Lah/p5;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Lah/p5;-><init>(Ljava/lang/Object;I)V

    const-string v1, "track completed"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public x()V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/n4;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Landroidx/mediarouter/media/b0;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Landroidx/mediarouter/media/b0;-><init>(Ljava/lang/Object;I)V

    const-string v1, "track first quartile"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_15
    return-void
.end method

.method public y()V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/n4;->n:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Landroidx/core/view/insets/b;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, Landroidx/core/view/insets/b;-><init>(Ljava/lang/Object;I)V

    const-string v1, "track midpoint"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_15
    return-void
.end method

.method public z()V
    .registers 3

    new-instance v0, Lah/o;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lah/o;-><init>(Ljava/lang/Object;I)V

    const-string v1, "track paused"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/h4;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.applovin.impl.ha (com.applovin.impl.ha)
.class public final synthetic Lcom/applovin/impl/ha;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/applovin/impl/n4;

.field public final synthetic b:Z


# direct methods
.method public synthetic constructor <init>(Lcom/applovin/impl/n4;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/ha;->a:Lcom/applovin/impl/n4;

    iput-boolean p2, p0, Lcom/applovin/impl/ha;->b:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/ha;->a:Lcom/applovin/impl/n4;

    iget-boolean v1, p0, Lcom/applovin/impl/ha;->b:Z

    invoke-static {v0, v1}, Lcom/applovin/impl/n4;->r(Lcom/applovin/impl/n4;Z)V

    return-void
.end method

###### Class com.applovin.impl.ja (com.applovin.impl.ja)
.class public final synthetic Lcom/applovin/impl/ja;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/applovin/impl/n4;

.field public final synthetic b:F

.field public final synthetic c:Z


# direct methods
.method public synthetic constructor <init>(Lcom/applovin/impl/n4;FZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/ja;->a:Lcom/applovin/impl/n4;

    iput p2, p0, Lcom/applovin/impl/ja;->b:F

    iput-boolean p3, p0, Lcom/applovin/impl/ja;->c:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/ja;->b:F

    iget-boolean v1, p0, Lcom/applovin/impl/ja;->c:Z

    iget-object v2, p0, Lcom/applovin/impl/ja;->a:Lcom/applovin/impl/n4;

    invoke-static {v2, v0, v1}, Lcom/applovin/impl/n4;->q(Lcom/applovin/impl/n4;FZ)V

    return-void
.end method
