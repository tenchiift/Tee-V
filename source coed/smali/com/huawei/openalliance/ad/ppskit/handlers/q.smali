###### Class com.huawei.openalliance.ad.ppskit.handlers.q (com.huawei.openalliance.ad.ppskit.handlers.q)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/q;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "DEMigrationHandler"

.field private static final b:Ljava/lang/String; = "pps_de_migration"


# instance fields
.field private c:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/q;->c:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 8

    const-string v0, "DEMigrationHandler"

    const-string v1, "Failed to migrate "

    :try_start_4
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a()Z

    move-result v2

    if-eqz v2, :cond_43

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/q;->c:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v2

    const-string v3, "pps_de_migration"

    const/4 v4, 0x4

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v3, p1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_43

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/q;->c:Landroid/content/Context;

    invoke-virtual {v2, v3, p1}, Landroid/content/Context;->moveSharedPreferencesFrom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3c

    :catchall_3a
    move-exception p1

    goto :goto_44

    :cond_3c
    :goto_3c
    const/4 v1, 0x1

    invoke-interface {v4, p1, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_43
    .catchall {:try_start_4 .. :try_end_43} :catchall_3a

    :cond_43
    return-void

    :goto_44
    const-string v1, "migrateFile ex: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 8

    const-string v0, "DEMigrationHandler"

    const-string v1, "Failed to migrate "

    :try_start_4
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a()Z

    move-result v2

    if-eqz v2, :cond_43

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/q;->c:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v2

    const-string v3, "pps_de_migration"

    const/4 v4, 0x4

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v3, p1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_43

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/q;->c:Landroid/content/Context;

    invoke-virtual {v2, v3, p1}, Landroid/content/Context;->moveDatabaseFrom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3c

    :catchall_3a
    move-exception p1

    goto :goto_44

    :cond_3c
    :goto_3c
    const/4 v1, 0x1

    invoke-interface {v4, p1, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_43
    .catchall {:try_start_4 .. :try_end_43} :catchall_3a

    :cond_43
    return-void

    :goto_44
    const-string v1, "migrateFile ex: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
