###### Class ka.d (ka.d)
.class public final Lka/d;
.super Ljava/lang/Object;


# static fields
.field public static a:Landroid/content/SharedPreferences;


# direct methods
.method public static declared-synchronized a(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 5

    const-class v0, Lka/d;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lka/d;->a:Landroid/content/SharedPreferences;

    if-nez v1, :cond_29

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1d

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "aegis"

    invoke-virtual {p0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lka/d;->a:Landroid/content/SharedPreferences;

    goto :goto_29

    :catchall_1b
    move-exception p0

    goto :goto_2d

    :cond_1d
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "aegis"

    invoke-virtual {p0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lka/d;->a:Landroid/content/SharedPreferences;

    :cond_29
    :goto_29
    sget-object p0, Lka/d;->a:Landroid/content/SharedPreferences;
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_1b

    monitor-exit v0

    return-object p0

    :goto_2d
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_1b

    throw p0
.end method
