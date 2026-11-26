###### Class com.google.android.gms.internal.cast.b (com.google.android.gms.internal.cast.b)
.class public final Lcom/google/android/gms/internal/cast/b;
.super Landroidx/mediarouter/media/w$a;


# static fields
.field public static final b:Lo7/b;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/v8;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "MediaRouterCallback"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/b;->b:Lo7/b;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/cast/v8;)V
    .registers 2

    invoke-direct {p0}, Landroidx/mediarouter/media/w$a;-><init>()V

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/b;->a:Lcom/google/android/gms/internal/cast/v8;

    return-void
.end method


# virtual methods
.method public final d(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 5

    :try_start_0
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/b;->a:Lcom/google/android/gms/internal/cast/v8;

    iget-object v0, p2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->r:Landroid/os/Bundle;

    invoke-interface {p1, p2, v0}, Lcom/google/android/gms/internal/cast/v8;->K0(Landroid/os/Bundle;Ljava/lang/String;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    const-class p1, Lcom/google/android/gms/internal/cast/v8;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "onRouteAdded"

    const/4 v1, 0x0

    aput-object v0, p2, v1

    const/4 v0, 0x1

    aput-object p1, p2, v0

    const-string p1, "Unable to call %s on %s."

    sget-object v0, Lcom/google/android/gms/internal/cast/b;->b:Lo7/b;

    invoke-virtual {v0, p1, p2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final e(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 5

    :try_start_0
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/b;->a:Lcom/google/android/gms/internal/cast/v8;

    iget-object v0, p2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->r:Landroid/os/Bundle;

    invoke-interface {p1, p2, v0}, Lcom/google/android/gms/internal/cast/v8;->T0(Landroid/os/Bundle;Ljava/lang/String;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    const-class p1, Lcom/google/android/gms/internal/cast/v8;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "onRouteChanged"

    const/4 v1, 0x0

    aput-object v0, p2, v1

    const/4 v0, 0x1

    aput-object p1, p2, v0

    const-string p1, "Unable to call %s on %s."

    sget-object v0, Lcom/google/android/gms/internal/cast/b;->b:Lo7/b;

    invoke-virtual {v0, p1, p2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final f(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 5

    :try_start_0
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/b;->a:Lcom/google/android/gms/internal/cast/v8;

    iget-object v0, p2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->r:Landroid/os/Bundle;

    invoke-interface {p1, p2, v0}, Lcom/google/android/gms/internal/cast/v8;->Y0(Landroid/os/Bundle;Ljava/lang/String;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    const-class p1, Lcom/google/android/gms/internal/cast/v8;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "onRouteRemoved"

    const/4 v1, 0x0

    aput-object v0, p2, v1

    const/4 v0, 0x1

    aput-object p1, p2, v0

    const-string p1, "Unable to call %s on %s."

    sget-object v0, Lcom/google/android/gms/internal/cast/b;->b:Lo7/b;

    invoke-virtual {v0, p1, p2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final h(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 6

    iget p1, p2, Landroidx/mediarouter/media/w$g;->k:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    return-void

    :cond_6
    :try_start_6
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/b;->a:Lcom/google/android/gms/internal/cast/v8;

    iget-object v1, p2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->r:Landroid/os/Bundle;

    invoke-interface {p1, p2, v1}, Lcom/google/android/gms/internal/cast/v8;->h1(Landroid/os/Bundle;Ljava/lang/String;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_f} :catch_10

    return-void

    :catch_10
    const-class p1, Lcom/google/android/gms/internal/cast/v8;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const-string v1, "onRouteSelected"

    const/4 v2, 0x0

    aput-object v1, p2, v2

    aput-object p1, p2, v0

    const-string p1, "Unable to call %s on %s."

    sget-object v0, Lcom/google/android/gms/internal/cast/b;->b:Lo7/b;

    invoke-virtual {v0, p1, p2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final j(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;I)V
    .registers 6

    iget p1, p2, Landroidx/mediarouter/media/w$g;->k:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    return-void

    :cond_6
    :try_start_6
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/b;->a:Lcom/google/android/gms/internal/cast/v8;

    iget-object v1, p2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->r:Landroid/os/Bundle;

    invoke-interface {p1, v1, p3, p2}, Lcom/google/android/gms/internal/cast/v8;->i0(Ljava/lang/String;ILandroid/os/Bundle;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_f} :catch_10

    return-void

    :catch_10
    const-class p1, Lcom/google/android/gms/internal/cast/v8;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const-string p3, "onRouteUnselected"

    const/4 v1, 0x0

    aput-object p3, p2, v1

    aput-object p1, p2, v0

    const-string p1, "Unable to call %s on %s."

    sget-object p3, Lcom/google/android/gms/internal/cast/b;->b:Lo7/b;

    invoke-virtual {p3, p1, p2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
