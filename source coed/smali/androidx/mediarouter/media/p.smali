###### Class androidx.mediarouter.media.p (androidx.mediarouter.media.p)
.class public abstract Landroidx/mediarouter/media/p;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroidx/mediarouter/media/p$d;

.field public final c:Landroidx/mediarouter/media/p$c;

.field public d:Landroidx/mediarouter/media/p$a;

.field public e:Landroidx/mediarouter/media/o;

.field public f:Z

.field public g:Landroidx/mediarouter/media/r;

.field public h:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/mediarouter/media/p$d;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroidx/mediarouter/media/p$c;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/p$c;-><init>(Landroidx/mediarouter/media/p;)V

    iput-object v0, p0, Landroidx/mediarouter/media/p;->c:Landroidx/mediarouter/media/p$c;

    if-eqz p1, :cond_24

    iput-object p1, p0, Landroidx/mediarouter/media/p;->a:Landroid/content/Context;

    if-nez p2, :cond_21

    new-instance p2, Landroidx/mediarouter/media/p$d;

    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-direct {p2, v0}, Landroidx/mediarouter/media/p$d;-><init>(Landroid/content/ComponentName;)V

    iput-object p2, p0, Landroidx/mediarouter/media/p;->b:Landroidx/mediarouter/media/p$d;

    return-void

    :cond_21
    iput-object p2, p0, Landroidx/mediarouter/media/p;->b:Landroidx/mediarouter/media/p$d;

    return-void

    :cond_24
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public d(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;
    .registers 3

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "initialMemberRouteId cannot be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public e(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;
    .registers 3

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "routeId cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public f(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/p$e;
    .registers 3

    if-eqz p1, :cond_11

    if-eqz p2, :cond_9

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/p;->e(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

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

.method public g(Landroidx/mediarouter/media/o;)V
    .registers 2

    return-void
.end method

.method public final h(Landroidx/mediarouter/media/r;)V
    .registers 3

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object v0, p0, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    if-eq v0, p1, :cond_15

    iput-object p1, p0, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    iget-boolean p1, p0, Landroidx/mediarouter/media/p;->h:Z

    if-nez p1, :cond_15

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/mediarouter/media/p;->h:Z

    iget-object v0, p0, Landroidx/mediarouter/media/p;->c:Landroidx/mediarouter/media/p$c;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_15
    return-void
.end method

.method public final i(Landroidx/mediarouter/media/o;)V
    .registers 3

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object v0, p0, Landroidx/mediarouter/media/p;->e:Landroidx/mediarouter/media/o;

    invoke-static {v0, p1}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_1b

    :cond_c
    iput-object p1, p0, Landroidx/mediarouter/media/p;->e:Landroidx/mediarouter/media/o;

    iget-boolean p1, p0, Landroidx/mediarouter/media/p;->f:Z

    if-nez p1, :cond_1b

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/mediarouter/media/p;->f:Z

    iget-object p1, p0, Landroidx/mediarouter/media/p;->c:Landroidx/mediarouter/media/p$c;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1b
    :goto_1b
    return-void
.end method

###### Class androidx.mediarouter.media.p.a (androidx.mediarouter.media.p$a)
.class public abstract Landroidx/mediarouter/media/p$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Landroidx/mediarouter/media/p;Landroidx/mediarouter/media/r;)V
.end method

###### Class androidx.mediarouter.media.p.b (androidx.mediarouter.media.p$b)
.class public abstract Landroidx/mediarouter/media/p$b;
.super Landroidx/mediarouter/media/p$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/mediarouter/media/p$b$b;,
        Landroidx/mediarouter/media/p$b$c;
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;

.field public b:Ljava/util/concurrent/Executor;

.field public c:Landroidx/mediarouter/media/p$b$c;

.field public d:Landroidx/mediarouter/media/n;

.field public e:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroidx/mediarouter/media/p$e;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/p$b;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public k()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public l()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final m(Landroidx/mediarouter/media/n;Ljava/util/ArrayList;)V
    .registers 7

    if-eqz p1, :cond_23

    iget-object v0, p0, Landroidx/mediarouter/media/p$b;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Landroidx/mediarouter/media/p$b;->b:Ljava/util/concurrent/Executor;

    if-eqz v1, :cond_16

    iget-object v2, p0, Landroidx/mediarouter/media/p$b;->c:Landroidx/mediarouter/media/p$b$c;

    new-instance v3, Landroidx/mediarouter/media/q;

    invoke-direct {v3, p0, v2, p1, p2}, Landroidx/mediarouter/media/q;-><init>(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/p$b$c;Landroidx/mediarouter/media/n;Ljava/util/ArrayList;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1f

    :catchall_14
    move-exception p1

    goto :goto_21

    :cond_16
    iput-object p1, p0, Landroidx/mediarouter/media/p$b;->d:Landroidx/mediarouter/media/n;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Landroidx/mediarouter/media/p$b;->e:Ljava/util/ArrayList;

    :goto_1f
    monitor-exit v0

    return-void

    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_14

    throw p1

    :cond_23
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "groupRoute must not be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract n(Ljava/lang/String;)V
.end method

.method public abstract o(Ljava/lang/String;)V
.end method

.method public abstract p(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public final q(Ljava/util/concurrent/Executor;Landroidx/mediarouter/media/p$b$c;)V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/p$b;->a:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_35

    if-eqz p2, :cond_2d

    :try_start_7
    iput-object p1, p0, Landroidx/mediarouter/media/p$b;->b:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Landroidx/mediarouter/media/p$b;->c:Landroidx/mediarouter/media/p$b$c;

    iget-object p1, p0, Landroidx/mediarouter/media/p$b;->e:Ljava/util/ArrayList;

    if-eqz p1, :cond_2b

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2b

    iget-object p1, p0, Landroidx/mediarouter/media/p$b;->d:Landroidx/mediarouter/media/n;

    iget-object v1, p0, Landroidx/mediarouter/media/p$b;->e:Ljava/util/ArrayList;

    const/4 v2, 0x0

    iput-object v2, p0, Landroidx/mediarouter/media/p$b;->d:Landroidx/mediarouter/media/n;

    iput-object v2, p0, Landroidx/mediarouter/media/p$b;->e:Ljava/util/ArrayList;

    iget-object v2, p0, Landroidx/mediarouter/media/p$b;->b:Ljava/util/concurrent/Executor;

    new-instance v3, Landroidx/mediarouter/media/p$b$a;

    invoke-direct {v3, p0, p2, p1, v1}, Landroidx/mediarouter/media/p$b$a;-><init>(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/p$b$c;Landroidx/mediarouter/media/n;Ljava/util/ArrayList;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_2b

    :catchall_29
    move-exception p1

    goto :goto_3d

    :cond_2b
    :goto_2b
    monitor-exit v0

    return-void

    :cond_2d
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Listener shouldn\'t be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_35
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Executor shouldn\'t be null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_7 .. :try_end_3e} :catchall_29

    throw p1
.end method

###### Class androidx.mediarouter.media.p.b.a (androidx.mediarouter.media.p$b$a)
.class public final Landroidx/mediarouter/media/p$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/p$b$c;

.field public final synthetic b:Landroidx/mediarouter/media/n;

.field public final synthetic c:Ljava/util/Collection;

.field public final synthetic d:Landroidx/mediarouter/media/p$b;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/p$b$c;Landroidx/mediarouter/media/n;Ljava/util/ArrayList;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/p$b$a;->d:Landroidx/mediarouter/media/p$b;

    iput-object p2, p0, Landroidx/mediarouter/media/p$b$a;->a:Landroidx/mediarouter/media/p$b$c;

    iput-object p3, p0, Landroidx/mediarouter/media/p$b$a;->b:Landroidx/mediarouter/media/n;

    iput-object p4, p0, Landroidx/mediarouter/media/p$b$a;->c:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/media/p$b$a;->b:Landroidx/mediarouter/media/n;

    iget-object v1, p0, Landroidx/mediarouter/media/p$b$a;->c:Ljava/util/Collection;

    iget-object v2, p0, Landroidx/mediarouter/media/p$b$a;->a:Landroidx/mediarouter/media/p$b$c;

    iget-object v3, p0, Landroidx/mediarouter/media/p$b$a;->d:Landroidx/mediarouter/media/p$b;

    invoke-interface {v2, v3, v0, v1}, Landroidx/mediarouter/media/p$b$c;->a(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V

    return-void
.end method

###### Class androidx.mediarouter.media.p.b.C0031b (androidx.mediarouter.media.p$b$b)
.class public final Landroidx/mediarouter/media/p$b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/media/n;

.field public final b:I

.field public final c:Z

.field public final d:Z

.field public final e:Z

.field public f:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/n;IZZZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/p$b$b;->a:Landroidx/mediarouter/media/n;

    iput p2, p0, Landroidx/mediarouter/media/p$b$b;->b:I

    iput-boolean p3, p0, Landroidx/mediarouter/media/p$b$b;->c:Z

    iput-boolean p4, p0, Landroidx/mediarouter/media/p$b$b;->d:Z

    iput-boolean p5, p0, Landroidx/mediarouter/media/p$b$b;->e:Z

    return-void
.end method

###### Class androidx.mediarouter.media.p.b.c (androidx.mediarouter.media.p$b$c)
.class public interface abstract Landroidx/mediarouter/media/p$b$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/mediarouter/media/p$b;",
            "Landroidx/mediarouter/media/n;",
            "Ljava/util/Collection<",
            "Landroidx/mediarouter/media/p$b$b;",
            ">;)V"
        }
    .end annotation
.end method

###### Class androidx.mediarouter.media.p.c (androidx.mediarouter.media.p$c)
.class public final Landroidx/mediarouter/media/p$c;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/p;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/p;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/p$c;->a:Landroidx/mediarouter/media/p;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 5

    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/mediarouter/media/p$c;->a:Landroidx/mediarouter/media/p;

    if-eq p1, v0, :cond_14

    const/4 v0, 0x2

    if-eq p1, v0, :cond_c

    goto :goto_1f

    :cond_c
    iput-boolean v1, v2, Landroidx/mediarouter/media/p;->f:Z

    iget-object p1, v2, Landroidx/mediarouter/media/p;->e:Landroidx/mediarouter/media/o;

    invoke-virtual {v2, p1}, Landroidx/mediarouter/media/p;->g(Landroidx/mediarouter/media/o;)V

    return-void

    :cond_14
    iput-boolean v1, v2, Landroidx/mediarouter/media/p;->h:Z

    iget-object p1, v2, Landroidx/mediarouter/media/p;->d:Landroidx/mediarouter/media/p$a;

    if-eqz p1, :cond_1f

    iget-object v0, v2, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    invoke-virtual {p1, v2, v0}, Landroidx/mediarouter/media/p$a;->a(Landroidx/mediarouter/media/p;Landroidx/mediarouter/media/r;)V

    :cond_1f
    :goto_1f
    return-void
.end method

###### Class androidx.mediarouter.media.p.d (androidx.mediarouter.media.p$d)
.class public final Landroidx/mediarouter/media/p$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Landroid/content/ComponentName;


# direct methods
.method public constructor <init>(Landroid/content/ComponentName;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/p$d;->a:Landroid/content/ComponentName;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ProviderMetadata{ componentName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/mediarouter/media/p$d;->a:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class androidx.mediarouter.media.p.e (androidx.mediarouter.media.p$e)
.class public abstract Landroidx/mediarouter/media/p$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "e"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public d(Landroid/content/Intent;Landroidx/mediarouter/media/w$c;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public e()V
    .registers 1

    return-void
.end method

.method public f()V
    .registers 1

    return-void
.end method

.method public g(I)V
    .registers 2

    return-void
.end method

.method public h()V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public i(I)V
    .registers 2

    invoke-virtual {p0}, Landroidx/mediarouter/media/p$e;->h()V

    return-void
.end method

.method public j(I)V
    .registers 2

    return-void
.end method
