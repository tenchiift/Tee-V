###### Class androidx.mediarouter.media.q0 (androidx.mediarouter.media.q0)
.class public final Landroidx/mediarouter/media/q0;
.super Landroidx/mediarouter/media/p;

# interfaces
.implements Landroid/content/ServiceConnection;


# static fields
.field public static final q:Z


# instance fields
.field public final i:Landroid/content/ComponentName;

.field public final j:Landroidx/mediarouter/media/q0$c;

.field public final k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/q0$b;",
            ">;"
        }
    .end annotation
.end field

.field public l:Z

.field public m:Z

.field public n:Landroidx/mediarouter/media/q0$a;

.field public o:Z

.field public p:Landroidx/mediarouter/media/r0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "MediaRouteProviderProxy"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroidx/mediarouter/media/q0;->q:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/ComponentName;)V
    .registers 4

    new-instance v0, Landroidx/mediarouter/media/p$d;

    invoke-direct {v0, p2}, Landroidx/mediarouter/media/p$d;-><init>(Landroid/content/ComponentName;)V

    invoke-direct {p0, p1, v0}, Landroidx/mediarouter/media/p;-><init>(Landroid/content/Context;Landroidx/mediarouter/media/p$d;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/q0;->k:Ljava/util/ArrayList;

    iput-object p2, p0, Landroidx/mediarouter/media/q0;->i:Landroid/content/ComponentName;

    new-instance p1, Landroidx/mediarouter/media/q0$c;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/q0;->j:Landroidx/mediarouter/media/q0$c;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;
    .registers 6

    if-eqz p1, :cond_3d

    iget-object v0, p0, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    if-eqz v0, :cond_3b

    iget-object v0, v0, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_3b

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/n;

    invoke-virtual {v3}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    new-instance v0, Landroidx/mediarouter/media/q0$e;

    invoke-direct {v0, p0, p1}, Landroidx/mediarouter/media/q0$e;-><init>(Landroidx/mediarouter/media/q0;Ljava/lang/String;)V

    iget-object p1, p0, Landroidx/mediarouter/media/q0;->k:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean p1, p0, Landroidx/mediarouter/media/q0;->o:Z

    if-eqz p1, :cond_34

    iget-object p1, p0, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/q0$e;->c(Landroidx/mediarouter/media/q0$a;)V

    :cond_34
    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->n()V

    return-object v0

    :cond_38
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_3b
    const/4 p1, 0x0

    return-object p1

    :cond_3d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "initialMemberRouteId cannot be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;
    .registers 3

    if-eqz p1, :cond_8

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/mediarouter/media/q0;->k(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/q0$f;

    move-result-object p1

    return-object p1

    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "routeId cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final f(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/p$e;
    .registers 3

    if-eqz p1, :cond_11

    if-eqz p2, :cond_9

    invoke-virtual {p0, p1, p2}, Landroidx/mediarouter/media/q0;->k(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/q0$f;

    move-result-object p1

    return-object p1

    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "routeGroupId cannot be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "routeId cannot be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final g(Landroidx/mediarouter/media/o;)V
    .registers 9

    iget-boolean v0, p0, Landroidx/mediarouter/media/q0;->o:Z

    if-eqz v0, :cond_1b

    iget-object v1, p0, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    iget v3, v1, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 v0, v3, 0x1

    iput v0, v1, Landroidx/mediarouter/media/q0$a;->d:I

    if-eqz p1, :cond_12

    iget-object p1, p1, Landroidx/mediarouter/media/o;->a:Landroid/os/Bundle;

    :goto_10
    move-object v5, p1

    goto :goto_14

    :cond_12
    const/4 p1, 0x0

    goto :goto_10

    :goto_14
    const/4 v6, 0x0

    const/16 v2, 0xa

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    :cond_1b
    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->n()V

    return-void
.end method

.method public final j()V
    .registers 5

    iget-boolean v0, p0, Landroidx/mediarouter/media/q0;->m:Z

    if-nez v0, :cond_37

    sget-boolean v0, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_b
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.media.MediaRouteProviderService"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroidx/mediarouter/media/q0;->i:Landroid/content/ComponentName;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    :try_start_17
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_20

    const/16 v2, 0x1001

    goto :goto_21

    :cond_20
    const/4 v2, 0x1

    :goto_21
    iget-object v3, p0, Landroidx/mediarouter/media/p;->a:Landroid/content/Context;

    invoke-virtual {v3, v1, p0, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v1

    iput-boolean v1, p0, Landroidx/mediarouter/media/q0;->m:Z

    if-nez v1, :cond_37

    if-eqz v0, :cond_37

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;
    :try_end_30
    .catch Ljava/lang/SecurityException; {:try_start_17 .. :try_end_30} :catch_31

    return-void

    :catch_31
    nop

    if-eqz v0, :cond_37

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_37
    return-void
.end method

.method public final k(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/q0$f;
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    if-eqz v0, :cond_39

    iget-object v0, v0, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_39

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/n;

    invoke-virtual {v3}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    new-instance v0, Landroidx/mediarouter/media/q0$f;

    invoke-direct {v0, p0, p1, p2}, Landroidx/mediarouter/media/q0$f;-><init>(Landroidx/mediarouter/media/q0;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Landroidx/mediarouter/media/q0;->k:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean p1, p0, Landroidx/mediarouter/media/q0;->o:Z

    if-eqz p1, :cond_32

    iget-object p1, p0, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/q0$f;->c(Landroidx/mediarouter/media/q0$a;)V

    :cond_32
    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->n()V

    return-object v0

    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_39
    const/4 p1, 0x0

    return-object p1
.end method

.method public final l()V
    .registers 12

    iget-object v0, p0, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_48

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/p;->h(Landroidx/mediarouter/media/r;)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Landroidx/mediarouter/media/q0;->o:Z

    iget-object v2, p0, Landroidx/mediarouter/media/q0;->k:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_12
    if-ge v4, v3, :cond_20

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/media/q0$b;

    invoke-interface {v5}, Landroidx/mediarouter/media/q0$b;->b()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_20
    iget-object v5, p0, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v5 .. v10}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    iget-object v2, v5, Landroidx/mediarouter/media/q0$a;->b:Landroidx/mediarouter/media/q0$d;

    iget-object v2, v2, Landroidx/mediarouter/media/q0$d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->clear()V

    iget-object v2, v5, Landroidx/mediarouter/media/q0$a;->a:Landroid/os/Messenger;

    invoke-virtual {v2}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {v2, v5, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    iget-object v1, v5, Landroidx/mediarouter/media/q0$a;->i:Landroidx/mediarouter/media/q0;

    iget-object v1, v1, Landroidx/mediarouter/media/q0;->j:Landroidx/mediarouter/media/q0$c;

    new-instance v2, Landroidx/mediarouter/media/p0;

    invoke-direct {v2, v5}, Landroidx/mediarouter/media/p0;-><init>(Landroidx/mediarouter/media/q0$a;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iput-object v0, p0, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    :cond_48
    return-void
.end method

.method public final m()V
    .registers 4

    iget-boolean v0, p0, Landroidx/mediarouter/media/q0;->m:Z

    if-eqz v0, :cond_2e

    sget-boolean v0, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/media/q0;->m:Z

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->l()V

    :try_start_11
    iget-object v0, p0, Landroidx/mediarouter/media/p;->a:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_11 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ": unbindService failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MediaRouteProviderProxy"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2e
    return-void
.end method

.method public final n()V
    .registers 2

    iget-boolean v0, p0, Landroidx/mediarouter/media/q0;->l:Z

    if-eqz v0, :cond_15

    iget-object v0, p0, Landroidx/mediarouter/media/p;->e:Landroidx/mediarouter/media/o;

    if-eqz v0, :cond_9

    goto :goto_11

    :cond_9
    iget-object v0, p0, Landroidx/mediarouter/media/q0;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    :goto_11
    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->j()V

    return-void

    :cond_15
    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->m()V

    return-void
.end method

.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 10

    sget-boolean p1, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_7
    iget-boolean v0, p0, Landroidx/mediarouter/media/q0;->m:Z

    if-eqz v0, :cond_63

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->l()V

    if-eqz p2, :cond_16

    new-instance v0, Landroid/os/Messenger;

    invoke-direct {v0, p2}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    if-eqz v0, :cond_4d

    :try_start_19
    invoke-virtual {v0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p2
    :try_end_1d
    .catch Ljava/lang/NullPointerException; {:try_start_19 .. :try_end_1d} :catch_4d

    if-eqz p2, :cond_4d

    new-instance v1, Landroidx/mediarouter/media/q0$a;

    invoke-direct {v1, p0, v0}, Landroidx/mediarouter/media/q0$a;-><init>(Landroidx/mediarouter/media/q0;Landroid/os/Messenger;)V

    iget v3, v1, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 p2, v3, 0x1

    iput p2, v1, Landroidx/mediarouter/media/q0$a;->d:I

    iput v3, v1, Landroidx/mediarouter/media/q0$a;->g:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v4, 0x4

    invoke-virtual/range {v1 .. v6}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    move-result p2

    if-nez p2, :cond_37

    goto :goto_47

    :cond_37
    :try_start_37
    iget-object p2, v1, Landroidx/mediarouter/media/q0$a;->a:Landroid/os/Messenger;

    invoke-virtual {p2}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p2

    const/4 v0, 0x0

    invoke-interface {p2, v1, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_41} :catch_44

    iput-object v1, p0, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    return-void

    :catch_44
    invoke-virtual {v1}, Landroidx/mediarouter/media/q0$a;->binderDied()V

    :goto_47
    if-eqz p1, :cond_63

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    goto :goto_63

    :catch_4d
    :cond_4d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ": Service returned invalid messenger binder"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MediaRouteProviderProxy"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_63
    :goto_63
    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 2

    sget-boolean p1, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_7
    invoke-virtual {p0}, Landroidx/mediarouter/media/q0;->l()V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Service connection "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/mediarouter/media/q0;->i:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class androidx.mediarouter.media.q0.a (androidx.mediarouter.media.q0$a)
.class public final Landroidx/mediarouter/media/q0$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/os/Messenger;

.field public final b:Landroidx/mediarouter/media/q0$d;

.field public final c:Landroid/os/Messenger;

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public final h:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/mediarouter/media/w$c;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic i:Landroidx/mediarouter/media/q0;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/q0;Landroid/os/Messenger;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/q0$a;->i:Landroidx/mediarouter/media/q0;

    const/4 p1, 0x1

    iput p1, p0, Landroidx/mediarouter/media/q0$a;->d:I

    iput p1, p0, Landroidx/mediarouter/media/q0$a;->e:I

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/q0$a;->h:Landroid/util/SparseArray;

    iput-object p2, p0, Landroidx/mediarouter/media/q0$a;->a:Landroid/os/Messenger;

    new-instance p1, Landroidx/mediarouter/media/q0$d;

    invoke-direct {p1, p0}, Landroidx/mediarouter/media/q0$d;-><init>(Landroidx/mediarouter/media/q0$a;)V

    iput-object p1, p0, Landroidx/mediarouter/media/q0$a;->b:Landroidx/mediarouter/media/q0$d;

    new-instance p2, Landroid/os/Messenger;

    invoke-direct {p2, p1}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object p2, p0, Landroidx/mediarouter/media/q0$a;->c:Landroid/os/Messenger;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 8

    iget v2, p0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 v0, v2, 0x1

    iput v0, p0, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x5

    move-object v0, p0

    move v3, p1

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    return-void
.end method

.method public final b(IIILjava/lang/Object;Landroid/os/Bundle;)Z
    .registers 7

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput p1, v0, Landroid/os/Message;->what:I

    iput p2, v0, Landroid/os/Message;->arg1:I

    iput p3, v0, Landroid/os/Message;->arg2:I

    iput-object p4, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p5}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p2, p0, Landroidx/mediarouter/media/q0$a;->c:Landroid/os/Messenger;

    iput-object p2, v0, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    :try_start_13
    iget-object p2, p0, Landroidx/mediarouter/media/q0$a;->a:Landroid/os/Messenger;

    invoke-virtual {p2, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_18
    .catch Landroid/os/DeadObjectException; {:try_start_13 .. :try_end_18} :catch_25
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_18} :catch_1a

    const/4 p1, 0x1

    return p1

    :catch_1a
    move-exception p2

    const/4 p3, 0x2

    if-eq p1, p3, :cond_25

    const-string p1, "MediaRouteProviderProxy"

    const-string p3, "Could not send message to service."

    invoke-static {p1, p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_25
    :cond_25
    const/4 p1, 0x0

    return p1
.end method

.method public final binderDied()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/q0$a;->i:Landroidx/mediarouter/media/q0;

    iget-object v0, v0, Landroidx/mediarouter/media/q0;->j:Landroidx/mediarouter/media/q0$c;

    new-instance v1, Landroidx/mediarouter/media/q0$a$a;

    invoke-direct {v1, p0}, Landroidx/mediarouter/media/q0$a$a;-><init>(Landroidx/mediarouter/media/q0$a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final c(II)V
    .registers 9

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string v0, "volume"

    invoke-virtual {v5, v0, p2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v2, p0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 p2, v2, 0x1

    iput p2, p0, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v4, 0x0

    const/4 v1, 0x7

    move-object v0, p0

    move v3, p1

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    return-void
.end method

.method public final d(II)V
    .registers 9

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string v0, "volume"

    invoke-virtual {v5, v0, p2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v2, p0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 p2, v2, 0x1

    iput p2, p0, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v4, 0x0

    const/16 v1, 0x8

    move-object v0, p0

    move v3, p1

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    return-void
.end method

###### Class androidx.mediarouter.media.q0.a.RunnableC0032a (androidx.mediarouter.media.q0$a$a)
.class public final Landroidx/mediarouter/media/q0$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/q0$a;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/q0$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/q0$a$a;->a:Landroidx/mediarouter/media/q0$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/q0$a$a;->a:Landroidx/mediarouter/media/q0$a;

    iget-object v1, v0, Landroidx/mediarouter/media/q0$a;->i:Landroidx/mediarouter/media/q0;

    iget-object v2, v1, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    if-ne v2, v0, :cond_12

    sget-boolean v0, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v0, :cond_f

    invoke-virtual {v1}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_f
    invoke-virtual {v1}, Landroidx/mediarouter/media/q0;->l()V

    :cond_12
    return-void
.end method

###### Class androidx.mediarouter.media.q0.b (androidx.mediarouter.media.q0$b)
.class public interface abstract Landroidx/mediarouter/media/q0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()I
.end method

.method public abstract b()V
.end method

.method public abstract c(Landroidx/mediarouter/media/q0$a;)V
.end method

###### Class androidx.mediarouter.media.q0.c (androidx.mediarouter.media.q0$c)
.class public final Landroidx/mediarouter/media/q0$c;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

###### Class androidx.mediarouter.media.q0.d (androidx.mediarouter.media.q0$d)
.class public final Landroidx/mediarouter/media/q0$d;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/mediarouter/media/q0$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/q0$a;)V
    .registers 3

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/mediarouter/media/q0$d;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Landroidx/mediarouter/media/q0$d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/q0$a;

    if-eqz v2, :cond_210

    iget-object v3, v2, Landroidx/mediarouter/media/q0$a;->h:Landroid/util/SparseArray;

    iget-object v4, v2, Landroidx/mediarouter/media/q0$a;->i:Landroidx/mediarouter/media/q0;

    iget-object v5, v4, Landroidx/mediarouter/media/q0;->k:Ljava/util/ArrayList;

    iget v6, v1, Landroid/os/Message;->what:I

    iget v7, v1, Landroid/os/Message;->arg1:I

    iget v8, v1, Landroid/os/Message;->arg2:I

    iget-object v9, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    packed-switch v6, :pswitch_data_212

    goto/16 :goto_1e6

    :pswitch_28
    iget-object v3, v4, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    if-ne v3, v2, :cond_1e6

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_30
    if-ge v11, v2, :cond_41

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v11, v11, 0x1

    check-cast v3, Landroidx/mediarouter/media/q0$b;

    invoke-interface {v3}, Landroidx/mediarouter/media/q0$b;->a()I

    move-result v6

    if-ne v6, v8, :cond_30

    move-object v13, v3

    :cond_41
    iget-object v2, v4, Landroidx/mediarouter/media/q0;->p:Landroidx/mediarouter/media/r0;

    if-eqz v2, :cond_5e

    instance-of v3, v13, Landroidx/mediarouter/media/p$e;

    if-eqz v3, :cond_5e

    move-object v3, v13

    check-cast v3, Landroidx/mediarouter/media/p$e;

    iget-object v2, v2, Landroidx/mediarouter/media/r0;->a:Ljava/lang/Object;

    check-cast v2, Landroidx/mediarouter/media/t0;

    iget-object v2, v2, Landroidx/mediarouter/media/t0;->b:Landroidx/mediarouter/media/w$d;

    iget-object v6, v2, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    if-ne v6, v3, :cond_5e

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$d;->c()Landroidx/mediarouter/media/w$g;

    move-result-object v3

    const/4 v6, 0x2

    invoke-virtual {v2, v3, v6}, Landroidx/mediarouter/media/w$d;->h(Landroidx/mediarouter/media/w$g;I)V

    :cond_5e
    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-interface {v13}, Landroidx/mediarouter/media/q0$b;->b()V

    invoke-virtual {v4}, Landroidx/mediarouter/media/q0;->n()V

    goto/16 :goto_1e6

    :pswitch_69
    if-eqz v9, :cond_6f

    instance-of v3, v9, Landroid/os/Bundle;

    if-eqz v3, :cond_1e6

    :cond_6f
    check-cast v9, Landroid/os/Bundle;

    iget v3, v2, Landroidx/mediarouter/media/q0$a;->f:I

    if-eqz v3, :cond_1e6

    const-string v1, "groupRoute"

    invoke-virtual {v9, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/os/Bundle;

    if-eqz v1, :cond_85

    new-instance v3, Landroidx/mediarouter/media/n;

    invoke-direct {v3, v1}, Landroidx/mediarouter/media/n;-><init>(Landroid/os/Bundle;)V

    goto :goto_86

    :cond_85
    move-object v3, v13

    :goto_86
    const-string v1, "dynamicRoutes"

    invoke-virtual {v9, v1}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v9, 0x0

    :goto_96
    if-ge v9, v7, :cond_d9

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Landroid/os/Bundle;

    if-nez v10, :cond_a4

    move-object v10, v13

    goto :goto_d5

    :cond_a4
    const-string v14, "mrDescriptor"

    invoke-virtual {v10, v14}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v14

    if-eqz v14, :cond_b4

    new-instance v15, Landroidx/mediarouter/media/n;

    invoke-direct {v15, v14}, Landroidx/mediarouter/media/n;-><init>(Landroid/os/Bundle;)V

    move-object/from16 v17, v15

    goto :goto_b6

    :cond_b4
    move-object/from16 v17, v13

    :goto_b6
    const-string v14, "selectionState"

    invoke-virtual {v10, v14, v12}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v18

    const-string v14, "isUnselectable"

    invoke-virtual {v10, v14, v11}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v19

    const-string v14, "isGroupable"

    invoke-virtual {v10, v14, v11}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v20

    const-string v14, "isTransferable"

    invoke-virtual {v10, v14, v11}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v21

    new-instance v16, Landroidx/mediarouter/media/p$b$b;

    invoke-direct/range {v16 .. v21}, Landroidx/mediarouter/media/p$b$b;-><init>(Landroidx/mediarouter/media/n;IZZZ)V

    move-object/from16 v10, v16

    :goto_d5
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_96

    :cond_d9
    iget-object v1, v4, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    if-ne v1, v2, :cond_210

    sget-boolean v1, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v1, :cond_e7

    invoke-virtual {v4}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    invoke-static {v6}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_e7
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_eb
    if-ge v11, v1, :cond_fc

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v11, v11, 0x1

    check-cast v2, Landroidx/mediarouter/media/q0$b;

    invoke-interface {v2}, Landroidx/mediarouter/media/q0$b;->a()I

    move-result v4

    if-ne v4, v8, :cond_eb

    move-object v13, v2

    :cond_fc
    instance-of v1, v13, Landroidx/mediarouter/media/q0$e;

    if-eqz v1, :cond_210

    check-cast v13, Landroidx/mediarouter/media/q0$e;

    invoke-virtual {v13, v3, v6}, Landroidx/mediarouter/media/p$b;->m(Landroidx/mediarouter/media/n;Ljava/util/ArrayList;)V

    return-void

    :pswitch_106
    instance-of v2, v9, Landroid/os/Bundle;

    if-eqz v2, :cond_129

    check-cast v9, Landroid/os/Bundle;

    invoke-virtual {v3, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/w$c;

    const-string v4, "routeId"

    invoke-virtual {v9, v4}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_122

    invoke-virtual {v3, v7}, Landroid/util/SparseArray;->remove(I)V

    invoke-virtual {v2, v9}, Landroidx/mediarouter/media/w$c;->b(Landroid/os/Bundle;)V

    goto/16 :goto_1e6

    :cond_122
    const-string v3, "DynamicGroupRouteController is created without valid route id."

    invoke-virtual {v2, v9, v3}, Landroidx/mediarouter/media/w$c;->a(Landroid/os/Bundle;Ljava/lang/String;)V

    goto/16 :goto_1e6

    :cond_129
    const-string v2, "MediaRouteProviderProxy"

    const-string v3, "No further information on the dynamic group controller"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1e6

    :pswitch_132
    if-eqz v9, :cond_138

    instance-of v3, v9, Landroid/os/Bundle;

    if-eqz v3, :cond_1e6

    :cond_138
    check-cast v9, Landroid/os/Bundle;

    iget v3, v2, Landroidx/mediarouter/media/q0$a;->f:I

    if-eqz v3, :cond_1e6

    invoke-static {v9}, Landroidx/mediarouter/media/r;->a(Landroid/os/Bundle;)Landroidx/mediarouter/media/r;

    move-result-object v1

    iget-object v3, v4, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    if-ne v3, v2, :cond_210

    sget-boolean v2, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v2, :cond_150

    invoke-virtual {v4}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_150
    invoke-virtual {v4, v1}, Landroidx/mediarouter/media/p;->h(Landroidx/mediarouter/media/r;)V

    return-void

    :pswitch_154
    if-eqz v9, :cond_15a

    instance-of v2, v9, Landroid/os/Bundle;

    if-eqz v2, :cond_1e6

    :cond_15a
    if-nez v10, :cond_15d

    goto :goto_163

    :cond_15d
    const-string v2, "error"

    invoke-virtual {v10, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :goto_163
    check-cast v9, Landroid/os/Bundle;

    invoke-virtual {v3, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/w$c;

    if-eqz v2, :cond_1e6

    invoke-virtual {v3, v7}, Landroid/util/SparseArray;->remove(I)V

    invoke-virtual {v2, v9, v13}, Landroidx/mediarouter/media/w$c;->a(Landroid/os/Bundle;Ljava/lang/String;)V

    return-void

    :pswitch_174
    if-eqz v9, :cond_17a

    instance-of v2, v9, Landroid/os/Bundle;

    if-eqz v2, :cond_1e6

    :cond_17a
    check-cast v9, Landroid/os/Bundle;

    invoke-virtual {v3, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/w$c;

    if-eqz v2, :cond_1e6

    invoke-virtual {v3, v7}, Landroid/util/SparseArray;->remove(I)V

    invoke-virtual {v2, v9}, Landroidx/mediarouter/media/w$c;->b(Landroid/os/Bundle;)V

    return-void

    :pswitch_18b
    if-eqz v9, :cond_191

    instance-of v3, v9, Landroid/os/Bundle;

    if-eqz v3, :cond_1e6

    :cond_191
    check-cast v9, Landroid/os/Bundle;

    iget v3, v2, Landroidx/mediarouter/media/q0$a;->f:I

    if-nez v3, :cond_1e6

    iget v3, v2, Landroidx/mediarouter/media/q0$a;->g:I

    if-ne v7, v3, :cond_1e6

    if-lt v8, v12, :cond_1e6

    iput v11, v2, Landroidx/mediarouter/media/q0$a;->g:I

    iput v8, v2, Landroidx/mediarouter/media/q0$a;->f:I

    invoke-static {v9}, Landroidx/mediarouter/media/r;->a(Landroid/os/Bundle;)Landroidx/mediarouter/media/r;

    move-result-object v1

    iget-object v3, v4, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    if-ne v3, v2, :cond_1b6

    sget-boolean v3, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v3, :cond_1b3

    invoke-virtual {v4}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_1b3
    invoke-virtual {v4, v1}, Landroidx/mediarouter/media/p;->h(Landroidx/mediarouter/media/r;)V

    :cond_1b6
    iget-object v1, v4, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    if-ne v1, v2, :cond_210

    iput-boolean v12, v4, Landroidx/mediarouter/media/q0;->o:Z

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_1c0
    if-ge v11, v1, :cond_1d0

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/q0$b;

    iget-object v3, v4, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    invoke-interface {v2, v3}, Landroidx/mediarouter/media/q0$b;->c(Landroidx/mediarouter/media/q0$a;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_1c0

    :cond_1d0
    iget-object v1, v4, Landroidx/mediarouter/media/p;->e:Landroidx/mediarouter/media/o;

    if-eqz v1, :cond_210

    iget-object v5, v4, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    iget v7, v5, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 v2, v7, 0x1

    iput v2, v5, Landroidx/mediarouter/media/q0$a;->d:I

    iget-object v9, v1, Landroidx/mediarouter/media/o;->a:Landroid/os/Bundle;

    const/4 v10, 0x0

    const/16 v6, 0xa

    const/4 v8, 0x0

    invoke-virtual/range {v5 .. v10}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    return-void

    :cond_1e6
    :goto_1e6
    sget-boolean v2, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v2, :cond_210

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    return-void

    :pswitch_1ee
    iget v1, v2, Landroidx/mediarouter/media/q0$a;->g:I

    if-ne v7, v1, :cond_202

    iput v11, v2, Landroidx/mediarouter/media/q0$a;->g:I

    iget-object v1, v4, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    if-ne v1, v2, :cond_202

    sget-boolean v1, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v1, :cond_1ff

    invoke-virtual {v4}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_1ff
    invoke-virtual {v4}, Landroidx/mediarouter/media/q0;->m()V

    :cond_202
    invoke-virtual {v3, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/w$c;

    if-eqz v1, :cond_210

    invoke-virtual {v3, v7}, Landroid/util/SparseArray;->remove(I)V

    invoke-virtual {v1, v13, v13}, Landroidx/mediarouter/media/w$c;->a(Landroid/os/Bundle;Ljava/lang/String;)V

    :cond_210
    :pswitch_210
    return-void

    nop

    :pswitch_data_212
    .packed-switch 0x0
        :pswitch_1ee
        :pswitch_210
        :pswitch_18b
        :pswitch_174
        :pswitch_154
        :pswitch_132
        :pswitch_106
        :pswitch_69
        :pswitch_28
    .end packed-switch
.end method

###### Class androidx.mediarouter.media.q0.e (androidx.mediarouter.media.q0$e)
.class public final Landroidx/mediarouter/media/q0$e;
.super Landroidx/mediarouter/media/p$b;

# interfaces
.implements Landroidx/mediarouter/media/q0$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation


# instance fields
.field public final f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Z

.field public j:I

.field public k:I

.field public l:Landroidx/mediarouter/media/q0$a;

.field public m:I

.field public final synthetic n:Landroidx/mediarouter/media/q0;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/q0;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Landroidx/mediarouter/media/q0$e;->n:Landroidx/mediarouter/media/q0;

    invoke-direct {p0}, Landroidx/mediarouter/media/p$b;-><init>()V

    const/4 p1, -0x1

    iput p1, p0, Landroidx/mediarouter/media/q0$e;->j:I

    iput p1, p0, Landroidx/mediarouter/media/q0$e;->m:I

    iput-object p2, p0, Landroidx/mediarouter/media/q0$e;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Landroidx/mediarouter/media/q0$e;->m:I

    return v0
.end method

.method public final b()V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_18

    iget v3, p0, Landroidx/mediarouter/media/q0$e;->m:I

    iget v2, v0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 v1, v2, 0x1

    iput v1, v0, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x4

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/mediarouter/media/q0$e;->m:I

    :cond_18
    return-void
.end method

.method public final c(Landroidx/mediarouter/media/q0$a;)V
    .registers 9

    new-instance v0, Landroidx/mediarouter/media/q0$e$a;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/q0$e$a;-><init>(Landroidx/mediarouter/media/q0$e;)V

    iput-object p1, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    iget v4, p1, Landroidx/mediarouter/media/q0$a;->e:I

    add-int/lit8 v1, v4, 0x1

    iput v1, p1, Landroidx/mediarouter/media/q0$a;->e:I

    iget v3, p1, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 v1, v3, 0x1

    iput v1, p1, Landroidx/mediarouter/media/q0$a;->d:I

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v1, "memberRouteId"

    iget-object v2, p0, Landroidx/mediarouter/media/q0$e;->f:Ljava/lang/String;

    invoke-virtual {v6, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xb

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    iget-object p1, v1, Landroidx/mediarouter/media/q0$a;->h:Landroid/util/SparseArray;

    invoke-virtual {p1, v3, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iput v4, p0, Landroidx/mediarouter/media/q0$e;->m:I

    iget-boolean p1, p0, Landroidx/mediarouter/media/q0$e;->i:Z

    if-eqz p1, :cond_4c

    invoke-virtual {v1, v4}, Landroidx/mediarouter/media/q0$a;->a(I)V

    iget p1, p0, Landroidx/mediarouter/media/q0$e;->j:I

    if-ltz p1, :cond_40

    iget v0, p0, Landroidx/mediarouter/media/q0$e;->m:I

    invoke-virtual {v1, v0, p1}, Landroidx/mediarouter/media/q0$a;->c(II)V

    const/4 p1, -0x1

    iput p1, p0, Landroidx/mediarouter/media/q0$e;->j:I

    :cond_40
    iget p1, p0, Landroidx/mediarouter/media/q0$e;->k:I

    if-eqz p1, :cond_4c

    iget v0, p0, Landroidx/mediarouter/media/q0$e;->m:I

    invoke-virtual {v1, v0, p1}, Landroidx/mediarouter/media/q0$a;->d(II)V

    const/4 p1, 0x0

    iput p1, p0, Landroidx/mediarouter/media/q0$e;->k:I

    :cond_4c
    return-void
.end method

.method public final d(Landroid/content/Intent;Landroidx/mediarouter/media/w$c;)Z
    .registers 10

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    const/4 v6, 0x0

    if-eqz v0, :cond_20

    iget v3, p0, Landroidx/mediarouter/media/q0$e;->m:I

    iget v2, v0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 v1, v2, 0x1

    iput v1, v0, Landroidx/mediarouter/media/q0$a;->d:I

    const/16 v1, 0x9

    const/4 v5, 0x0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    move-result p1

    if-eqz p1, :cond_20

    const/4 p1, 0x1

    if-eqz p2, :cond_1f

    iget-object v0, v0, Landroidx/mediarouter/media/q0$a;->h:Landroid/util/SparseArray;

    invoke-virtual {v0, v2, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1f
    return p1

    :cond_20
    return v6
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->n:Landroidx/mediarouter/media/q0;

    iget-object v1, v0, Landroidx/mediarouter/media/q0;->k:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0$e;->b()V

    invoke-virtual {v0}, Landroidx/mediarouter/media/q0;->n()V

    return-void
.end method

.method public final f()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/mediarouter/media/q0$e;->i:Z

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_c

    iget v1, p0, Landroidx/mediarouter/media/q0$e;->m:I

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/q0$a;->a(I)V

    :cond_c
    return-void
.end method

.method public final g(I)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_a

    iget v1, p0, Landroidx/mediarouter/media/q0$e;->m:I

    invoke-virtual {v0, v1, p1}, Landroidx/mediarouter/media/q0$a;->c(II)V

    return-void

    :cond_a
    iput p1, p0, Landroidx/mediarouter/media/q0$e;->j:I

    const/4 p1, 0x0

    iput p1, p0, Landroidx/mediarouter/media/q0$e;->k:I

    return-void
.end method

.method public final h()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/q0$e;->i(I)V

    return-void
.end method

.method public final i(I)V
    .registers 9

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/media/q0$e;->i:Z

    iget-object v1, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    if-eqz v1, :cond_1e

    iget v4, p0, Landroidx/mediarouter/media/q0$e;->m:I

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v0, "unselectReason"

    invoke-virtual {v6, v0, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v3, v1, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 p1, v3, 0x1

    iput p1, v1, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v5, 0x0

    const/4 v2, 0x6

    invoke-virtual/range {v1 .. v6}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    :cond_1e
    return-void
.end method

.method public final j(I)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_a

    iget v1, p0, Landroidx/mediarouter/media/q0$e;->m:I

    invoke-virtual {v0, v1, p1}, Landroidx/mediarouter/media/q0$a;->d(II)V

    return-void

    :cond_a
    iget v0, p0, Landroidx/mediarouter/media/q0$e;->k:I

    add-int/2addr v0, p1

    iput v0, p0, Landroidx/mediarouter/media/q0$e;->k:I

    return-void
.end method

.method public final k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->h:Ljava/lang/String;

    return-object v0
.end method

.method public final n(Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_1f

    iget v3, p0, Landroidx/mediarouter/media/q0$e;->m:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string v1, "memberRouteId"

    invoke-virtual {v5, v1, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget v2, v0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 p1, v2, 0x1

    iput p1, v0, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v4, 0x0

    const/16 v1, 0xc

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    :cond_1f
    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_1f

    iget v3, p0, Landroidx/mediarouter/media/q0$e;->m:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string v1, "memberRouteId"

    invoke-virtual {v5, v1, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget v2, v0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 p1, v2, 0x1

    iput p1, v0, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v4, 0x0

    const/16 v1, 0xd

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    :cond_1f
    return-void
.end method

.method public final p(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/mediarouter/media/q0$e;->l:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_24

    iget v3, p0, Landroidx/mediarouter/media/q0$e;->m:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string p1, "memberRouteIds"

    invoke-virtual {v5, p1, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    iget v2, v0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 p1, v2, 0x1

    iput p1, v0, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v4, 0x0

    const/16 v1, 0xe

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    :cond_24
    return-void
.end method

###### Class androidx.mediarouter.media.q0.e.a (androidx.mediarouter.media.q0$e$a)
.class public final Landroidx/mediarouter/media/q0$e$a;
.super Landroidx/mediarouter/media/w$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/q0$e;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/q0$e;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/q0$e$a;->a:Landroidx/mediarouter/media/q0$e;

    invoke-direct {p0}, Landroidx/mediarouter/media/w$c;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 3

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public final b(Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "groupableTitle"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroidx/mediarouter/media/q0$e$a;->a:Landroidx/mediarouter/media/q0$e;

    iput-object v0, v1, Landroidx/mediarouter/media/q0$e;->g:Ljava/lang/String;

    const-string v0, "transferableTitle"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Landroidx/mediarouter/media/q0$e;->h:Ljava/lang/String;

    return-void
.end method

###### Class androidx.mediarouter.media.q0.f (androidx.mediarouter.media.q0$f)
.class public final Landroidx/mediarouter/media/q0$f;
.super Landroidx/mediarouter/media/p$e;

# interfaces
.implements Landroidx/mediarouter/media/q0$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public c:Z

.field public d:I

.field public e:I

.field public f:Landroidx/mediarouter/media/q0$a;

.field public g:I

.field public final synthetic h:Landroidx/mediarouter/media/q0;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/q0;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Landroidx/mediarouter/media/q0$f;->h:Landroidx/mediarouter/media/q0;

    invoke-direct {p0}, Landroidx/mediarouter/media/p$e;-><init>()V

    const/4 p1, -0x1

    iput p1, p0, Landroidx/mediarouter/media/q0$f;->d:I

    iput-object p2, p0, Landroidx/mediarouter/media/q0$f;->a:Ljava/lang/String;

    iput-object p3, p0, Landroidx/mediarouter/media/q0$f;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Landroidx/mediarouter/media/q0$f;->g:I

    return v0
.end method

.method public final b()V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/q0$f;->f:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_18

    iget v3, p0, Landroidx/mediarouter/media/q0$f;->g:I

    iget v2, v0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 v1, v2, 0x1

    iput v1, v0, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x4

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/mediarouter/media/q0$f;->f:Landroidx/mediarouter/media/q0$a;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/mediarouter/media/q0$f;->g:I

    :cond_18
    return-void
.end method

.method public final c(Landroidx/mediarouter/media/q0$a;)V
    .registers 8

    iput-object p1, p0, Landroidx/mediarouter/media/q0$f;->f:Landroidx/mediarouter/media/q0$a;

    iget v3, p1, Landroidx/mediarouter/media/q0$a;->e:I

    add-int/lit8 v0, v3, 0x1

    iput v0, p1, Landroidx/mediarouter/media/q0$a;->e:I

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string v0, "routeId"

    iget-object v1, p0, Landroidx/mediarouter/media/q0$f;->a:Ljava/lang/String;

    invoke-virtual {v5, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "routeGroupId"

    iget-object v1, p0, Landroidx/mediarouter/media/q0$f;->b:Ljava/lang/String;

    invoke-virtual {v5, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget v2, p1, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 v0, v2, 0x1

    iput v0, p1, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v4, 0x0

    const/4 v1, 0x3

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    iput v3, p0, Landroidx/mediarouter/media/q0$f;->g:I

    iget-boolean p1, p0, Landroidx/mediarouter/media/q0$f;->c:Z

    if-eqz p1, :cond_48

    invoke-virtual {v0, v3}, Landroidx/mediarouter/media/q0$a;->a(I)V

    iget p1, p0, Landroidx/mediarouter/media/q0$f;->d:I

    if-ltz p1, :cond_3c

    iget v1, p0, Landroidx/mediarouter/media/q0$f;->g:I

    invoke-virtual {v0, v1, p1}, Landroidx/mediarouter/media/q0$a;->c(II)V

    const/4 p1, -0x1

    iput p1, p0, Landroidx/mediarouter/media/q0$f;->d:I

    :cond_3c
    iget p1, p0, Landroidx/mediarouter/media/q0$f;->e:I

    if-eqz p1, :cond_48

    iget v1, p0, Landroidx/mediarouter/media/q0$f;->g:I

    invoke-virtual {v0, v1, p1}, Landroidx/mediarouter/media/q0$a;->d(II)V

    const/4 p1, 0x0

    iput p1, p0, Landroidx/mediarouter/media/q0$f;->e:I

    :cond_48
    return-void
.end method

.method public final d(Landroid/content/Intent;Landroidx/mediarouter/media/w$c;)Z
    .registers 10

    iget-object v0, p0, Landroidx/mediarouter/media/q0$f;->f:Landroidx/mediarouter/media/q0$a;

    const/4 v6, 0x0

    if-eqz v0, :cond_20

    iget v3, p0, Landroidx/mediarouter/media/q0$f;->g:I

    iget v2, v0, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 v1, v2, 0x1

    iput v1, v0, Landroidx/mediarouter/media/q0$a;->d:I

    const/16 v1, 0x9

    const/4 v5, 0x0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    move-result p1

    if-eqz p1, :cond_20

    const/4 p1, 0x1

    if-eqz p2, :cond_1f

    iget-object v0, v0, Landroidx/mediarouter/media/q0$a;->h:Landroid/util/SparseArray;

    invoke-virtual {v0, v2, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1f
    return p1

    :cond_20
    return v6
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/q0$f;->h:Landroidx/mediarouter/media/q0;

    iget-object v1, v0, Landroidx/mediarouter/media/q0;->k:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroidx/mediarouter/media/q0$f;->b()V

    invoke-virtual {v0}, Landroidx/mediarouter/media/q0;->n()V

    return-void
.end method

.method public final f()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/mediarouter/media/q0$f;->c:Z

    iget-object v0, p0, Landroidx/mediarouter/media/q0$f;->f:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_c

    iget v1, p0, Landroidx/mediarouter/media/q0$f;->g:I

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/q0$a;->a(I)V

    :cond_c
    return-void
.end method

.method public final g(I)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/q0$f;->f:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_a

    iget v1, p0, Landroidx/mediarouter/media/q0$f;->g:I

    invoke-virtual {v0, v1, p1}, Landroidx/mediarouter/media/q0$a;->c(II)V

    return-void

    :cond_a
    iput p1, p0, Landroidx/mediarouter/media/q0$f;->d:I

    const/4 p1, 0x0

    iput p1, p0, Landroidx/mediarouter/media/q0$f;->e:I

    return-void
.end method

.method public final h()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/q0$f;->i(I)V

    return-void
.end method

.method public final i(I)V
    .registers 9

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/media/q0$f;->c:Z

    iget-object v1, p0, Landroidx/mediarouter/media/q0$f;->f:Landroidx/mediarouter/media/q0$a;

    if-eqz v1, :cond_1e

    iget v4, p0, Landroidx/mediarouter/media/q0$f;->g:I

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v0, "unselectReason"

    invoke-virtual {v6, v0, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v3, v1, Landroidx/mediarouter/media/q0$a;->d:I

    add-int/lit8 p1, v3, 0x1

    iput p1, v1, Landroidx/mediarouter/media/q0$a;->d:I

    const/4 v5, 0x0

    const/4 v2, 0x6

    invoke-virtual/range {v1 .. v6}, Landroidx/mediarouter/media/q0$a;->b(IIILjava/lang/Object;Landroid/os/Bundle;)Z

    :cond_1e
    return-void
.end method

.method public final j(I)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/q0$f;->f:Landroidx/mediarouter/media/q0$a;

    if-eqz v0, :cond_a

    iget v1, p0, Landroidx/mediarouter/media/q0$f;->g:I

    invoke-virtual {v0, v1, p1}, Landroidx/mediarouter/media/q0$a;->d(II)V

    return-void

    :cond_a
    iget v0, p0, Landroidx/mediarouter/media/q0$f;->e:I

    add-int/2addr v0, p1

    iput v0, p0, Landroidx/mediarouter/media/q0$f;->e:I

    return-void
.end method
