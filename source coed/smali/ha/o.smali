###### Class ha.o (ha.o)
.class public final Lha/o;
.super Ljava/lang/Object;


# static fields
.field public static b:Lha/o;

.field public static final c:[B

.field public static final d:[B


# instance fields
.field public a:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lha/o;->c:[B

    new-array v0, v0, [B

    sput-object v0, Lha/o;->d:[B

    return-void
.end method

.method public static a(Landroid/content/Context;)Lha/o;
    .registers 3

    sget-object v0, Lha/o;->c:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lha/o;->b:Lha/o;

    if-nez v1, :cond_17

    new-instance v1, Lha/o;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    iput-object p0, v1, Lha/o;->a:Landroid/content/Context;

    sput-object v1, Lha/o;->b:Lha/o;

    goto :goto_17

    :catchall_15
    move-exception p0

    goto :goto_1b

    :cond_17
    :goto_17
    sget-object p0, Lha/o;->b:Lha/o;

    monitor-exit v0

    return-object p0

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_15

    throw p0
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 5

    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "legal_interest_open_oaid"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final c()Ljava/lang/String;
    .registers 5

    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "location_confirm_result_key"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final d(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "location_confirm_result_key"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public final e()Ljava/lang/String;
    .registers 5

    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "legal_interest_result_key"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final f(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "legal_interest_result_key"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public final g()Ljava/lang/String;
    .registers 5

    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "switch_confirm_result_key"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final h(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "switch_confirm_result_key"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public final i()Ljava/lang/String;
    .registers 5

    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "reset_confirm_result_key"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final j(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "reset_confirm_result_key"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public final k(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "recommendation_switch_confirm_result_key"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public final l(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "main_app_track_key"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public final m()Ljava/lang/String;
    .registers 5

    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "recommendation_switch_confirm_result_key"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final n(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "sub_app_track_key"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_19
    move-exception p1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public final o()Ljava/lang/String;
    .registers 5

    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "main_app_track_key"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final p()Ljava/lang/String;
    .registers 5

    sget-object v0, Lha/o;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lha/o;->q()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "sub_app_track_key"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final q()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lha/o;->a:Landroid/content/Context;

    const-string v1, "consent_confirm_sp"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method
