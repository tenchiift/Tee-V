###### Class com.huawei.opendevice.open.PpsOaidManager (com.huawei.opendevice.open.PpsOaidManager)
.class public final Lcom/huawei/opendevice/open/PpsOaidManager;
.super Landroidx/appcompat/view/menu/c;


# static fields
.field public static final d:[B

.field public static e:Lcom/huawei/opendevice/open/PpsOaidManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/opendevice/open/PpsOaidManager;->d:[B

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/huawei/opendevice/open/PpsOaidManager;
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    sget-object v0, Lcom/huawei/opendevice/open/PpsOaidManager;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/opendevice/open/PpsOaidManager;->e:Lcom/huawei/opendevice/open/PpsOaidManager;

    if-nez v1, :cond_12

    new-instance v1, Lcom/huawei/opendevice/open/PpsOaidManager;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Landroidx/appcompat/view/menu/c;-><init>(Landroid/content/Context;I)V

    sput-object v1, Lcom/huawei/opendevice/open/PpsOaidManager;->e:Lcom/huawei/opendevice/open/PpsOaidManager;

    goto :goto_12

    :catchall_10
    move-exception p0

    goto :goto_16

    :cond_12
    :goto_12
    sget-object p0, Lcom/huawei/opendevice/open/PpsOaidManager;->e:Lcom/huawei/opendevice/open/PpsOaidManager;

    monitor-exit v0

    return-object p0

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_10

    throw p0
.end method


# virtual methods
.method public final getOpenAnonymousID(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string p1, "getOpenAnonymousID "

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v1, Lha/y;

    invoke-virtual {v1}, Lha/y;->c()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object v3, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v3, Lha/y;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lha/v;->b(Landroid/content/Context;Lha/y;Ljava/lang/Boolean;Z)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1d

    :try_start_19
    monitor-exit v0

    return-object v1

    :catchall_1b
    move-exception p1

    goto :goto_33

    :catchall_1d
    move-exception v1

    const-string v2, "PpsOaidManager"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, ""

    monitor-exit v0

    return-object p1

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_19 .. :try_end_34} :catchall_1b

    throw p1
.end method

.method public final isLimitTracking(Ljava/lang/String;)Z
    .registers 8

    const-string p1, "isLimitTracking "

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v1, Lha/y;

    invoke-virtual {v1}, Lha/y;->a()Z

    move-result v1

    iget-object v2, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object v3, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v3, Lha/y;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lha/v;->b(Landroid/content/Context;Lha/y;Ljava/lang/Boolean;Z)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1d

    :try_start_19
    monitor-exit v0

    return v1

    :catchall_1b
    move-exception p1

    goto :goto_32

    :catchall_1d
    move-exception v1

    const-string v2, "PpsOaidManager"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_19 .. :try_end_33} :catchall_1b

    throw p1
.end method

.method public isLimitTrackingForShow()Z
    .registers 8
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    const-string v0, "isLimitTrackingForShow "

    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    :try_start_6
    iget-object v3, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v3, Lha/y;

    iget-object v4, v3, Lha/y;->b:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_24

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/b;->a(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_19

    goto :goto_24

    :cond_19
    invoke-virtual {v3}, Lha/y;->d()Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "oaid_track_limit"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    goto :goto_25

    :cond_24
    :goto_24
    const/4 v3, 0x1

    :goto_25
    iget-object v4, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object v5, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v5, Lha/y;

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4, v5, v6, v2}, Lha/v;->b(Landroid/content/Context;Lha/y;Ljava/lang/Boolean;Z)V
    :try_end_30
    .catchall {:try_start_6 .. :try_end_30} :catchall_34

    :try_start_30
    monitor-exit v1

    return v3

    :catchall_32
    move-exception v0

    goto :goto_48

    :catchall_34
    move-exception v3

    const-string v4, "PpsOaidManager"

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v1

    return v2

    :goto_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_30 .. :try_end_49} :catchall_32

    throw v0
.end method

.method public final resetAnonymousId(Ljava/lang/Boolean;)Ljava/lang/String;
    .registers 8

    const-string v0, "resetAnonymousId "

    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    iget-object v2, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v2, Lha/y;

    invoke-virtual {v2}, Lha/y;->b()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    iget-object v4, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v4, Lha/y;

    const/4 v5, 0x1

    invoke-static {v3, v4, p1, v5}, Lha/v;->b(Landroid/content/Context;Lha/y;Ljava/lang/Boolean;Z)V
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_1b

    :try_start_17
    monitor-exit v1

    return-object v2

    :catchall_19
    move-exception p1

    goto :goto_31

    :catchall_1b
    move-exception p1

    const-string v2, "PpsOaidManager"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, ""

    monitor-exit v1

    return-object p1

    :goto_31
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_17 .. :try_end_32} :catchall_19

    throw p1
.end method
