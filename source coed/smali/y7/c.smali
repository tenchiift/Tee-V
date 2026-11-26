###### Class y7.c (y7.c)
.class public final Ly7/c;
.super Ljava/lang/Object;


# static fields
.field public static final b:Ly7/c;


# instance fields
.field public a:Ly7/b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ly7/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput-object v1, v0, Ly7/c;->a:Ly7/b;

    sput-object v0, Ly7/c;->b:Ly7/c;

    return-void
.end method

.method public static a(Landroid/content/Context;)Ly7/b;
    .registers 3

    sget-object v0, Ly7/c;->b:Ly7/c;

    monitor-enter v0

    :try_start_3
    iget-object v1, v0, Ly7/c;->a:Ly7/b;

    if-nez v1, :cond_1b

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_14

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_14

    :catchall_12
    move-exception p0

    goto :goto_1f

    :cond_14
    :goto_14
    new-instance v1, Ly7/b;

    invoke-direct {v1, p0}, Ly7/b;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ly7/c;->a:Ly7/b;

    :cond_1b
    iget-object p0, v0, Ly7/c;->a:Ly7/b;
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_12

    monitor-exit v0

    return-object p0

    :goto_1f
    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_12

    throw p0
.end method
