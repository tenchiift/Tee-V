###### Class c8.e (c8.e)
.class public final Lc8/e;
.super Ljava/lang/Object;


# static fields
.field public static a:Landroid/content/SharedPreferences;


# direct methods
.method public static a(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Landroid/content/SharedPreferences;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lc8/e;->a:Landroid/content/SharedPreferences;

    if-nez v1, :cond_17

    new-instance v1, Lc8/f;

    invoke-direct {v1, p0}, Lc8/f;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lh8/c;->a(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    sput-object p0, Lc8/e;->a:Landroid/content/SharedPreferences;

    goto :goto_17

    :catchall_15
    move-exception p0

    goto :goto_1b

    :cond_17
    :goto_17
    sget-object p0, Lc8/e;->a:Landroid/content/SharedPreferences;

    monitor-exit v0

    return-object p0

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_15

    throw p0
.end method
