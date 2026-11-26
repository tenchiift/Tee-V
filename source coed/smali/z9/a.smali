###### Class z9.a (z9.a)
.class public final Lz9/a;
.super Ljava/lang/Object;


# static fields
.field public static final d:Ljava/lang/Object;

.field public static volatile e:Lz9/a;


# instance fields
.field public a:Ljava/lang/String;

.field public b:J

.field public c:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lz9/a;->d:Ljava/lang/Object;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lz9/a;
    .registers 5

    sget-object v0, Lz9/a;->e:Lz9/a;

    if-nez v0, :cond_34

    sget-object v0, Lz9/a;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_7
    sget-object v1, Lz9/a;->e:Lz9/a;

    if-nez v1, :cond_30

    new-instance v1, Lz9/a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_2e

    :try_start_10
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_1a

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    :cond_1a
    const-string v2, "MarketHomeCountry.DataStorage"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    iput-object p0, v1, Lz9/a;->c:Landroid/content/SharedPreferences;
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_23} :catch_24
    .catchall {:try_start_10 .. :try_end_23} :catchall_2e

    goto :goto_2b

    :catch_24
    :try_start_24
    const-string p0, "HomeCountrySharedPreference"

    const-string v2, "getSharedPreference error"

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2b
    sput-object v1, Lz9/a;->e:Lz9/a;

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_32

    :cond_30
    :goto_30
    monitor-exit v0

    goto :goto_34

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_24 .. :try_end_33} :catchall_2e

    throw p0

    :cond_34
    :goto_34
    sget-object p0, Lz9/a;->e:Lz9/a;

    return-object p0
.end method


# virtual methods
.method public final b(J)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lz9/a;->c:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "effectiveduration"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-void

    :catch_10
    const-string p1, "HomeCountrySharedPreference"

    const-string p2, "setEffectiveDuration, putLong error"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lz9/a;->c:Landroid/content/SharedPreferences;

    :try_start_2
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "homeCountryInProvider"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "providerUpdateTime"

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_20} :catch_21

    return-void

    :catch_21
    const-string p1, "HomeCountrySharedPreference"

    const-string v0, "setHomeCountryInProvider, putString error"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lz9/a;->a:Ljava/lang/String;

    if-eqz p1, :cond_b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    :goto_8
    iput-wide v0, p0, Lz9/a;->b:J

    return-void

    :cond_b
    const-wide/16 v0, 0x0

    goto :goto_8
.end method
