###### Class j7.c (j7.c)
.class public final Lj7/c;
.super Lj7/f;


# static fields
.field public static final m:Lo7/b;


# instance fields
.field public final c:Landroid/content/Context;

.field public final d:Ljava/util/HashSet;

.field public final e:Lj7/o0;

.field public final f:Lcom/google/android/gms/cast/framework/CastOptions;

.field public final g:Ll7/i;

.field public h:Li7/c0;

.field public i:Lk7/d;

.field public j:Lcom/google/android/gms/cast/CastDevice;

.field public k:Li7/a$a;

.field public l:Lcom/google/android/gms/internal/cast/i;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "CastSession"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lj7/c;->m:Lo7/b;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/cast/framework/CastOptions;Ll7/i;)V
    .registers 11

    invoke-direct {p0, p1, p2, p3}, Lj7/f;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lj7/c;->d:Ljava/util/HashSet;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iput-object p2, p0, Lj7/c;->c:Landroid/content/Context;

    iput-object p4, p0, Lj7/c;->f:Lcom/google/android/gms/cast/framework/CastOptions;

    iput-object p5, p0, Lj7/c;->g:Ll7/i;

    iget-object p2, p0, Lj7/f;->a:Lj7/s;

    const/4 p3, 0x1

    const/4 p5, 0x0

    const/4 v0, 0x2

    const-string v1, "Unable to call %s on %s."

    const/4 v2, 0x0

    if-eqz p2, :cond_36

    :try_start_1e
    invoke-interface {p2}, Lj7/s;->g()Lz7/a;

    move-result-object p2
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_22} :catch_23

    goto :goto_37

    :catch_23
    const-class p2, Lj7/s;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    new-array v3, v0, [Ljava/lang/Object;

    const-string v4, "getWrappedObject"

    aput-object v4, v3, p5

    aput-object p2, v3, p3

    sget-object p2, Lj7/f;->b:Lo7/b;

    invoke-virtual {p2, v1, v3}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_36
    move-object p2, v2

    :goto_37
    new-instance v3, Lj7/d0;

    invoke-direct {v3, p0}, Lj7/d0;-><init>(Lj7/c;)V

    sget-object v4, Lcom/google/android/gms/internal/cast/a4;->a:Lo7/b;

    if-nez p2, :cond_41

    goto :goto_5d

    :cond_41
    :try_start_41
    invoke-static {p1}, Lcom/google/android/gms/internal/cast/a4;->a(Landroid/content/Context;)Lcom/google/android/gms/internal/cast/e7;

    move-result-object p1

    invoke-interface {p1, p4, p2, v3}, Lcom/google/android/gms/internal/cast/e7;->A0(Lcom/google/android/gms/cast/framework/CastOptions;Lz7/a;Lj7/d0;)Lj7/o0;

    move-result-object v2
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_49} :catch_4a
    .catch Lj7/x; {:try_start_41 .. :try_end_49} :catch_4a

    goto :goto_5d

    :catch_4a
    sget-object p1, Lcom/google/android/gms/internal/cast/a4;->a:Lo7/b;

    const-class p2, Lcom/google/android/gms/internal/cast/e7;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    new-array p4, v0, [Ljava/lang/Object;

    const-string v0, "newCastSessionImpl"

    aput-object v0, p4, p5

    aput-object p2, p4, p3

    invoke-virtual {p1, v1, p4}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_5d
    iput-object v2, p0, Lj7/c;->e:Lj7/o0;

    return-void
.end method

.method public static k(Lj7/c;I)V
    .registers 8

    iget-object v0, p0, Lj7/c;->g:Ll7/i;

    iget-boolean v1, v0, Ll7/i;->l:Z

    const/4 v2, 0x0

    if-nez v1, :cond_8

    goto :goto_68

    :cond_8
    const/4 v1, 0x0

    iput-boolean v1, v0, Ll7/i;->l:Z

    iget-object v3, v0, Ll7/i;->i:Lk7/d;

    if-eqz v3, :cond_19

    const-string v4, "Must be called from the main thread."

    invoke-static {v4}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v3, v3, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_19
    iget-object v3, v0, Ll7/i;->c:Lcom/google/android/gms/internal/cast/g;

    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/cast/g;->e1(Landroid/support/v4/media/session/MediaSessionCompat;)V

    iget-object v3, v0, Ll7/i;->e:Ll7/b;

    invoke-virtual {v3}, Ll7/b;->b()V

    iput-object v2, v3, Ll7/b;->e:Ll7/a;

    iget-object v3, v0, Ll7/i;->f:Ll7/b;

    if-eqz v3, :cond_2e

    invoke-virtual {v3}, Ll7/b;->b()V

    iput-object v2, v3, Ll7/b;->e:Ll7/a;

    :cond_2e
    iget-object v3, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz v3, :cond_5c

    iget-object v3, v3, Landroid/support/v4/media/session/MediaSessionCompat;->a:Landroid/support/v4/media/session/MediaSessionCompat$c;

    iget-object v3, v3, Landroid/support/v4/media/session/MediaSessionCompat$c;->a:Landroid/media/session/MediaSession;

    invoke-virtual {v3, v2}, Landroid/media/session/MediaSession;->setSessionActivity(Landroid/app/PendingIntent;)V

    iget-object v3, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v3, v2, v2}, Landroid/support/v4/media/session/MediaSessionCompat;->e(Landroid/support/v4/media/session/MediaSessionCompat$a;Landroid/os/Handler;)V

    iget-object v3, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    new-instance v5, Landroid/support/v4/media/MediaMetadataCompat;

    invoke-direct {v5, v4}, Landroid/support/v4/media/MediaMetadataCompat;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v3, v5}, Landroid/support/v4/media/session/MediaSessionCompat;->f(Landroid/support/v4/media/MediaMetadataCompat;)V

    invoke-virtual {v0, v1, v2}, Ll7/i;->o(ILcom/google/android/gms/cast/MediaInfo;)V

    iget-object v3, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v3, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->d(Z)V

    iget-object v1, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v1}, Landroid/support/v4/media/session/MediaSessionCompat;->c()V

    iput-object v2, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    :cond_5c
    iput-object v2, v0, Ll7/i;->i:Lk7/d;

    iput-object v2, v0, Ll7/i;->j:Lcom/google/android/gms/cast/CastDevice;

    invoke-virtual {v0}, Ll7/i;->k()V

    if-nez p1, :cond_68

    invoke-virtual {v0}, Ll7/i;->m()V

    :cond_68
    :goto_68
    iget-object p1, p0, Lj7/c;->h:Li7/c0;

    if-eqz p1, :cond_8a

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v0

    sget-object v1, Li7/o;->a:Li7/o;

    iput-object v1, v0, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/16 v1, 0x20d3

    iput v1, v0, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    invoke-virtual {p1}, Li7/c0;->h()V

    iget-object v0, p1, Li7/c0;->j:Li7/b0;

    invoke-virtual {p1, v0}, Li7/c0;->f(Lo7/g;)Lcom/google/android/gms/tasks/Task;

    iput-object v2, p0, Lj7/c;->h:Li7/c0;

    :cond_8a
    iput-object v2, p0, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    iget-object p1, p0, Lj7/c;->i:Lk7/d;

    if-eqz p1, :cond_95

    invoke-virtual {p1, v2}, Lk7/d;->w(Li7/c0;)V

    iput-object v2, p0, Lj7/c;->i:Lk7/d;

    :cond_95
    return-void
