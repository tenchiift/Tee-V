###### Class ru.ok.tracer.TracerInitializer (ru.ok.tracer.TracerInitializer)
.class public final Lru/ok/tracer/TracerInitializer;
.super Ljava/lang/Object;

# interfaces
.implements Lrf/a;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final create(Landroid/content/Context;)Ljava/lang/Object;
    .registers 13

    sget-object v0, Lze/i;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_12b

    sput-object p1, Lze/i;->d:Landroid/content/Context;

    instance-of v0, p1, Lze/c;

    if-eqz v0, :cond_49

    :try_start_f
    move-object v0, p1

    check-cast v0, Lze/c;

    invoke-interface {v0}, Lze/c;->b()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    const/16 v3, 0x10

    if-ge v2, v3, :cond_26

    const/16 v2, 0x10

    :cond_26
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lze/l;

    invoke-interface {v4}, Lze/l;->a()Ljb/a;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2f

    :catch_44
    nop

    goto :goto_4b

    :cond_46
    sput-object v3, Lze/i;->j:Ljava/lang/Object;
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_48} :catch_44

    goto :goto_4b

    :cond_49
    sget-object v0, Ltf/c;->a:Ltf/c;

    :goto_4b
    sget-object v0, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object v0

    sget-object v2, Lze/b;->a:Ljb/a;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Lze/a;

    const/4 v3, 0x0

    if-eqz v2, :cond_5f

    check-cast v0, Lze/a;

    goto :goto_60

    :cond_5f
    move-object v0, v3

    :goto_60
    if-nez v0, :cond_6d

    new-instance v0, Lze/a$a;

    invoke-direct {v0}, Lze/a$a;-><init>()V

    new-instance v2, Lze/a;

    invoke-direct {v2, v0}, Lze/a;-><init>(Lze/a$a;)V

    move-object v0, v2

    :cond_6d
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcf/b;->c(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v2

    new-instance v4, Lze/k;

    iget-object v5, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iget-object v6, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v2}, Lcf/a;->a(Landroid/content/pm/PackageInfo;)J

    move-result-wide v9

    const-string v2, "tracer_mapping_uuid"

    invoke-static {p1, v2}, Laf/a;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_123

    const-string v7, "00000000-0000-0000-0000-000000000000"

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_95

    move-object v7, v3

    goto :goto_96

    :cond_95
    move-object v7, v2

    :goto_96
    const-string v2, "tracer_environment"

    invoke-static {p1, v2}, Laf/a;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v4 .. v10}, Lze/k;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    sput-object v4, Lze/i;->c:Lze/k;

    new-instance v2, Lld/r;

    invoke-direct {v2, p1, v1}, Lld/r;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Ltf/d;

    invoke-direct {v1, v2}, Ltf/d;-><init>(Lpc/a;)V

    sput-object v1, Luf/a;->a:Ltf/d;

    new-instance v1, Lqf/b;

    invoke-direct {v1, p1}, Lqf/b;-><init>(Landroid/content/Context;)V

    sput-object v1, Lze/i;->e:Lqf/b;

    new-instance v1, Lqf/c;

    invoke-direct {v1, p1}, Lqf/c;-><init>(Landroid/content/Context;)V

    sput-object v1, Lze/i;->f:Lqf/c;

    iget-object v0, v0, Lze/a;->a:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_10b

    sget-object v1, Lze/i;->f:Lqf/c;

    if-eqz v1, :cond_c8

    goto :goto_c9

    :cond_c8
    move-object v1, v3

    :goto_c9
    iget-object v2, v1, Lqf/c;->e:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_cc
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :goto_d5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v7, v1, Lqf/c;->e:Ljava/util/ArrayList;

    invoke-static {v6, v5, v7}, Lqf/c$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Z

    move-result v5

    or-int/2addr v4, v5

    goto :goto_d5

    :catchall_f5
    move-exception v0

    move-object p1, v0

    goto :goto_109

    :cond_f8
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_fa
    .catchall {:try_start_cc .. :try_end_fa} :catchall_f5

    monitor-exit v2

    if-nez v4, :cond_fe

    goto :goto_10b

    :cond_fe
    new-instance v0, Landroidx/core/view/insets/b;

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Landroidx/core/view/insets/b;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Ltf/h;->a(Ljava/lang/Runnable;)V

    goto :goto_10b

    :goto_109
    monitor-exit v2

    throw p1

    :cond_10b
    :goto_10b
    sget-object v0, Ltf/c;->a:Ltf/c;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Application;

    new-instance v0, Lze/j;

    sget-object v1, Lze/i;->e:Lqf/b;

    if-eqz v1, :cond_11a

    move-object v3, v1

    :cond_11a
    invoke-direct {v0, v3}, Lze/j;-><init>(Lqf/b;)V

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    sget-object p1, Lze/i;->a:Lze/i;

    return-object p1

    :cond_123
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Could not find build UUID. Is Tracer plugin configured properly?"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_12b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Tracer already initialized!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final dependencies()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lrf/a<",
            "*>;>;>;"
        }
    .end annotation

    const-class v0, Lru/ok/tracer/utils/LoggerInitializer;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
