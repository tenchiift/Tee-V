###### Class j7.f (j7.f)
.class public abstract Lj7/f;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lo7/b;


# instance fields
.field public final a:Lj7/s;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "Session"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lj7/f;->b:Lo7/b;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj7/y;

    invoke-direct {v0, p0}, Lj7/y;-><init>(Lj7/f;)V

    :try_start_8
    invoke-static {p1}, Lcom/google/android/gms/internal/cast/a4;->a(Landroid/content/Context;)Lcom/google/android/gms/internal/cast/e7;

    move-result-object p1

    invoke-interface {p1, p2, p3, v0}, Lcom/google/android/gms/internal/cast/e7;->p0(Ljava/lang/String;Ljava/lang/String;Lj7/y;)Lj7/s;

    move-result-object p1
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_10} :catch_11
    .catch Lj7/x; {:try_start_8 .. :try_end_10} :catch_11

    goto :goto_2a

    :catch_11
    sget-object p1, Lcom/google/android/gms/internal/cast/a4;->a:Lo7/b;

    const-class p2, Lcom/google/android/gms/internal/cast/e7;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const-string v0, "newSessionImpl"

    const/4 v1, 0x0

    aput-object v0, p3, v1

    const/4 v0, 0x1

    aput-object p2, p3, v0

    const-string p2, "Unable to call %s on %s."

    invoke-virtual {p1, p2, p3}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    :goto_2a
    iput-object p1, p0, Lj7/f;->a:Lj7/s;

    return-void
.end method


# virtual methods
.method public abstract a(Z)V
.end method

.method public b()J
    .registers 3

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final c()Z
    .registers 5

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    const/4 v0, 0x0

    iget-object v1, p0, Lj7/f;->a:Lj7/s;

    if-eqz v1, :cond_26

    :try_start_a
    invoke-interface {v1}, Lj7/s;->n0()Z

    move-result v0
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_e} :catch_f

    return v0

    :catch_f
    const-class v1, Lj7/s;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "isConnected"

    aput-object v3, v2, v0

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-string v1, "Unable to call %s on %s."

    sget-object v3, Lj7/f;->b:Lo7/b;

    invoke-virtual {v3, v1, v2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_26
    return v0
.end method

.method public d(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method

.method public e(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method

.method public abstract f(Landroid/os/Bundle;)V
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
.end method

.method public abstract g(Landroid/os/Bundle;)V
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
.end method

.method public h(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method
