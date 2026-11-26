###### Class j7.g (j7.g)
.class public final Lj7/g;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lo7/b;


# instance fields
.field public final a:Lj7/u;

.field public final b:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "SessionManager"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lj7/g;->c:Lo7/b;

    return-void
.end method

.method public constructor <init>(Lj7/u;Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj7/g;->a:Lj7/u;

    iput-object p2, p0, Lj7/g;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a(Lj7/h;)V
    .registers 5
    .param p1    # Lj7/h;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;
        }
    .end annotation

    if-eqz p1, :cond_2b

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lj7/g;->a:Lj7/u;

    new-instance v1, Lj7/z;

    invoke-direct {v1, p1}, Lj7/z;-><init>(Lj7/h;)V

    invoke-interface {v0, v1}, Lj7/u;->b1(Lj7/z;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    return-void

    :catch_12
    const-class p1, Lj7/u;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "addSessionManagerListener"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "Unable to call %s on %s."

    sget-object v1, Lj7/g;->c:Lo7/b;

    invoke-virtual {v1, p1, v0}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2b
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "SessionManagerListener can\'t be null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Z)V
    .registers 8

    sget-object v0, Lj7/g;->c:Lo7/b;

    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_9
    iget-object v3, p0, Lj7/g;->b:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v3, "End session for %s"

    iget-object v5, v0, Lo7/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, p0, Lj7/g;->a:Lj7/u;

    invoke-interface {v3, p1}, Lj7/u;->z0(Z)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_23} :catch_24

    return-void

    :catch_24
    const-class p1, Lj7/u;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "endCurrentSession"

    aput-object v4, v3, v1

    aput-object p1, v3, v2

    const-string p1, "Unable to call %s on %s."

    invoke-virtual {v0, p1, v3}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final c()Lj7/c;
    .registers 3
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lj7/g;->d()Lj7/f;

    move-result-object v0

    if-eqz v0, :cond_12

    instance-of v1, v0, Lj7/c;

    if-eqz v1, :cond_12

    check-cast v0, Lj7/c;

    return-object v0

    :cond_12
    const/4 v0, 0x0

    return-object v0
.end method

.method public final d()Lj7/f;
    .registers 5
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    :try_start_5
    iget-object v0, p0, Lj7/g;->a:Lj7/u;

    invoke-interface {v0}, Lj7/u;->i()Lz7/a;

    move-result-object v0

    invoke-static {v0}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj7/f;
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_11} :catch_12

    return-object v0

    :catch_12
    const-class v0, Lj7/u;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "getWrappedCurrentSession"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "Unable to call %s on %s."

    sget-object v2, Lj7/g;->c:Lo7/b;

    invoke-virtual {v2, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final e(Lj7/h;)V
    .registers 5
    .param p1    # Lj7/h;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    if-nez p1, :cond_8

    return-void

    :cond_8
    :try_start_8
    iget-object v0, p0, Lj7/g;->a:Lj7/u;

    new-instance v1, Lj7/z;

    invoke-direct {v1, p1}, Lj7/z;-><init>(Lj7/h;)V

    invoke-interface {v0, v1}, Lj7/u;->I(Lj7/z;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_12} :catch_13

    return-void

    :catch_13
    const-class p1, Lj7/u;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "removeSessionManagerListener"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "Unable to call %s on %s."

    sget-object v1, Lj7/g;->c:Lo7/b;

    invoke-virtual {v1, p1, v0}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
