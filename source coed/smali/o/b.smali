###### Class o.b (o.b)
.class public final Lo/b;
.super Lk7/c;


# static fields
.field public static volatile b:Lo/b;

.field public static final c:Lo/a;


# instance fields
.field public final a:Lo/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lo/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo/b;->c:Lo/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lo/c;

    invoke-direct {v0}, Lo/c;-><init>()V

    iput-object v0, p0, Lo/b;->a:Lo/c;

    return-void
.end method

.method public static s()Lo/b;
    .registers 2

    sget-object v0, Lo/b;->b:Lo/b;

    if-eqz v0, :cond_7

    sget-object v0, Lo/b;->b:Lo/b;

    return-object v0

    :cond_7
    const-class v0, Lo/b;

    monitor-enter v0

    :try_start_a
    sget-object v1, Lo/b;->b:Lo/b;

    if-nez v1, :cond_18

    new-instance v1, Lo/b;

    invoke-direct {v1}, Lo/b;-><init>()V

    sput-object v1, Lo/b;->b:Lo/b;

    goto :goto_18

    :catchall_16
    move-exception v1

    goto :goto_1c

    :cond_18
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_a .. :try_end_19} :catchall_16

    sget-object v0, Lo/b;->b:Lo/b;

    return-object v0

    :goto_1c
    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_16

    throw v1
.end method


# virtual methods
.method public final t(Ljava/lang/Runnable;)V
    .registers 5

    iget-object v0, p0, Lo/b;->a:Lo/c;

    iget-object v1, v0, Lo/c;->c:Landroid/os/Handler;

    if-nez v1, :cond_1e

    iget-object v1, v0, Lo/c;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_9
    iget-object v2, v0, Lo/c;->c:Landroid/os/Handler;

    if-nez v2, :cond_1a

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v2}, Lo/c;->s(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v2

    iput-object v2, v0, Lo/c;->c:Landroid/os/Handler;

    goto :goto_1a

    :catchall_18
    move-exception p1

    goto :goto_1c

    :cond_1a
    :goto_1a
    monitor-exit v1

    goto :goto_1e

    :goto_1c
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_9 .. :try_end_1d} :catchall_18

    throw p1

    :cond_1e
    :goto_1e
    iget-object v0, v0, Lo/c;->c:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
