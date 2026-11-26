###### Class ha.l (ha.l)
.class public final Lha/l;
.super Landroidx/appcompat/view/menu/c;


# static fields
.field public static final f:[B

.field public static volatile g:Lha/l;


# instance fields
.field public final d:Lcom/huawei/openalliance/ad/ppskit/ht;

.field public final e:Lha/m;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lha/l;->f:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroidx/appcompat/view/menu/c;-><init>(Landroid/content/Context;I)V

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v1, Lha/l$a;

    invoke-direct {v1, p0}, Lha/l$a;-><init>(Lha/l;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ht;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/ht;-><init>()V

    iput-object v2, p0, Lha/l;->d:Lcom/huawei/openalliance/ad/ppskit/ht;

    iget-object v2, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v2, Lha/y;

    invoke-virtual {v2}, Lha/y;->a()Z

    move-result v2

    new-instance v3, Lha/m;

    iget-object v4, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    invoke-direct {v3, v4, v2}, Lha/m;-><init>(Landroid/content/Context;Z)V

    iput-object v3, p0, Lha/l;->e:Lha/m;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/we;->a()Lcom/huawei/openalliance/ad/ppskit/we;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/we;->a(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    if-eqz v2, :cond_41

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_38

    goto :goto_41

    :cond_38
    new-instance v0, Lha/w;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lha/w;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->m(Ljava/lang/Runnable;)V

    :cond_41
    :goto_41
    return-void
.end method

.method public static e(Landroid/content/Context;)Lha/l;
    .registers 3

    sget-object v0, Lha/l;->g:Lha/l;

    if-nez v0, :cond_19

    sget-object v0, Lha/l;->f:[B

    monitor-enter v0

    :try_start_7
    sget-object v1, Lha/l;->g:Lha/l;

    if-nez v1, :cond_15

    new-instance v1, Lha/l;

    invoke-direct {v1, p0}, Lha/l;-><init>(Landroid/content/Context;)V

    sput-object v1, Lha/l;->g:Lha/l;

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_17

    :cond_15
    :goto_15
    monitor-exit v0

    goto :goto_19

    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_13

    throw p0

    :cond_19
    :goto_19
    sget-object p0, Lha/l;->g:Lha/l;

    return-object p0
.end method


# virtual methods
.method public final f(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lha/l;->e:Lha/m;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_54

    :cond_f
    invoke-virtual {v1}, Lha/m;->c()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1b
    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "app_track"

    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_30

    goto :goto_1b

    :cond_30
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1b

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1b

    :cond_3a
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3e

    goto :goto_54

    :catchall_3e
    move-exception p1

    :try_start_3f
    const-string v1, "ATCOaidManager"

    const-string v2, "deleteAppTrackSwitches ex %s "

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_54
    monitor-exit v0

    return-void

    :catchall_56
    move-exception p1

    monitor-exit v0
    :try_end_58
    .catchall {:try_start_3f .. :try_end_58} :catchall_56

    throw p1
.end method

.method public final g(Ljava/lang/String;)Z
    .registers 15

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/b;->a(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_b

    goto/16 :goto_fe

    :cond_b
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_fe

    const-string v1, "UNKNOWN"

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1b

    goto/16 :goto_fe

    :cond_1b
    iget-object v3, p0, Lha/l;->d:Lcom/huawei/openalliance/ad/ppskit/ht;

    invoke-virtual {v3, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ht;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const-string v3, "app_track"

    iget-object v4, p0, Lha/l;->e:Lha/m;

    if-eqz v0, :cond_4b

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_46

    invoke-static {v3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_46

    :cond_37
    invoke-virtual {v4}, Lha/m;->c()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_46
    :goto_46
    invoke-virtual {v4}, Lha/m;->b()Z

    move-result p1

    return p1

    :cond_4b
    invoke-virtual {v4}, Lha/m;->c()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_5b

    invoke-interface {v0, p1, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    :cond_5b
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    iget-boolean v7, v4, Lha/m;->b:Z

    iget-object v8, v4, Lha/m;->c:Lha/x;

    iget-object v8, v8, Lha/x;->a:Landroid/content/Context;

    const-string v9, "atc_app_ins"

    const/4 v10, 0x4

    invoke-virtual {v8, v9, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    const-string v9, "atc_update_time"

    invoke-interface {v8, v9}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_84

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v9, v10, v11}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_8a

    :cond_84
    const-wide/16 v10, 0x0

    invoke-interface {v8, v9, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    :goto_8a
    iget-object v8, v4, Lha/m;->a:Landroid/content/Context;

    invoke-static {v8, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->l(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v12, v8, v10

    if-gez v12, :cond_95

    goto :goto_96

    :cond_95
    const/4 v7, 0x0

    :goto_96
    if-nez v7, :cond_a3

    invoke-virtual {v4}, Lha/m;->b()Z

    move-result v4

    if-eqz v4, :cond_a3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v4}, Lha/l;->resetAnonymousId(Ljava/lang/Boolean;)Ljava/lang/String;

    :cond_a3
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_af
    :goto_af
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ed

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    if-eqz v4, :cond_af

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    instance-of v8, v8, Ljava/lang/Boolean;

    if-nez v8, :cond_c6

    goto :goto_af

    :cond_c6
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_af

    invoke-static {v8, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_af

    invoke-static {v8, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_df

    goto :goto_af

    :cond_df
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_af

    const/4 v0, 0x1

    goto :goto_ee

    :cond_ed
    const/4 v0, 0x0

    :goto_ee
    if-nez v7, :cond_f4

    if-eqz v0, :cond_f3

    goto :goto_f4

    :cond_f3
    const/4 v2, 0x0

    :cond_f4
    :goto_f4
    invoke-interface {v5, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v5, p1, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v7

    :cond_fe
    :goto_fe
    return v2
.end method

.method public final getOpenAnonymousID(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v1, Lha/y;

    invoke-virtual {p0, p1}, Lha/l;->isLimitTracking(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "00000000-0000-0000-0000-000000000000"

    goto :goto_17

    :cond_13
    invoke-virtual {v1}, Lha/y;->e()Ljava/lang/String;

    move-result-object p1
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_1b

    :goto_17
    :try_start_17
    monitor-exit v0

    return-object p1

    :catchall_19
    move-exception p1

    goto :goto_35

    :catchall_1b
    move-exception p1

    const-string v1, "ATCOaidManager"

    const-string v2, "getOpenAnonymousID %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p1, ""

    monitor-exit v0

    return-object p1

    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_17 .. :try_end_36} :catchall_19

    throw p1
.end method

.method public final h()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/b;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lha/l;->e:Lha/m;

    invoke-virtual {v0}, Lha/m;->b()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v1, Lha/y;

    if-eqz v0, :cond_20

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "00000000-0000-0000-0000-000000000000"

    return-object v0

    :cond_20
    invoke-virtual {v1}, Lha/y;->e()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final isLimitTracking(Ljava/lang/String;)Z
    .registers 19

    move-object/from16 v1, p0

    const-string v2, "isLimitTracking "

    iget-object v3, v1, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v3

    const/4 v4, 0x1

    :try_start_8
    invoke-virtual/range {p0 .. p1}, Lha/l;->g(Ljava/lang/String;)Z

    move-result v0

    const-string v5, "ATCOaidManager"

    const-string v6, "check %s track limit: %s"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object p1, v8, v9

    aput-object v7, v8, v4

    invoke-static {v5, v6, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v10, v1, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object v5, v1, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    move-object v11, v5

    check-cast v11, Lha/y;

    invoke-virtual {v1}, Lha/l;->h()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v14, 0x0

    invoke-static/range {v10 .. v16}, Lha/v;->c(Landroid/content/Context;Lha/y;Ljava/lang/String;Ljava/lang/Boolean;ZZZ)V
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_37

    :try_start_33
    monitor-exit v3

    return v0

    :catchall_35
    move-exception v0

    goto :goto_4b

    :catchall_37
    move-exception v0

    const-string v5, "ATCOaidManager"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v3

    return v4

    :goto_4b
    monitor-exit v3
    :try_end_4c
    .catchall {:try_start_33 .. :try_end_4c} :catchall_35

    throw v0
.end method

.method public final resetAnonymousId(Ljava/lang/Boolean;)Ljava/lang/String;
    .registers 11

    const-string p1, "resetAnonymousId "

    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    const-string v0, "ATCOaidManager"

    const-string v2, "resetAnonymousId"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v0, Lha/y;

    invoke-virtual {v0}, Lha/y;->b()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object v3, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v3, Lha/y;

    invoke-virtual {p0}, Lha/l;->h()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v6, 0x1

    invoke-static/range {v2 .. v8}, Lha/v;->c(Landroid/content/Context;Lha/y;Ljava/lang/String;Ljava/lang/Boolean;ZZZ)V
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_2b

    :try_start_26
    monitor-exit v1

    return-object v0

    :catchall_28
    move-exception v0

    move-object p1, v0

    goto :goto_41

    :catchall_2b
    move-exception v0

    const-string v2, "ATCOaidManager"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, ""

    monitor-exit v1

    return-object p1

    :goto_41
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_26 .. :try_end_42} :catchall_28

    throw p1
.end method

###### Class ha.l.a (ha.l$a)
.class public final Lha/l$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lha/l;


# direct methods
.method public constructor <init>(Lha/l;)V
    .registers 2

    iput-object p1, p0, Lha/l$a;->a:Lha/l;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    const-string p1, "ATCOaidManager"

    const-string v0, "unInstallReceiver dataString is empty, "

    if-nez p2, :cond_7

    goto :goto_62

    :cond_7
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_9
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    invoke-direct {v3, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_2c
    move-exception p2

    goto :goto_63

    :cond_2e
    const/16 v0, 0x8

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_62

    const-string p2, "android.intent.extra.REPLACING"

    invoke-virtual {v3, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    const-string v3, "isReplacing %s"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v4, v5, v2

    invoke-static {p1, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p2, :cond_62

    iget-object p2, p0, Lha/l$a;->a:Lha/l;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5a

    goto :goto_62

    :cond_5a
    new-instance v3, Lfa/d;

    invoke-direct {v3, v1, p2, v0}, Lfa/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V
    :try_end_62
    .catchall {:try_start_9 .. :try_end_62} :catchall_2c

    :cond_62
    :goto_62
    return-void

    :goto_63
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p2, v0, v2

    const-string p2, "unInstallReceiver exception, %s"

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
