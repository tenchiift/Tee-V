###### Class androidx.appcompat.view.menu.c (androidx.appcompat.view.menu.c)
.class public abstract Landroidx/appcompat/view/menu/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/opendevice/open/IOaidManager;


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 21

    move-object/from16 v1, p0

    packed-switch p2, :pswitch_data_d4

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    move-object/from16 v0, p1

    iput-object v0, v1, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    return-void

    :pswitch_d
    move-object/from16 v0, p1

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, v1, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    new-instance v2, Lha/y;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iput-object v3, v2, Lha/y;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    iput-object v3, v2, Lha/y;->a:Landroid/content/Context;

    const-string v4, "pps_opendevice"

    const/4 v5, 0x4

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v6, "opendevice"

    const-string v7, ""

    const-string v8, "oaid_disable_collection"

    const-string v9, "oaid_track_limit"

    const-string v10, "PpsOpenDevicePreference"

    const-string v11, "oaid"

    const-string v12, "fail to access sp in CE region "

    :try_start_45
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a()Z

    move-result v13

    if-eqz v13, :cond_d0

    invoke-interface {v4, v11, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_d0

    const-string v13, "read from DE region"

    invoke-static {v10, v13}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v6, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3, v11, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    invoke-interface {v3, v9, v14}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15

    invoke-interface {v3, v8, v14}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v16

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v17

    if-eqz v17, :cond_86

    const-string v3, "read from CE region"

    invoke-static {v10, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_76
    .catchall {:try_start_45 .. :try_end_76} :catchall_9b

    :try_start_76
    invoke-virtual {v0, v6, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3, v11, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v3, v9, v14}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15

    invoke-interface {v3, v8, v14}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v16
    :try_end_86
    .catchall {:try_start_76 .. :try_end_86} :catchall_89

    :cond_86
    :goto_86
    move/from16 v0, v16

    goto :goto_9d

    :catchall_89
    move-exception v0

    :try_start_8a
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    goto :goto_86

    :catchall_9b
    move-exception v0

    goto :goto_cb

    :goto_9d
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_d0

    const-string v5, "previous oaid exists, write to current sp"

    invoke-static {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v11, v13}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v4, v9, v15}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v4, v8, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz v3, :cond_d0

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v11}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, v9}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_ca
    .catchall {:try_start_8a .. :try_end_ca} :catchall_9b

    goto :goto_d0

    :goto_cb
    const-string v3, "migrateOldSp "

    invoke-static {v3, v10, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_d0
    :goto_d0
    iput-object v2, v1, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_d4
    .packed-switch 0x1
        :pswitch_d
    .end packed-switch
.end method


# virtual methods
.method public c(Landroid/view/MenuItem;)Landroid/view/MenuItem;
    .registers 4

    instance-of v0, p1, Ln0/b;

    if-eqz v0, :cond_2e

    check-cast p1, Ln0/b;

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v0, Lv/g;

    if-nez v0, :cond_13

    new-instance v0, Lv/g;

    invoke-direct {v0}, Lv/g;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    :cond_13
    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v0, Lv/g;

    invoke-virtual {v0, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/MenuItem;

    if-nez v0, :cond_2d

    new-instance v0, Landroidx/appcompat/view/menu/MenuItemWrapperICS;

    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroidx/appcompat/view/menu/MenuItemWrapperICS;-><init>(Landroid/content/Context;Ln0/b;)V

    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v1, Lv/g;

    invoke-virtual {v1, p1, v0}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2d
    return-object v0

    :cond_2e
    return-object p1
.end method

.method public d(Landroid/view/SubMenu;)Landroid/view/SubMenu;
    .registers 4

    instance-of v0, p1, Ln0/c;

    if-eqz v0, :cond_2e

    check-cast p1, Ln0/c;

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    check-cast v0, Lv/g;

    if-nez v0, :cond_13

    new-instance v0, Lv/g;

    invoke-direct {v0}, Lv/g;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    :cond_13
    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    check-cast v0, Lv/g;

    invoke-virtual {v0, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SubMenu;

    if-nez v0, :cond_2d

    new-instance v0, Landroidx/appcompat/view/menu/t;

    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->a:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroidx/appcompat/view/menu/o;-><init>(Landroid/content/Context;Ln0/a;)V

    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    check-cast v1, Lv/g;

    invoke-virtual {v1, p1, v0}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2d
    return-object v0

    :cond_2e
    return-object p1
.end method

.method public disableOaidCollection(Z)V
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v1, Lha/y;

    invoke-virtual {v1}, Lha/y;->d()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "oaid_disable_collection"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_1a
    move-exception p1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    throw p1
.end method

.method public isDisableOaidCollection()Z
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v1, Lha/y;

    invoke-virtual {v1}, Lha/y;->d()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "oaid_disable_collection"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public setResetOaid(Z)V
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/view/menu/c;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/appcompat/view/menu/c;->b:Ljava/lang/Object;

    check-cast v1, Lha/y;

    invoke-virtual {v1}, Lha/y;->d()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "oaid_key_reset_oaid"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_1a
    move-exception p1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    throw p1
.end method