.end method

.method public static l(Lj7/c;Ljava/lang/String;Lcom/google/android/gms/tasks/Task;)V
    .registers 9

    sget-object v0, Lj7/c;->m:Lo7/b;

    iget-object v1, p0, Lj7/c;->e:Lj7/o0;

    if-nez v1, :cond_7

    return-void

    :cond_7
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_9
    invoke-virtual {p2}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v4

    if-eqz v4, :cond_8a

    invoke-virtual {p2}, Lcom/google/android/gms/tasks/Task;->getResult()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Li7/a$a;

    iput-object p2, p0, Lj7/c;->k:Li7/a$a;

    invoke-interface {p2}, Lr7/h;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v4

    if-eqz v4, :cond_71

    invoke-interface {p2}, Lr7/h;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object v4

    iget v4, v4, Lcom/google/android/gms/common/api/Status;->b:I

    if-gtz v4, :cond_27

    const/4 v4, 0x1

    goto :goto_28

    :cond_27
    const/4 v4, 0x0

    :goto_28
    if-eqz v4, :cond_71

    new-array v4, v3, [Ljava/lang/Object;

    aput-object p1, v4, v2

    const-string p1, "%s() -> success result"

    invoke-virtual {v0, p1, v4}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Lk7/d;

    new-instance v4, Lo7/n;

    invoke-direct {v4}, Lo7/n;-><init>()V

    invoke-direct {p1, v4}, Lk7/d;-><init>(Lo7/n;)V

    iput-object p1, p0, Lj7/c;->i:Lk7/d;

    iget-object v4, p0, Lj7/c;->h:Li7/c0;

    invoke-virtual {p1, v4}, Lk7/d;->w(Li7/c0;)V

    iget-object p1, p0, Lj7/c;->i:Lk7/d;

    invoke-virtual {p1}, Lk7/d;->v()V

    iget-object p1, p0, Lj7/c;->g:Ll7/i;

    iget-object v4, p0, Lj7/c;->i:Lk7/d;

    const-string v5, "Must be called from the main thread."

    invoke-static {v5}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object p0, p0, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    invoke-virtual {p1, v4, p0}, Ll7/i;->c(Lk7/d;Lcom/google/android/gms/cast/CastDevice;)V

    invoke-interface {p2}, Li7/a$a;->e()Lcom/google/android/gms/cast/ApplicationMetadata;

    move-result-object p0

    invoke-static {p0}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-interface {p2}, Li7/a$a;->c()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Li7/a$a;->getSessionId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-interface {p2}, Li7/a$a;->a()Z

    move-result p2

    invoke-interface {v1, p0, p1, v4, p2}, Lj7/o0;->i1(Lcom/google/android/gms/cast/ApplicationMetadata;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :cond_71
    invoke-interface {p2}, Lr7/h;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object p0

    if-eqz p0, :cond_9c

    new-array p0, v3, [Ljava/lang/Object;

    aput-object p1, p0, v2

    const-string p1, "%s() -> failure result"

    invoke-virtual {v0, p1, p0}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {p2}, Lr7/h;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object p0

    iget p0, p0, Lcom/google/android/gms/common/api/Status;->b:I

    invoke-interface {v1, p0}, Lj7/o0;->c(I)V

    return-void

    :cond_8a
    invoke-virtual {p2}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object p0

    instance-of p1, p0, Lr7/b;

    if-eqz p1, :cond_9c

    check-cast p0, Lr7/b;

    iget-object p0, p0, Lr7/b;->a:Lcom/google/android/gms/common/api/Status;

    iget p0, p0, Lcom/google/android/gms/common/api/Status;->b:I

    invoke-interface {v1, p0}, Lj7/o0;->c(I)V

    return-void

    :cond_9c
    const/16 p0, 0x9ac

    invoke-interface {v1, p0}, Lj7/o0;->c(I)V
    :try_end_a1
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_a1} :catch_a2

    return-void

    :catch_a2
    const-class p0, Lj7/o0;

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "methods"

    aput-object p2, p1, v2

    aput-object p0, p1, v3

    const-string p0, "Unable to call %s on %s."

    invoke-virtual {v0, p0, p1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 8

    const-string v0, "Unable to call %s on %s."

    iget-object v1, p0, Lj7/c;->e:Lj7/o0;

    if-eqz v1, :cond_88

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    :try_start_9
    invoke-interface {v1, p1}, Lj7/o0;->B(Z)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_c} :catch_d

    goto :goto_20

    :catch_d
    const-class p1, Lj7/o0;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v1, v3, [Ljava/lang/Object;

    const-string v5, "disconnectFromDevice"

    aput-object v5, v1, v4

    aput-object p1, v1, v2

    sget-object p1, Lj7/c;->m:Lo7/b;

    invoke-virtual {p1, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_20
    iget-object p1, p0, Lj7/f;->a:Lj7/s;

    if-eqz p1, :cond_3b

    :try_start_24
    invoke-interface {p1, v4}, Lj7/s;->J0(I)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_27} :catch_28

    goto :goto_3b

    :catch_28
    const-class p1, Lj7/s;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v1, v3, [Ljava/lang/Object;

    const-string v5, "notifySessionEnded"

    aput-object v5, v1, v4

    aput-object p1, v1, v2

    sget-object p1, Lj7/f;->b:Lo7/b;

    invoke-virtual {p1, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3b
    :goto_3b
    iget-object p1, p0, Lj7/c;->l:Lcom/google/android/gms/internal/cast/i;

    if-eqz p1, :cond_88

    iget v0, p1, Lcom/google/android/gms/internal/cast/i;->b:I

    if-eqz v0, :cond_88

    iget-object v1, p1, Lcom/google/android/gms/internal/cast/i;->e:Lcom/google/android/gms/cast/SessionState;

    if-nez v1, :cond_48

    goto :goto_88

    :cond_48
    sget-object v1, Lcom/google/android/gms/internal/cast/i;->f:Lo7/b;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v5, p1, Lcom/google/android/gms/internal/cast/i;->e:Lcom/google/android/gms/cast/SessionState;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    aput-object v5, v3, v2

    const-string v0, "notify transferred with type = %d, sessionState = %s"

    invoke-virtual {v1, v0, v3}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p1, Lcom/google/android/gms/internal/cast/i;->a:Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_76

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj7/j;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_66

    :cond_76
    iput v4, p1, Lcom/google/android/gms/internal/cast/i;->b:I

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/google/android/gms/internal/cast/i;->e:Lcom/google/android/gms/cast/SessionState;

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/i;->c:Lj7/g;

    if-nez p1, :cond_80

    goto :goto_88

    :cond_80
    invoke-virtual {p1}, Lj7/g;->c()Lj7/c;

    move-result-object p1

    if-eqz p1, :cond_88

    iput-object v0, p1, Lj7/c;->l:Lcom/google/android/gms/internal/cast/i;

    :cond_88
    :goto_88
    return-void
.end method

.method public final b()J
    .registers 5

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lj7/c;->i:Lk7/d;

    if-nez v0, :cond_c

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_c
    invoke-virtual {v0}, Lk7/d;->i()J

    move-result-wide v0

    iget-object v2, p0, Lj7/c;->i:Lk7/d;

    invoke-virtual {v2}, Lk7/d;->d()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public final d(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-static {p1}, Lcom/google/android/gms/cast/CastDevice;->f(Landroid/os/Bundle;)Lcom/google/android/gms/cast/CastDevice;

    move-result-object p1

    iput-object p1, p0, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    return-void
.end method

.method public final e(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-static {p1}, Lcom/google/android/gms/cast/CastDevice;->f(Landroid/os/Bundle;)Lcom/google/android/gms/cast/CastDevice;

    move-result-object p1

    iput-object p1, p0, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    return-void
.end method

.method public final f(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-virtual {p0, p1}, Lj7/c;->m(Landroid/os/Bundle;)V

    return-void
.end method

.method public final g(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-virtual {p0, p1}, Lj7/c;->m(Landroid/os/Bundle;)V

    return-void
.end method

.method public final h(Landroid/os/Bundle;)V
    .registers 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-static {p1}, Lcom/google/android/gms/cast/CastDevice;->f(Landroid/os/Bundle;)Lcom/google/android/gms/cast/CastDevice;

    move-result-object p1

    iput-object p1, p0, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    return-void
.end method

.method public final i()Lk7/d;
    .registers 2
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lj7/c;->i:Lk7/d;

    return-object v0
.end method

.method public final j(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lj7/c;->h:Li7/c0;

    if-eqz v0, :cond_20

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v1

    new-instance v2, Landroidx/mediarouter/media/r;

    invoke-direct {v2, v0, p1}, Landroidx/mediarouter/media/r;-><init>(Li7/c0;Z)V

    iput-object v2, v1, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/16 p1, 0x20dc

    iput p1, v1, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    :cond_20
    return-void
.end method

.method public final m(Landroid/os/Bundle;)V
    .registers 10

    invoke-static {p1}, Lcom/google/android/gms/cast/CastDevice;->f(Landroid/os/Bundle;)Lcom/google/android/gms/cast/CastDevice;

    move-result-object p1

    iput-object p1, p0, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_69

    const-string p1, "Must be called from the main thread."

    invoke-static {p1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object p1, p0, Lj7/f;->a:Lj7/s;

    const/4 v2, 0x2

    const-string v3, "Unable to call %s on %s."

    const-class v4, Lj7/s;

    if-eqz p1, :cond_2e

    :try_start_18
    invoke-interface {p1}, Lj7/s;->s1()Z

    move-result p1
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1c} :catch_1d

    goto :goto_2f

    :catch_1d
    sget-object p1, Lj7/f;->b:Lo7/b;

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    const-string v7, "isResuming"

    aput-object v7, v6, v1

    aput-object v5, v6, v0

    invoke-virtual {p1, v3, v6}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2e
    const/4 p1, 0x0

    :goto_2f
    if-eqz p1, :cond_4d

    iget-object p1, p0, Lj7/f;->a:Lj7/s;

    if-eqz p1, :cond_68

    const/16 v5, 0x869

    :try_start_37
    invoke-interface {p1, v5}, Lj7/s;->l(I)V
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_3a} :catch_3b

    goto :goto_68

    :catch_3b
    sget-object p1, Lj7/f;->b:Lo7/b;

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    const-string v5, "notifyFailedToResumeSession"

    aput-object v5, v2, v1

    aput-object v4, v2, v0

    invoke-virtual {p1, v3, v2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_68

    :cond_4d
    iget-object p1, p0, Lj7/f;->a:Lj7/s;

    if-eqz p1, :cond_68

    const/16 v5, 0x867

    :try_start_53
    invoke-interface {p1, v5}, Lj7/s;->o(I)V
    :try_end_56
    .catch Landroid/os/RemoteException; {:try_start_53 .. :try_end_56} :catch_57

    goto :goto_68

    :catch_57
    sget-object p1, Lj7/f;->b:Lo7/b;

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    const-string v5, "notifyFailedToStartSession"

    aput-object v5, v2, v1

    aput-object v4, v2, v0

    invoke-virtual {p1, v3, v2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_68
    :goto_68
    return-void

    :cond_69
    iget-object p1, p0, Lj7/c;->h:Li7/c0;

    const/4 v2, 0x0

    if-eqz p1, :cond_8b

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v3

    sget-object v4, Li7/o;->a:Li7/o;

    iput-object v4, v3, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/16 v4, 0x20d3

    iput v4, v3, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v3}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    invoke-virtual {p1}, Li7/c0;->h()V

    iget-object v3, p1, Li7/c0;->j:Li7/b0;

    invoke-virtual {p1, v3}, Li7/c0;->f(Lo7/g;)Lcom/google/android/gms/tasks/Task;

    iput-object v2, p0, Lj7/c;->h:Li7/c0;

    :cond_8b
    sget-object p1, Lj7/c;->m:Lo7/b;

    iget-object v3, p0, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    new-array v4, v0, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v3, "Acquiring a connection to Google Play Services for %s"

    invoke-virtual {p1, v3, v4}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    iget-object v4, p0, Lj7/c;->f:Lcom/google/android/gms/cast/framework/CastOptions;

    if-nez v4, :cond_a8

    move-object v4, v2

    goto :goto_aa

    :cond_a8
    iget-object v4, v4, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    :goto_aa
    if-nez v4, :cond_ad

    goto :goto_af

    :cond_ad
    iget-object v2, v4, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->d:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    :goto_af
    if-eqz v4, :cond_b7

    iget-boolean v4, v4, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->e:Z

    if-eqz v4, :cond_b7

    const/4 v4, 0x1

    goto :goto_b8

    :cond_b7
    const/4 v4, 0x0

    :goto_b8
    new-instance v5, Landroid/content/Intent;

    iget-object v6, p0, Lj7/c;->c:Landroid/content/Context;

    const-class v7, Landroidx/mediarouter/media/o0;

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v6, p0, Lj7/c;->c:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v6, p0, Lj7/c;->c:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v6, v5, v1}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v0

    if-eqz v2, :cond_dd

    const/4 v2, 0x1

    goto :goto_de

    :cond_dd
    const/4 v2, 0x0

    :goto_de
    const-string v6, "com.google.android.gms.cast.EXTRA_CAST_FRAMEWORK_NOTIFICATION_ENABLED"

    invoke-virtual {v3, v6, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "com.google.android.gms.cast.EXTRA_CAST_REMOTE_CONTROL_NOTIFICATION_ENABLED"

    invoke-virtual {v3, v2, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "com.google.android.gms.cast.EXTRA_CAST_ALWAYS_FOLLOW_SESSION_ENABLED"

    invoke-virtual {v3, v2, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    new-instance v2, Li7/a$b$a;

    new-instance v4, Lj7/e0;

    invoke-direct {v4, p0}, Lj7/e0;-><init>(Lj7/c;)V

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object p1, v2, Li7/a$b$a;->a:Lcom/google/android/gms/cast/CastDevice;

    iput-object v4, v2, Li7/a$b$a;->b:Lj7/e0;

    iput-object v3, v2, Li7/a$b$a;->c:Landroid/os/Bundle;

    new-instance p1, Li7/a$b;

    invoke-direct {p1, v2}, Li7/a$b;-><init>(Li7/a$b$a;)V

    iget-object v2, p0, Lj7/c;->c:Landroid/content/Context;

    sget v3, Li7/a;->a:I

    new-instance v3, Li7/c0;

    invoke-direct {v3, v2, p1}, Li7/c0;-><init>(Landroid/content/Context;Li7/a$b;)V

    new-instance p1, Lj7/f0;

    invoke-direct {p1, p0}, Lj7/f0;-><init>(Lj7/c;)V

    iget-object v2, v3, Li7/c0;->D:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-object v3, p0, Lj7/c;->h:Li7/c0;

    iget-object p1, v3, Li7/c0;->j:Li7/b0;

    invoke-virtual {v3, p1}, Lr7/c;->b(Lo7/g;)Lcom/google/android/gms/common/api/internal/h;

    move-result-object p1

    new-instance v2, Lcom/google/android/gms/common/api/internal/k;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v4, Lcd/a0;

    invoke-direct {v4, v3}, Lcd/a0;-><init>(Ljava/lang/Object;)V

    sget-object v5, Li7/n;->a:Li7/n;

    iput-object p1, v2, Lcom/google/android/gms/common/api/internal/k;->c:Lcom/google/android/gms/common/api/internal/h;

    iput-object v4, v2, Lcom/google/android/gms/common/api/internal/k;->a:Lcd/a0;

    iput-object v5, v2, Lcom/google/android/gms/common/api/internal/k;->b:Li7/n;

    new-array v0, v0, [Lcom/google/android/gms/common/Feature;

    sget-object v4, Li7/m;->a:Lcom/google/android/gms/common/Feature;

    aput-object v4, v0, v1

    iput-object v0, v2, Lcom/google/android/gms/common/api/internal/k;->d:[Lcom/google/android/gms/common/Feature;

    const/16 v0, 0x20ec

    iput v0, v2, Lcom/google/android/gms/common/api/internal/k;->e:I

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/h;->a:Lcom/google/android/gms/common/api/internal/h$a;

    const-string v0, "Key must not be null"

    invoke-static {p1, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/google/android/gms/common/api/internal/m0;

    iget-object v1, v2, Lcom/google/android/gms/common/api/internal/k;->c:Lcom/google/android/gms/common/api/internal/h;

    iget-object v4, v2, Lcom/google/android/gms/common/api/internal/k;->d:[Lcom/google/android/gms/common/Feature;

    iget v5, v2, Lcom/google/android/gms/common/api/internal/k;->e:I

    invoke-direct {v0, v2, v1, v4, v5}, Lcom/google/android/gms/common/api/internal/m0;-><init>(Lcom/google/android/gms/common/api/internal/k;Lcom/google/android/gms/common/api/internal/h;[Lcom/google/android/gms/common/Feature;I)V

    new-instance v4, Lcom/google/android/gms/common/api/internal/n0;

    invoke-direct {v4, v2, p1}, Lcom/google/android/gms/common/api/internal/n0;-><init>(Lcom/google/android/gms/common/api/internal/k;Lcom/google/android/gms/common/api/internal/h$a;)V

    iget-object p1, v1, Lcom/google/android/gms/common/api/internal/h;->a:Lcom/google/android/gms/common/api/internal/h$a;

    const-string v1, "Listener has already been released."

    invoke-static {p1, v1}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v3, Lr7/c;->i:Lcom/google/android/gms/common/api/internal/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    invoke-virtual {p1, v1, v5, v3}, Lcom/google/android/gms/common/api/internal/e;->e(Lcom/google/android/gms/tasks/TaskCompletionSource;ILr7/c;)V

    new-instance v2, Lcom/google/android/gms/common/api/internal/u0;

    new-instance v5, Lcom/google/android/gms/common/api/internal/k0;

    invoke-direct {v5, v0, v4}, Lcom/google/android/gms/common/api/internal/k0;-><init>(Lcom/google/android/gms/common/api/internal/m0;Lcom/google/android/gms/common/api/internal/n0;)V

    invoke-direct {v2, v5, v1}, Lcom/google/android/gms/common/api/internal/u0;-><init>(Lcom/google/android/gms/common/api/internal/k0;Lcom/google/android/gms/tasks/TaskCompletionSource;)V

    iget-object v0, p1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    new-instance v4, Lcom/google/android/gms/common/api/internal/j0;

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/e;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    invoke-direct {v4, v2, p1, v3}, Lcom/google/android/gms/common/api/internal/j0;-><init>(Lcom/google/android/gms/common/api/internal/g0;ILr7/c;)V

    const/16 p1, 0x8

    invoke-virtual {v0, p1, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    invoke-virtual {v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    return-void
.end method
