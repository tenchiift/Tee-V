###### Class com.huawei.opendevice.open.OaidDataProvider (com.huawei.opendevice.open.OaidDataProvider)
.class public Lcom/huawei/opendevice/open/OaidDataProvider;
.super Landroid/content/ContentProvider;


# static fields
.field public static final c:[Ljava/lang/String;

.field public static final d:[Ljava/lang/String;

.field public static final e:[Ljava/lang/String;


# instance fields
.field public final a:Landroid/content/UriMatcher;

.field public b:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-string v0, "limit_track"

    const-string v1, "disable_collection"

    const-string v2, "oaid"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/opendevice/open/OaidDataProvider;->c:[Ljava/lang/String;

    const-string v0, "dr3"

    const-string v1, "dr4"

    const-string v2, "dr1"

    const-string v3, "dr2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/opendevice/open/OaidDataProvider;->d:[Ljava/lang/String;

    const-string v0, "app_track_switch"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/opendevice/open/OaidDataProvider;->e:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->a:Landroid/content/UriMatcher;

    return-void
.end method

.method public static a(Landroid/content/Context;)Landroid/database/MatrixCursor;
    .registers 8

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p0

    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/huawei/opendevice/open/OaidDataProvider;->d:[Ljava/lang/String;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/jw;->E()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/jw;->F()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/jw;->G()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/jw;->H()Ljava/lang/String;

    move-result-object p0

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    aput-object v3, v5, v2

    const/4 v1, 0x2

    aput-object v4, v5, v1

    const/4 v1, 0x3

    aput-object p0, v5, v1

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/content/ContentProvider;->attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    :cond_b
    return-void
.end method

.method public final b(Ljava/lang/String;)Landroid/database/MatrixCursor;
    .registers 24

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v2}, Lha/s;->a(Landroid/content/Context;)Lcom/huawei/opendevice/open/IOaidManager;

    move-result-object v2

    const-string v3, ""

    instance-of v4, v2, Lcom/huawei/opendevice/open/PpsOaidManager;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v4, :cond_21

    move-object v3, v2

    check-cast v3, Lcom/huawei/opendevice/open/PpsOaidManager;

    invoke-virtual {v3, v0}, Lcom/huawei/opendevice/open/PpsOaidManager;->getOpenAnonymousID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0}, Lcom/huawei/opendevice/open/PpsOaidManager;->isLimitTracking(Ljava/lang/String;)Z

    move-result v0

    move-object v3, v4

    goto/16 :goto_a2

    :cond_21
    instance-of v4, v2, Lha/l;

    if-eqz v4, :cond_a1

    move-object v3, v2

    check-cast v3, Lha/l;

    const-string v4, "getOaidAndTrackLimit "

    iget-object v8, v3, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v8

    :try_start_2d
    invoke-virtual {v3, v0}, Lha/l;->g(Ljava/lang/String;)Z

    move-result v9

    iget-object v10, v3, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v10, Lha/y;

    if-eqz v9, :cond_3d

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v10, "00000000-0000-0000-0000-000000000000"

    goto :goto_41

    :cond_3d
    invoke-virtual {v10}, Lha/y;->e()Ljava/lang/String;

    move-result-object v10

    :goto_41
    const-string v11, "ATCOaidManager"

    const-string v12, "check %s track limit: %s"

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    new-array v14, v6, [Ljava/lang/Object;

    aput-object v0, v14, v5

    aput-object v13, v14, v7

    invoke-static {v11, v12, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v15, v3, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object v0, v3, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    move-object/from16 v16, v0

    check-cast v16, Lha/y;

    invoke-virtual {v3}, Lha/l;->h()Ljava/lang/String;

    move-result-object v17

    sget-object v18, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v19, 0x0

    invoke-static/range {v15 .. v21}, Lha/v;->c(Landroid/content/Context;Lha/y;Ljava/lang/String;Ljava/lang/Boolean;ZZZ)V

    new-instance v0, Landroid/util/Pair;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {v0, v10, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_72
    .catchall {:try_start_2d .. :try_end_72} :catchall_76

    :goto_72
    :try_start_72
    monitor-exit v8

    goto :goto_92

    :catchall_74
    move-exception v0

    goto :goto_9f

    :catchall_76
    move-exception v0

    const-string v3, "ATCOaidManager"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/util/Pair;

    const-string v3, ""

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {v0, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_91
    .catchall {:try_start_72 .. :try_end_91} :catchall_74

    goto :goto_72

    :goto_92
    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_a2

    :goto_9f
    :try_start_9f
    monitor-exit v8
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_74

    throw v0

    :cond_a1
    const/4 v0, 0x1

    :goto_a2
    invoke-interface {v2}, Lcom/huawei/opendevice/open/IOaidManager;->isDisableOaidCollection()Z

    move-result v2

    new-instance v4, Landroid/database/MatrixCursor;

    sget-object v8, Lcom/huawei/opendevice/open/OaidDataProvider;->c:[Ljava/lang/String;

    invoke-direct {v4, v8, v7}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v3, v8, v5

    aput-object v0, v8, v7

    aput-object v2, v8, v6

    invoke-virtual {v4, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object v4
.end method

.method public c()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.hwid.pps.oaid"

    return-object v0
.end method

.method public final d(Landroid/content/ContentValues;)V
    .registers 6

    if-eqz p1, :cond_27

    const-string v0, "package_name_list"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v0}, Lha/l;->e(Landroid/content/Context;)Lha/l;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-class v2, Ljava/util/List;

    invoke-static {p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lha/l;->f(Ljava/util/List;)V

    :cond_27
    return-void
.end method

.method public final delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    const-string p1, "OaidDataProvider"

    const-string p2, "delete"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public final e()Landroid/database/MatrixCursor;
    .registers 9

    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v0}, Lha/l;->e(Landroid/content/Context;)Lha/l;

    move-result-object v0

    iget-object v1, v0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_b
    invoke-virtual {v0}, Lha/l;->h()Ljava/lang/String;

    move-result-object v4
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_13

    :goto_f
    :try_start_f
    monitor-exit v1

    goto :goto_2a

    :catchall_11
    move-exception v0

    goto :goto_51

    :catchall_13
    move-exception v4

    const-string v5, "ATCOaidManager"

    const-string v6, "getOpenAnonymousID %s"

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v4, v7, v2

    invoke-static {v5, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v4, ""
    :try_end_29
    .catchall {:try_start_f .. :try_end_29} :catchall_11

    goto :goto_f

    :goto_2a
    const-string v1, "app_track"

    invoke-virtual {v0, v1}, Lha/l;->isLimitTracking(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/c;->isDisableOaidCollection()Z

    move-result v0

    new-instance v5, Landroid/database/MatrixCursor;

    sget-object v6, Lcom/huawei/opendevice/open/OaidDataProvider;->c:[Ljava/lang/String;

    invoke-direct {v5, v6, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v2

    aput-object v1, v6, v3

    const/4 v1, 0x2

    aput-object v0, v6, v1

    invoke-virtual {v5, v6}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object v5

    :goto_51
    :try_start_51
    monitor-exit v1
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_11

    throw v0
.end method

.method public final f(Landroid/content/ContentValues;)V
    .registers 12

    if-eqz p1, :cond_4d

    const-string v0, "limit_track"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_4d

    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v0}, Lha/l;->e(Landroid/content/Context;)Lha/l;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object v1, v0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_17
    iget-object v2, v0, Lha/l;->e:Lha/m;

    invoke-virtual {v2, p1}, Lha/m;->a(Z)V

    iget-object v3, v0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object p1, v0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Lha/y;

    invoke-virtual {v0}, Lha/l;->h()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v7, 0x1

    invoke-static/range {v3 .. v9}, Lha/v;->c(Landroid/content/Context;Lha/y;Ljava/lang/String;Ljava/lang/Boolean;ZZZ)V
    :try_end_2f
    .catchall {:try_start_17 .. :try_end_2f} :catchall_30

    goto :goto_47

    :catchall_30
    move-exception v0

    move-object p1, v0

    :try_start_32
    const-string v0, "ATCOaidManager"

    const-string v2, "updateAppTrackSwitch ex: %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_47
    monitor-exit v1

    goto :goto_4d

    :catchall_49
    move-exception v0

    move-object p1, v0

    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_32 .. :try_end_4c} :catchall_49

    throw p1

    :cond_4d
    :goto_4d
    return-void
.end method

.method public final g()Landroid/database/MatrixCursor;
    .registers 13

    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v0}, Lha/l;->e(Landroid/content/Context;)Lha/l;

    move-result-object v0

    iget-object v1, v0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_b
    iget-object v4, v0, Lha/l;->e:Lha/m;

    invoke-virtual {v4}, Lha/m;->c()Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "app_track"

    invoke-interface {v4, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_24

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_24
    invoke-interface {v4}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v4

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v6

    if-nez v6, :cond_9e

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3b
    :goto_3b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    if-eqz v6, :cond_3b

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3b

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/Boolean;

    if-nez v7, :cond_5e

    goto :goto_3b

    :cond_5e
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    iget-object v8, v0, Lha/l;->d:Lcom/huawei/openalliance/ad/ppskit/ht;

    iget-object v9, v0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    invoke-virtual {v8, v9, v7}, Lcom/huawei/openalliance/ad/ppskit/ht;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9a

    iget-object v6, v0, Lha/l;->e:Lha/m;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_3b

    const-string v8, "app_track"

    invoke-static {v8, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_88

    goto :goto_3b

    :cond_88
    invoke-virtual {v6}, Lha/m;->c()Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_3b

    :catchall_98
    move-exception v0

    goto :goto_c0

    :cond_9a
    invoke-virtual {v5, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3b

    :cond_9e
    const-string v4, ""

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v6

    if-nez v6, :cond_aa

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    :cond_aa
    iget-object v5, v0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object v6, v0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v6, Lha/y;

    invoke-virtual {v0}, Lha/l;->h()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v5 .. v11}, Lha/v;->c(Landroid/content/Context;Lha/y;Ljava/lang/String;Ljava/lang/Boolean;ZZZ)V
    :try_end_bc
    .catchall {:try_start_b .. :try_end_bc} :catchall_98

    :goto_bc
    :try_start_bc
    monitor-exit v1

    goto :goto_d6

    :catchall_be
    move-exception v0

    goto :goto_e5

    :goto_c0
    const-string v4, "ATCOaidManager"

    const-string v5, "getAppTrackSwitches ex: %s"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v0, v6, v3

    invoke-static {v4, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v4, ""
    :try_end_d5
    .catchall {:try_start_bc .. :try_end_d5} :catchall_be

    goto :goto_bc

    :goto_d6
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/huawei/opendevice/open/OaidDataProvider;->e:[Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v4, v1, v3

    invoke-virtual {v0, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object v0

    :goto_e5
    :try_start_e5
    monitor-exit v1
    :try_end_e6
    .catchall {:try_start_e5 .. :try_end_e6} :catchall_be

    throw v0
.end method

.method public final getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 3

    const-string p1, "OaidDataProvider"

    const-string v0, "getType"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final h(Landroid/content/ContentValues;)V
    .registers 12

    if-eqz p1, :cond_65

    const-string v0, "package_name"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "limit_track"

    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_65

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_65

    iget-object v1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v1}, Lha/l;->e(Landroid/content/Context;)Lha/l;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object v2, v1, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_23
    iget-object v3, v1, Lha/l;->e:Lha/m;

    invoke-virtual {v3}, Lha/m;->c()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v3, v1, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object p1, v1, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Lha/y;

    invoke-virtual {v1}, Lha/l;->h()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v7, 0x1

    invoke-static/range {v3 .. v9}, Lha/v;->c(Landroid/content/Context;Lha/y;Ljava/lang/String;Ljava/lang/Boolean;ZZZ)V
    :try_end_47
    .catchall {:try_start_23 .. :try_end_47} :catchall_48

    goto :goto_5f

    :catchall_48
    move-exception v0

    move-object p1, v0

    :try_start_4a
    const-string v0, "ATCOaidManager"

    const-string v1, "updateAppTrackSwitch ex: %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_5f
    monitor-exit v2

    goto :goto_65

    :catchall_61
    move-exception v0

    move-object p1, v0

    monitor-exit v2
    :try_end_64
    .catchall {:try_start_4a .. :try_end_64} :catchall_61

    throw p1

    :cond_65
    :goto_65
    return-void
.end method

.method public final i(Landroid/content/ContentValues;)I
    .registers 5

    if-eqz p1, :cond_22

    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    if-eqz v0, :cond_22

    const-string v0, "consent_result_type"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "consent_result"

    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/td;

    iget-object v2, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/td;-><init>(Landroid/content/Context;)V

    invoke-interface {v1, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/vc;->a(ILjava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_22
    const/4 p1, 0x0

    return p1
.end method

.method public final insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    const-string p1, "OaidDataProvider"

    const-string p2, "insert"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final j()Landroid/database/MatrixCursor;
    .registers 8

    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/opendevice/open/PpsOaidManager;->getInstance(Landroid/content/Context;)Lcom/huawei/opendevice/open/PpsOaidManager;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/huawei/opendevice/open/PpsOaidManager;->getOpenAnonymousID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/huawei/opendevice/open/PpsOaidManager;->isLimitTrackingForShow()Z

    move-result v2

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/c;->isDisableOaidCollection()Z

    move-result v0

    new-instance v3, Landroid/database/MatrixCursor;

    sget-object v4, Lcom/huawei/opendevice/open/OaidDataProvider;->c:[Ljava/lang/String;

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v4, v6

    aput-object v2, v4, v5

    const/4 v1, 0x2

    aput-object v0, v4, v1

    invoke-virtual {v3, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object v3
.end method

.method public final k(Landroid/content/ContentValues;)I
    .registers 11

    if-eqz p1, :cond_76

    const-string v0, "limit_track"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_76

    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/opendevice/open/PpsOaidManager;->getInstance(Landroid/content/Context;)Lcom/huawei/opendevice/open/PpsOaidManager;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v1, "enableLimitTracking "

    iget-object v2, v0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v2

    const/4 v3, 0x1

    :try_start_1a
    iget-object v4, v0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v4, Lha/y;

    invoke-virtual {v4}, Lha/y;->d()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "oaid_track_limit"

    invoke-interface {v5, v6, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v5, v4, Lha/y;->b:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v5

    invoke-interface {v5}, Lcom/huawei/openalliance/ad/ppskit/jw;->q()I

    move-result v5

    const-string v6, "PpsOpenDevicePreference"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "getOaidMode: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eq v3, v5, :cond_53

    if-eqz p1, :cond_53

    invoke-virtual {v4}, Lha/y;->b()Ljava/lang/String;

    :cond_53
    iget-object p1, v0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object v0, v0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v0, Lha/y;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v0, v4, v3}, Lha/v;->b(Landroid/content/Context;Lha/y;Ljava/lang/Boolean;Z)V
    :try_end_5e
    .catchall {:try_start_1a .. :try_end_5e} :catchall_5f

    goto :goto_71

    :catchall_5f
    move-exception p1

    :try_start_60
    const-string v0, "PpsOaidManager"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_71
    monitor-exit v2

    return v3

    :catchall_73
    move-exception p1

    monitor-exit v2
    :try_end_75
    .catchall {:try_start_60 .. :try_end_75} :catchall_73

    throw p1

    :cond_76
    const/4 p1, 0x0

    return p1
.end method

.method public final l(Landroid/content/ContentValues;)V
    .registers 3

    if-eqz p1, :cond_28

    const-string v0, "limit_track"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_1e

    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {v0}, Lha/s;->a(Landroid/content/Context;)Lcom/huawei/opendevice/open/IOaidManager;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/huawei/opendevice/open/IOaidManager;->resetAnonymousId(Ljava/lang/Boolean;)Ljava/lang/String;

    return-void

    :cond_1e
    iget-object p1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {p1}, Lha/s;->a(Landroid/content/Context;)Lcom/huawei/opendevice/open/IOaidManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/huawei/opendevice/open/IOaidManager;->resetAnonymousId(Ljava/lang/Boolean;)Ljava/lang/String;

    :cond_28
    return-void
.end method

.method public final onCreate()Z
    .registers 7

    const-string v0, "OaidDataProvider"

    iget-object v1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->a:Landroid/content/UriMatcher;

    const/4 v2, 0x1

    :try_start_5
    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/oaid/query"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/oaid_show_state"

    const/4 v5, 0x6

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/oaid/reset"

    const/4 v5, 0x2

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/oaid_track_limit/switch"

    const/4 v5, 0x3

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/oaid_disable_collection/switch"

    const/4 v5, 0x4

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/consent_result/update"

    const/4 v5, 0x5

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/oaid_consent_state"

    const/4 v5, 0x7

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/site_country_relation"

    const/16 v5, 0x8

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/brain_switch_show_state"

    const/16 v5, 0x9

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/app_track_switch/query_all"

    const/16 v5, 0xb

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/app_track_switch/update"

    const/16 v5, 0xc

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/app_track_switch/update_all"

    const/16 v5, 0xd

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/app_track_switch/delete"

    const/16 v5, 0xf

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "/oaid/query_show"

    const/16 v5, 0x10

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_97
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_97} :catch_9a
    .catchall {:try_start_5 .. :try_end_97} :catchall_98

    return v2

    :catchall_98
    move-exception v1

    goto :goto_9c

    :catch_9a
    move-exception v1

    goto :goto_a2

    :goto_9c
    const-string v3, "onCreate ex: "

    invoke-static {v3, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a7

    :goto_a2
    const-string v3, "onCreate "

    invoke-static {v1, v3, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_a7
    return v2
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 8

    const-string p2, " msg: "

    const-string p3, "OaidDataProvider"

    const-string p5, "query code: "

    if-nez p1, :cond_a

    goto/16 :goto_a0

    :cond_a
    const/4 v0, 0x5

    :try_start_b
    iget-object v1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    if-nez v1, :cond_1b

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    goto :goto_1b

    :catchall_16
    move-exception p1

    goto :goto_6d

    :catch_18
    move-exception p1

    goto/16 :goto_98

    :cond_1b
    :goto_1b
    iget-object v1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    if-nez v1, :cond_21

    goto/16 :goto_a0

    :cond_21
    iget-object v1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->a:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p3, p5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p5, 0x1

    if-ne p1, p5, :cond_48

    const-string p1, "UNKNOWN"

    if-eqz p4, :cond_43

    array-length p5, p4

    if-lez p5, :cond_43

    const/4 p1, 0x0

    aget-object p1, p4, p1

    :cond_43
    invoke-virtual {p0, p1}, Lcom/huawei/opendevice/open/OaidDataProvider;->b(Ljava/lang/String;)Landroid/database/MatrixCursor;

    move-result-object p1

    return-object p1

    :cond_48
    const/4 p4, 0x6

    if-ne p1, p4, :cond_50

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->j()Landroid/database/MatrixCursor;

    move-result-object p1

    return-object p1

    :cond_50
    const/16 p4, 0x8

    if-ne p1, p4, :cond_5b

    iget-object p1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/opendevice/open/OaidDataProvider;->a(Landroid/content/Context;)Landroid/database/MatrixCursor;

    move-result-object p1

    return-object p1

    :cond_5b
    const/16 p4, 0xb

    if-ne p1, p4, :cond_64

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->g()Landroid/database/MatrixCursor;

    move-result-object p1

    return-object p1

    :cond_64
    const/16 p4, 0x10

    if-ne p1, p4, :cond_a0

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;->e()Landroid/database/MatrixCursor;

    move-result-object p1
    :try_end_6c
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_6c} :catch_18
    .catchall {:try_start_b .. :try_end_6c} :catchall_16

    return-object p1

    :goto_6d
    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "query ex: "

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_74
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    goto :goto_a0

    :goto_98
    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "query "

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_74

    :cond_a0
    :goto_a0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 7

    const-string p3, "OaidDataProvider"

    const-string p4, "update code: "

    if-nez p1, :cond_8

    goto/16 :goto_a4

    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    if-nez v0, :cond_19

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    goto :goto_19

    :catchall_13
    move-exception p1

    goto/16 :goto_99

    :catch_16
    move-exception p1

    goto/16 :goto_9f

    :cond_19
    :goto_19
    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    if-nez v0, :cond_1f

    goto/16 :goto_a4

    :cond_1f
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/tn;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/tn;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/vg;->a(Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->a:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p4, 0x2

    const/4 v0, 0x1

    if-ne p1, p4, :cond_45

    invoke-virtual {p0, p2}, Lcom/huawei/opendevice/open/OaidDataProvider;->l(Landroid/content/ContentValues;)V

    return v0

    :cond_45
    const/4 p4, 0x3

    if-ne p1, p4, :cond_4d

    invoke-virtual {p0, p2}, Lcom/huawei/opendevice/open/OaidDataProvider;->k(Landroid/content/ContentValues;)I

    move-result p1

    return p1

    :cond_4d
    const/4 p4, 0x4

    if-ne p1, p4, :cond_68

    if-eqz p2, :cond_a4

    const-string p1, "disable_collection"

    invoke-virtual {p2, p1}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_a4

    iget-object p2, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    invoke-static {p2}, Lha/s;->a(Landroid/content/Context;)Lcom/huawei/opendevice/open/IOaidManager;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-interface {p2, p1}, Lcom/huawei/opendevice/open/IOaidManager;->disableOaidCollection(Z)V

    return v0

    :cond_68
    const/4 p4, 0x5

    if-ne p1, p4, :cond_70

    invoke-virtual {p0, p2}, Lcom/huawei/opendevice/open/OaidDataProvider;->i(Landroid/content/ContentValues;)I

    move-result p1

    return p1

    :cond_70
    const/4 p4, 0x7

    if-ne p1, p4, :cond_81

    iget-object p1, p0, Lcom/huawei/opendevice/open/OaidDataProvider;->b:Landroid/content/Context;

    if-nez p1, :cond_78

    return v0

    :cond_78
    new-instance p1, Lha/k;

    invoke-direct {p1, p0}, Lha/k;-><init>(Lcom/huawei/opendevice/open/OaidDataProvider;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return v0

    :cond_81
    const/16 p4, 0xc

    if-ne p1, p4, :cond_89

    invoke-virtual {p0, p2}, Lcom/huawei/opendevice/open/OaidDataProvider;->h(Landroid/content/ContentValues;)V

    return v0

    :cond_89
    const/16 p4, 0xd

    if-ne p1, p4, :cond_91

    invoke-virtual {p0, p2}, Lcom/huawei/opendevice/open/OaidDataProvider;->f(Landroid/content/ContentValues;)V

    return v0

    :cond_91
    const/16 p4, 0xf

    if-ne p1, p4, :cond_a4

    invoke-virtual {p0, p2}, Lcom/huawei/opendevice/open/OaidDataProvider;->d(Landroid/content/ContentValues;)V
    :try_end_98
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_98} :catch_16
    .catchall {:try_start_8 .. :try_end_98} :catchall_13

    return v0

    :goto_99
    const-string p2, "update ex: "

    invoke-static {p2, p3, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a4

    :goto_9f
    const-string p2, "update "

    invoke-static {p1, p2, p3}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :cond_a4
    :goto_a4
    const/4 p1, 0x0

    return p1
.end method
