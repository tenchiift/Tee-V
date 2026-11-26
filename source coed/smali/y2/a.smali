###### Class y2.a (y2.a)
.class public final Ly2/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ly2/a;

.field public static b:Ly2/d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ly2/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ly2/a;->a:Ly2/a;

    return-void
.end method

.method public static final a(Landroid/content/Context;)Ly2/d;
    .registers 4

    sget-object v0, Ly2/a;->b:Ly2/d;

    if-nez v0, :cond_31

    sget-object v1, Ly2/a;->a:Ly2/a;

    monitor-enter v1

    :try_start_7
    sget-object v0, Ly2/a;->b:Ly2/d;
    :try_end_9
    .catchall {:try_start_7 .. :try_end_9} :catchall_18

    if-eqz v0, :cond_d

    monitor-exit v1

    return-object v0

    :cond_d
    :try_start_d
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    instance-of v2, v0, Ly2/e;

    if-eqz v2, :cond_1a

    check-cast v0, Ly2/e;

    goto :goto_1b

    :catchall_18
    move-exception p0

    goto :goto_2f

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    if-eqz v0, :cond_22

    invoke-interface {v0}, Ly2/e;->a()Ly2/d;

    move-result-object p0

    goto :goto_2b

    :cond_22
    new-instance v0, Ly2/d$a;

    invoke-direct {v0, p0}, Ly2/d$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ly2/d$a;->a()Ly2/f;

    move-result-object p0

    :goto_2b
    sput-object p0, Ly2/a;->b:Ly2/d;
    :try_end_2d
    .catchall {:try_start_d .. :try_end_2d} :catchall_18

    monitor-exit v1

    return-object p0

    :goto_2f
    :try_start_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_18

    throw p0

    :cond_31
    return-object v0
.end method
