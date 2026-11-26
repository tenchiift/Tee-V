###### Class q7.v (q7.v)
.class public final Lq7/v;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lq7/p;

.field public static final b:Lq7/q;

.field public static c:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lq7/n;

    const-string v1, "0\u0082\u0005\u00c80\u0082\u0003\u00b0\u00a0\u0003\u0002\u0001\u0002\u0002\u0014\u0010\u008ae\u0008s\u00f9/\u008eQ\u00ed"

    invoke-static {v1}, Lq7/r;->e1(Ljava/lang/String;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lq7/t;-><init>([B)V

    new-instance v0, Lq7/o;

    const-string v1, "0\u0082\u0006\u00040\u0082\u0003\u00ec\u00a0\u0003\u0002\u0001\u0002\u0002\u0014\u0003\u00a3\u00b2\u00ad\u00d7\u00e1r\u00cak\u00ec"

    invoke-static {v1}, Lq7/r;->e1(Ljava/lang/String;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lq7/t;-><init>([B)V

    new-instance v0, Lq7/p;

    const-string v1, "0\u0082\u0004C0\u0082\u0003+\u00a0\u0003\u0002\u0001\u0002\u0002\t\u0000\u00c2\u00e0\u0087FdJ0\u008d0"

    invoke-static {v1}, Lq7/r;->e1(Ljava/lang/String;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lq7/t;-><init>([B)V

    sput-object v0, Lq7/v;->a:Lq7/p;

    new-instance v0, Lq7/q;

    const-string v1, "0\u0082\u0004\u00a80\u0082\u0003\u0090\u00a0\u0003\u0002\u0001\u0002\u0002\t\u0000\u00d5\u0085\u00b8l}\u00d3N\u00f50"

    invoke-static {v1}, Lq7/r;->e1(Ljava/lang/String;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lq7/t;-><init>([B)V

    sput-object v0, Lq7/v;->b:Lq7/q;

    return-void
.end method

.method public static declared-synchronized a(Landroid/content/Context;)V
    .registers 3

    const-class v0, Lq7/v;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lq7/v;->c:Landroid/content/Context;

    if-nez v1, :cond_15

    if-eqz p0, :cond_13

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lq7/v;->c:Landroid/content/Context;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_11

    monitor-exit v0

    return-void

    :catchall_11
    move-exception p0

    goto :goto_1e

    :cond_13
    monitor-exit v0

    return-void

    :cond_15
    :try_start_15
    const-string p0, "GoogleCertificates"

    const-string v1, "GoogleCertificates has been initialized already"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c
    .catchall {:try_start_15 .. :try_end_1c} :catchall_11

    monitor-exit v0

    return-void

    :goto_1e
    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_11

    throw p0
.end method
