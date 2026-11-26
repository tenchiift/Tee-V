###### Class androidx.mediarouter.media.w (androidx.mediarouter.media.w)
.class public final Landroidx/mediarouter/media/w;
.super Ljava/lang/Object;


# static fields
.field public static final c:Z

.field public static d:Landroidx/mediarouter/media/w$d;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/w$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "MediaRouter"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w;->b:Ljava/util/ArrayList;

    iput-object p1, p0, Landroidx/mediarouter/media/w;->a:Landroid/content/Context;

    return-void
.end method

.method public static b()V
    .registers 2

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_b

    return-void

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The media router service must only be accessed on the application\'s main thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static c(Landroid/content/Context;)Landroidx/mediarouter/media/w;
    .registers 7

    if-eqz p0, :cond_91

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    if-nez v0, :cond_60

    new-instance v0, Landroidx/mediarouter/media/w$d;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/mediarouter/media/w$d;-><init>(Landroid/content/Context;)V

    sput-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v1, v0, Landroidx/mediarouter/media/w$d;->l:Landroidx/mediarouter/media/v0$d;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w$d;->a(Landroidx/mediarouter/media/p;)V

    iget-object v1, v0, Landroidx/mediarouter/media/w$d;->c:Landroidx/mediarouter/media/e;

    if-eqz v1, :cond_20

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w$d;->a(Landroidx/mediarouter/media/p;)V

    :cond_20
    new-instance v1, Landroidx/mediarouter/media/t0;

    iget-object v2, v0, Landroidx/mediarouter/media/w$d;->a:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Landroidx/mediarouter/media/t0;-><init>(Landroid/content/Context;Landroidx/mediarouter/media/w$d;)V

    iget-boolean v0, v1, Landroidx/mediarouter/media/t0;->f:Z

    if-nez v0, :cond_60

    const/4 v0, 0x1

    iput-boolean v0, v1, Landroidx/mediarouter/media/t0;->f:Z

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_RESTARTED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "package"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    iget-object v2, v1, Landroidx/mediarouter/media/t0;->g:Landroidx/mediarouter/media/t0$a;

    const/4 v3, 0x0

    iget-object v4, v1, Landroidx/mediarouter/media/t0;->a:Landroid/content/Context;

    iget-object v5, v1, Landroidx/mediarouter/media/t0;->c:Landroid/os/Handler;

    invoke-virtual {v4, v2, v0, v3, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    iget-object v0, v1, Landroidx/mediarouter/media/t0;->h:Landroidx/mediarouter/media/t0$b;

    invoke-virtual {v5, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_60
    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_68
    :goto_68
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_83

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/w;

    if-nez v2, :cond_7e

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_68

    :cond_7e
    iget-object v3, v2, Landroidx/mediarouter/media/w;->a:Landroid/content/Context;

    if-ne v3, p0, :cond_68

    return-object v2

    :cond_83
    new-instance v1, Landroidx/mediarouter/media/w;

    invoke-direct {v1, p0}, Landroidx/mediarouter/media/w;-><init>(Landroid/content/Context;)V

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v1

    :cond_91
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "context must not be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static d()Landroid/support/v4/media/session/MediaSessionCompat$Token;
    .registers 2

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v1, v0, Landroidx/mediarouter/media/w$d;->A:Landroidx/mediarouter/media/w$d$d;

    if-eqz v1, :cond_f

    iget-object v0, v1, Landroidx/mediarouter/media/w$d$d;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz v0, :cond_18

    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat;->a:Landroid/support/v4/media/session/MediaSessionCompat$c;

    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat$c;->b:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    return-object v0

    :cond_f
    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->B:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz v0, :cond_18

    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat;->a:Landroid/support/v4/media/session/MediaSessionCompat$c;

    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat$c;->b:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    return-object v0

    :cond_18
    const/4 v0, 0x0

    return-object v0
.end method

.method public static e()Landroidx/mediarouter/media/w$g;
    .registers 1

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$d;->e()Landroidx/mediarouter/media/w$g;

    move-result-object v0

    return-object v0
.end method

.method public static f(Landroidx/mediarouter/media/v;I)Z
    .registers 9

    if-eqz p0, :cond_3e

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v1, v0, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroidx/mediarouter/media/v;->c()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_11

    goto :goto_3d

    :cond_11
    and-int/lit8 v2, p1, 0x2

    const/4 v4, 0x1

    if-nez v2, :cond_1b

    iget-boolean v0, v0, Landroidx/mediarouter/media/w$d;->m:Z

    if-eqz v0, :cond_1b

    goto :goto_39

    :cond_1b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_20
    if-ge v2, v0, :cond_3d

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/media/w$g;

    and-int/lit8 v6, p1, 0x1

    if-eqz v6, :cond_33

    invoke-virtual {v5}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v6

    if-eqz v6, :cond_33

    goto :goto_3a

    :cond_33
    invoke-virtual {v5, p0}, Landroidx/mediarouter/media/w$g;->g(Landroidx/mediarouter/media/v;)Z

    move-result v5

    if-eqz v5, :cond_3a

    :goto_39
    return v4

    :cond_3a
    :goto_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_3d
    :goto_3d
    return v3

    :cond_3e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "selector must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static h(I)V
    .registers 3

    if-ltz p0, :cond_1c

    const/4 v0, 0x3

    if-gt p0, v0, :cond_1c

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$d;->c()Landroidx/mediarouter/media/w$g;

    move-result-object v0

    sget-object v1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$d;->e()Landroidx/mediarouter/media/w$g;

    move-result-object v1

    if-eq v1, v0, :cond_1b

    sget-object v1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {v1, v0, p0}, Landroidx/mediarouter/media/w$d;->h(Landroidx/mediarouter/media/w$g;I)V

    :cond_1b
    return-void

    :cond_1c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unsupported reason to unselect route"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V
    .registers 9

    if-eqz p1, :cond_7b

    if-eqz p2, :cond_73

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v0, :cond_14

    invoke-virtual {p1}, Landroidx/mediarouter/media/v;->toString()Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    :cond_14
    iget-object v0, p0, Landroidx/mediarouter/media/w;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1c
    if-ge v3, v1, :cond_2c

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/mediarouter/media/w$b;

    iget-object v4, v4, Landroidx/mediarouter/media/w$b;->b:Landroidx/mediarouter/media/w$a;

    if-ne v4, p2, :cond_29

    goto :goto_2d

    :cond_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_2c
    const/4 v3, -0x1

    :goto_2d
    if-gez v3, :cond_38

    new-instance v1, Landroidx/mediarouter/media/w$b;

    invoke-direct {v1, p0, p2}, Landroidx/mediarouter/media/w$b;-><init>(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$a;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    :cond_38
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Landroidx/mediarouter/media/w$b;

    :goto_3f
    iget p2, v1, Landroidx/mediarouter/media/w$b;->d:I

    const/4 v0, 0x1

    if-eq p3, p2, :cond_47

    iput p3, v1, Landroidx/mediarouter/media/w$b;->d:I

    const/4 v2, 0x1

    :cond_47
    iget-object p2, v1, Landroidx/mediarouter/media/w$b;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {p2}, Landroidx/mediarouter/media/v;->a()V

    invoke-virtual {p1}, Landroidx/mediarouter/media/v;->a()V

    iget-object p2, p2, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    iget-object p3, p1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_6a

    new-instance p2, Landroidx/mediarouter/media/v$a;

    iget-object p3, v1, Landroidx/mediarouter/media/w$b;->c:Landroidx/mediarouter/media/v;

    invoke-direct {p2, p3}, Landroidx/mediarouter/media/v$a;-><init>(Landroidx/mediarouter/media/v;)V

    invoke-virtual {p2, p1}, Landroidx/mediarouter/media/v$a;->b(Landroidx/mediarouter/media/v;)V

    invoke-virtual {p2}, Landroidx/mediarouter/media/v$a;->c()Landroidx/mediarouter/media/v;

    move-result-object p1

    iput-object p1, v1, Landroidx/mediarouter/media/w$b;->c:Landroidx/mediarouter/media/v;

    goto :goto_6b

    :cond_6a
    move v0, v2

    :goto_6b
    if-eqz v0, :cond_72

    sget-object p1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$d;->j()V

    :cond_72
    return-void

    :cond_73
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "callback must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "selector must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final g(Landroidx/mediarouter/media/w$a;)V
    .registers 6

    if-eqz p1, :cond_2f

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v0, :cond_c

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    :cond_c
    iget-object v0, p0, Landroidx/mediarouter/media/w;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_23

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w$b;

    iget-object v3, v3, Landroidx/mediarouter/media/w$b;->b:Landroidx/mediarouter/media/w$a;

    if-ne v3, p1, :cond_20

    goto :goto_24

    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_23
    const/4 v2, -0x1

    :goto_24
    if-ltz v2, :cond_2e

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    sget-object p1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$d;->j()V

    :cond_2e
    return-void

    :cond_2f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "callback must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class androidx.mediarouter.media.w.a (androidx.mediarouter.media.w$a)
.class public abstract Landroidx/mediarouter/media/w$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/mediarouter/media/w;)V
    .registers 2

    return-void
.end method

.method public b(Landroidx/mediarouter/media/w;)V
    .registers 2

    return-void
.end method

.method public c(Landroidx/mediarouter/media/w;)V
    .registers 2

    return-void
.end method

.method public d(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    return-void
.end method

.method public e(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    return-void
.end method

.method public f(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    return-void
.end method

.method public g(Landroidx/mediarouter/media/w$g;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public h(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    invoke-virtual {p0, p2}, Landroidx/mediarouter/media/w$a;->g(Landroidx/mediarouter/media/w$g;)V

    return-void
.end method

.method public i()V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public j(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;I)V
    .registers 4

    invoke-virtual {p0}, Landroidx/mediarouter/media/w$a;->i()V

    return-void
.end method

.method public k(Landroidx/mediarouter/media/w$g;)V
    .registers 2

    return-void
.end method

###### Class androidx.mediarouter.media.w.b (androidx.mediarouter.media.w$b)
.class public final Landroidx/mediarouter/media/w$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/media/w;

.field public final b:Landroidx/mediarouter/media/w$a;

.field public c:Landroidx/mediarouter/media/v;

.field public d:I


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/w$b;->a:Landroidx/mediarouter/media/w;

    iput-object p2, p0, Landroidx/mediarouter/media/w$b;->b:Landroidx/mediarouter/media/w$a;

    sget-object p1, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    iput-object p1, p0, Landroidx/mediarouter/media/w$b;->c:Landroidx/mediarouter/media/v;

    return-void
.end method

###### Class androidx.mediarouter.media.w.c (androidx.mediarouter.media.w$c)
.class public abstract Landroidx/mediarouter/media/w$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    return-void
.end method

.method public b(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

###### Class androidx.mediarouter.media.w.d (androidx.mediarouter.media.w$d)
.class public final Landroidx/mediarouter/media/w$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/mediarouter/media/w$d$c;,
        Landroidx/mediarouter/media/w$d$g;,
        Landroidx/mediarouter/media/w$d$d;,
        Landroidx/mediarouter/media/w$d$e;,
        Landroidx/mediarouter/media/w$d$f;
    }
.end annotation


# instance fields
.field public A:Landroidx/mediarouter/media/w$d$d;

.field public B:Landroid/support/v4/media/session/MediaSessionCompat;

.field public final C:Landroidx/mediarouter/media/w$d$b;

.field public final a:Landroid/content/Context;

.field public final b:Z

.field public final c:Landroidx/mediarouter/media/e;

.field public final d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/mediarouter/media/w;",
            ">;>;"
        }
    .end annotation
.end field

.field public final e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/w$g;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ljava/util/HashMap;

.field public final g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/w$f;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/w$d$g;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Landroidx/mediarouter/media/u0;

.field public final j:Landroidx/mediarouter/media/w$d$f;

.field public final k:Landroidx/mediarouter/media/w$d$c;

.field public final l:Landroidx/mediarouter/media/v0$d;

.field public final m:Z

.field public n:Landroidx/mediarouter/media/n0;

.field public o:Landroidx/mediarouter/media/w$g;

.field public p:Landroidx/mediarouter/media/w$g;

.field public q:Landroidx/mediarouter/media/w$g;

.field public r:Landroidx/mediarouter/media/p$e;

.field public s:Landroidx/mediarouter/media/w$g;

.field public t:Landroidx/mediarouter/media/p$b;

.field public final u:Ljava/util/HashMap;

.field public v:Landroidx/mediarouter/media/o;

.field public w:Landroidx/mediarouter/media/o;

.field public x:I

.field public y:Lcom/google/android/gms/internal/cast/d;

.field public z:Landroidx/mediarouter/media/w$e;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SyntheticAccessor",
            "NewApi"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->d:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->f:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->g:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->h:Ljava/util/ArrayList;

    new-instance v0, Landroidx/mediarouter/media/u0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput v1, v0, Landroidx/mediarouter/media/u0;->c:I

    const/4 v2, 0x3

    iput v2, v0, Landroidx/mediarouter/media/u0;->d:I

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->i:Landroidx/mediarouter/media/u0;

    new-instance v0, Landroidx/mediarouter/media/w$d$f;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/w$d$f;-><init>(Landroidx/mediarouter/media/w$d;)V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->j:Landroidx/mediarouter/media/w$d$f;

    new-instance v0, Landroidx/mediarouter/media/w$d$c;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/w$d$c;-><init>(Landroidx/mediarouter/media/w$d;)V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->u:Ljava/util/HashMap;

    new-instance v0, Landroidx/mediarouter/media/w$d$a;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/w$d$a;-><init>(Landroidx/mediarouter/media/w$d;)V

    new-instance v0, Landroidx/mediarouter/media/w$d$b;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/w$d$b;-><init>(Landroidx/mediarouter/media/w$d;)V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->C:Landroidx/mediarouter/media/w$d$b;

    iput-object p1, p0, Landroidx/mediarouter/media/w$d;->a:Landroid/content/Context;

    const-string v0, "activity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v0

    iput-boolean v0, p0, Landroidx/mediarouter/media/w$d;->m:Z

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_8c

    sget v2, Landroidx/mediarouter/media/o0;->a:I

    new-instance v2, Landroid/content/Intent;

    const-class v3, Landroidx/mediarouter/media/o0;

    invoke-direct {v2, p1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_89

    const/4 v1, 0x1

    :cond_89
    iput-boolean v1, p0, Landroidx/mediarouter/media/w$d;->b:Z

    goto :goto_8e

    :cond_8c
    iput-boolean v1, p0, Landroidx/mediarouter/media/w$d;->b:Z

    :goto_8e
    iget-boolean v1, p0, Landroidx/mediarouter/media/w$d;->b:Z

    if-eqz v1, :cond_9f

    new-instance v1, Landroidx/mediarouter/media/e;

    new-instance v2, Landroidx/mediarouter/media/w$d$e;

    invoke-direct {v2, p0}, Landroidx/mediarouter/media/w$d$e;-><init>(Landroidx/mediarouter/media/w$d;)V

    invoke-direct {v1, p1, v2}, Landroidx/mediarouter/media/e;-><init>(Landroid/content/Context;Landroidx/mediarouter/media/w$d$e;)V

    iput-object v1, p0, Landroidx/mediarouter/media/w$d;->c:Landroidx/mediarouter/media/e;

    goto :goto_a2

    :cond_9f
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/mediarouter/media/w$d;->c:Landroidx/mediarouter/media/e;

    :goto_a2
    const/16 v1, 0x18

    if-lt v0, v1, :cond_ac

    new-instance v0, Landroidx/mediarouter/media/v0$a;

    invoke-direct {v0, p1, p0}, Landroidx/mediarouter/media/v0$b;-><init>(Landroid/content/Context;Landroidx/mediarouter/media/w$d;)V

    goto :goto_b1

    :cond_ac
    new-instance v0, Landroidx/mediarouter/media/v0$d;

    invoke-direct {v0, p1, p0}, Landroidx/mediarouter/media/v0$b;-><init>(Landroid/content/Context;Landroidx/mediarouter/media/w$d;)V

    :goto_b1
    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->l:Landroidx/mediarouter/media/v0$d;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/p;)V
    .registers 5

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/w$d;->d(Landroidx/mediarouter/media/p;)Landroidx/mediarouter/media/w$f;

    move-result-object v0

    if-nez v0, :cond_2f

    new-instance v0, Landroidx/mediarouter/media/w$f;

    invoke-direct {v0, p1}, Landroidx/mediarouter/media/w$f;-><init>(Landroidx/mediarouter/media/p;)V

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-boolean v1, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v1, :cond_17

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$f;->toString()Ljava/lang/String;

    :cond_17
    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    const/16 v2, 0x201

    invoke-virtual {v1, v2, v0}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    iget-object v1, p1, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    invoke-virtual {p0, v0, v1}, Landroidx/mediarouter/media/w$d;->l(Landroidx/mediarouter/media/w$f;Landroidx/mediarouter/media/r;)V

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->j:Landroidx/mediarouter/media/w$d$f;

    iput-object v0, p1, Landroidx/mediarouter/media/p;->d:Landroidx/mediarouter/media/p$a;

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->v:Landroidx/mediarouter/media/o;

    invoke-virtual {p1, v0}, Landroidx/mediarouter/media/p;->i(Landroidx/mediarouter/media/o;)V

    :cond_2f
    return-void
.end method

.method public final b(Landroidx/mediarouter/media/w$f;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    iget-object p1, p1, Landroidx/mediarouter/media/w$f;->c:Landroidx/mediarouter/media/p$d;

    iget-object p1, p1, Landroidx/mediarouter/media/p$d;->a:Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ":"

    invoke-static {p1, v0, p2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_16
    const/4 v5, -0x1

    if-ge v4, v2, :cond_2b

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/mediarouter/media/w$g;

    iget-object v6, v6, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_28

    goto :goto_2c

    :cond_28
    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    :cond_2b
    const/4 v4, -0x1

    :goto_2c
    iget-object v2, p0, Landroidx/mediarouter/media/w$d;->f:Ljava/util/HashMap;

    if-gez v4, :cond_39

    new-instance v1, Ls0/c;

    invoke-direct {v1, p1, p2}, Ls0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_39
    const-string v4, " isn\'t unique in "

    const-string v6, " or we\'re trying to assign a unique ID for an already added route"

    const-string v7, "Either "

    invoke-static {v7, p2, v4, p1, v6}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "MediaRouter"

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x2

    :goto_49
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_64
    if-ge v8, v7, :cond_78

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/mediarouter/media/w$g;

    iget-object v9, v9, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_75

    goto :goto_79

    :cond_75
    add-int/lit8 v8, v8, 0x1

    goto :goto_64

    :cond_78
    const/4 v8, -0x1

    :goto_79
    if-gez v8, :cond_84

    new-instance v0, Ls0/c;

    invoke-direct {v0, p1, p2}, Ls0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v6

    :cond_84
    add-int/lit8 v4, v4, 0x1

    goto :goto_49
.end method

.method public final c()Landroidx/mediarouter/media/w$g;
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_7
    if-ge v2, v1, :cond_34

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroidx/mediarouter/media/w$g;

    iget-object v4, p0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    if-eq v3, v4, :cond_7

    invoke-virtual {v3}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v4

    iget-object v5, p0, Landroidx/mediarouter/media/w$d;->l:Landroidx/mediarouter/media/v0$d;

    if-ne v4, v5, :cond_7

    const-string v4, "android.media.intent.category.LIVE_AUDIO"

    invoke-virtual {v3, v4}, Landroidx/mediarouter/media/w$g;->k(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string v4, "android.media.intent.category.LIVE_VIDEO"

    invoke-virtual {v3, v4}, Landroidx/mediarouter/media/w$g;->k(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {v3}, Landroidx/mediarouter/media/w$g;->e()Z

    move-result v4

    if-eqz v4, :cond_7

    return-object v3

    :cond_34
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    return-object v0
.end method

.method public final d(Landroidx/mediarouter/media/p;)Landroidx/mediarouter/media/w$f;
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_1d

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w$f;

    iget-object v3, v3, Landroidx/mediarouter/media/w$f;->a:Landroidx/mediarouter/media/p;

    if-ne v3, p1, :cond_1a

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$f;

    return-object p1

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_1d
    const/4 p1, 0x0

    return-object p1
.end method

.method public final e()Landroidx/mediarouter/media/w$g;
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "There is no currently selected route.  The media router has not yet been fully initialized."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final f()V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_8d

    :cond_a
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    iget-object v0, v0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w$g;

    iget-object v3, v3, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    :cond_2d
    iget-object v2, p0, Landroidx/mediarouter/media/w$d;->u:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_37
    :goto_37
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_37

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/mediarouter/media/p$e;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroidx/mediarouter/media/p$e;->i(I)V

    invoke-virtual {v4}, Landroidx/mediarouter/media/p$e;->e()V

    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_37

    :cond_5e
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_62
    :goto_62
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/w$g;

    iget-object v3, v1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_62

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v3

    iget-object v4, v1, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    iget-object v5, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    iget-object v5, v5, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroidx/mediarouter/media/p;->f(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/mediarouter/media/p$e;->f()V

    iget-object v1, v1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_62

    :cond_8d
    :goto_8d
    return-void
.end method

.method public final g(Landroidx/mediarouter/media/w$d;Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/p$e;ILandroidx/mediarouter/media/w$g;Ljava/util/Collection;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/mediarouter/media/w$d;",
            "Landroidx/mediarouter/media/w$g;",
            "Landroidx/mediarouter/media/p$e;",
            "I",
            "Landroidx/mediarouter/media/w$g;",
            "Ljava/util/Collection<",
            "Landroidx/mediarouter/media/p$b$b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->z:Landroidx/mediarouter/media/w$e;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$e;->a()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->z:Landroidx/mediarouter/media/w$e;

    :cond_a
    new-instance v1, Landroidx/mediarouter/media/w$e;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Landroidx/mediarouter/media/w$e;-><init>(Landroidx/mediarouter/media/w$d;Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/p$e;ILandroidx/mediarouter/media/w$g;Ljava/util/Collection;)V

    iput-object v1, p0, Landroidx/mediarouter/media/w$d;->z:Landroidx/mediarouter/media/w$e;

    iget p1, v1, Landroidx/mediarouter/media/w$e;->b:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_81

    iget-object p1, p0, Landroidx/mediarouter/media/w$d;->y:Lcom/google/android/gms/internal/cast/d;

    if-nez p1, :cond_21

    goto :goto_81

    :cond_21
    iget-object p2, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    sget-object p3, Lcom/google/android/gms/internal/cast/d;->c:Lo7/b;

    const/4 p4, 0x2

    new-array p4, p4, [Ljava/lang/Object;

    const/4 p5, 0x0

    aput-object p2, p4, p5

    const/4 p6, 0x1

    iget-object v0, v1, Landroidx/mediarouter/media/w$e;->d:Landroidx/mediarouter/media/w$g;

    aput-object v0, p4, p6

    const-string p6, "Prepare transfer from Route(%s) to Route(%s)"

    invoke-virtual {p3, p6, p4}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p3, Lcom/google/android/gms/internal/cast/l5;

    invoke-direct {p3}, Lcom/google/android/gms/internal/cast/k5;-><init>()V

    iget-object p4, p1, Lcom/google/android/gms/internal/cast/d;->b:Lcom/google/android/gms/internal/cast/i0;

    new-instance p6, Lcom/google/android/gms/internal/cast/c;

    invoke-direct {p6, p1, p2, v0, p3}, Lcom/google/android/gms/internal/cast/c;-><init>(Lcom/google/android/gms/internal/cast/d;Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/w$g;Lcom/google/android/gms/internal/cast/l5;)V

    invoke-virtual {p4, p6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object p1, p0, Landroidx/mediarouter/media/w$d;->z:Landroidx/mediarouter/media/w$e;

    iget-object p2, p1, Landroidx/mediarouter/media/w$e;->g:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/mediarouter/media/w$d;

    if-eqz p2, :cond_76

    iget-object p4, p2, Landroidx/mediarouter/media/w$d;->z:Landroidx/mediarouter/media/w$e;

    if-eq p4, p1, :cond_55

    goto :goto_76

    :cond_55
    iget-object p4, p1, Landroidx/mediarouter/media/w$e;->h:Lcom/google/android/gms/internal/cast/l5;

    if-nez p4, :cond_6e

    iput-object p3, p1, Landroidx/mediarouter/media/w$e;->h:Lcom/google/android/gms/internal/cast/l5;

    new-instance p4, Landroidx/mediarouter/media/c0;

    invoke-direct {p4, p1, p5}, Landroidx/mediarouter/media/c0;-><init>(Ljava/lang/Object;I)V

    iget-object p1, p2, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Landroidx/mediarouter/media/d0;

    invoke-direct {p2, p1}, Landroidx/mediarouter/media/d0;-><init>(Landroidx/mediarouter/media/w$d$c;)V

    invoke-virtual {p3, p4, p2}, Lcom/google/android/gms/internal/cast/k5;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :cond_6e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "future is already set"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_76
    :goto_76
    const-string p2, "MediaRouter"

    const-string p3, "Router is released. Cancel transfer"

    invoke-static {p2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$e;->a()V

    return-void

    :cond_81
    :goto_81
    invoke-virtual {v1}, Landroidx/mediarouter/media/w$e;->b()V

    return-void
.end method

.method public final h(Landroidx/mediarouter/media/w$g;I)V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "MediaRouter"

    if-nez v0, :cond_1c

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Ignoring attempt to select removed route: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1c
    iget-boolean v0, p1, Landroidx/mediarouter/media/w$g;->g:Z

    if-nez v0, :cond_32

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Ignoring attempt to select disabled route: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_32
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_4a

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v0

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->c:Landroidx/mediarouter/media/e;

    if-ne v0, v1, :cond_4a

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-eq v0, p1, :cond_4a

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroidx/mediarouter/media/e;->o(Ljava/lang/String;)V

    return-void

    :cond_4a
    invoke-virtual {p0, p1, p2}, Landroidx/mediarouter/media/w$d;->i(Landroidx/mediarouter/media/w$g;I)V

    return-void
.end method

.method public final i(Landroidx/mediarouter/media/w$g;I)V
    .registers 15

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    const/4 v1, 0x3

    iget-object v2, p0, Landroidx/mediarouter/media/w$d;->a:Landroid/content/Context;

    const-string v3, "MediaRouter"

    if-eqz v0, :cond_24

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->p:Landroidx/mediarouter/media/w$g;

    if-eqz v0, :cond_a3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    if-eqz v0, :cond_1c

    if-ne v0, p1, :cond_a3

    goto :goto_24

    :cond_1c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "There is no default route.  The media router has not yet been fully initialized."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_24
    :goto_24
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x3

    :goto_32
    array-length v6, v0

    if-ge v5, v6, :cond_5e

    aget-object v6, v0, v5

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "."

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ":"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    :cond_5e
    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    const-string v5, ", callers="

    if-nez v0, :cond_84

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "setSelectedRouteInternal is called while sGlobal is null: pkgName="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a3

    :cond_84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "Default route is selected while a BT route is available: pkgName="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a3
    :goto_a3
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-ne v0, p1, :cond_a8

    return-void

    :cond_a8
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->s:Landroidx/mediarouter/media/w$g;

    const/4 v4, 0x0

    if-eqz v0, :cond_bd

    iput-object v4, p0, Landroidx/mediarouter/media/w$d;->s:Landroidx/mediarouter/media/w$g;

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->t:Landroidx/mediarouter/media/p$b;

    if-eqz v0, :cond_bd

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/p$e;->i(I)V

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->t:Landroidx/mediarouter/media/p$b;

    invoke-virtual {v0}, Landroidx/mediarouter/media/p$e;->e()V

    iput-object v4, p0, Landroidx/mediarouter/media/w$d;->t:Landroidx/mediarouter/media/p$b;

    :cond_bd
    iget-boolean v0, p0, Landroidx/mediarouter/media/w$d;->b:Z

    if-eqz v0, :cond_f9

    iget-object v0, p1, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    iget-object v0, v0, Landroidx/mediarouter/media/w$f;->d:Landroidx/mediarouter/media/r;

    if-eqz v0, :cond_f9

    iget-boolean v0, v0, Landroidx/mediarouter/media/r;->b:Z

    if-eqz v0, :cond_f9

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v0

    iget-object v1, p1, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/p;->d(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;

    move-result-object v0

    if-eqz v0, :cond_e8

    invoke-static {v2}, Lj0/a;->d(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object p2

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->C:Landroidx/mediarouter/media/w$d$b;

    invoke-virtual {v0, p2, v1}, Landroidx/mediarouter/media/p$b;->q(Ljava/util/concurrent/Executor;Landroidx/mediarouter/media/p$b$c;)V

    iput-object p1, p0, Landroidx/mediarouter/media/w$d;->s:Landroidx/mediarouter/media/w$g;

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->t:Landroidx/mediarouter/media/p$b;

    invoke-virtual {v0}, Landroidx/mediarouter/media/p$e;->f()V

    return-void

    :cond_e8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setSelectedRouteInternal: Failed to create dynamic group route controller. route="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f9
    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v0

    iget-object v1, p1, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/p;->e(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object v8

    if-eqz v8, :cond_108

    invoke-virtual {v8}, Landroidx/mediarouter/media/p$e;->f()V

    :cond_108
    sget-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v0, :cond_10f

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->toString()Ljava/lang/String;

    :cond_10f
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-nez v0, :cond_12a

    iput-object p1, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    iput-object v8, p0, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    new-instance v0, Ls0/c;

    invoke-direct {v0, v4, p1}, Ls0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    const/16 v1, 0x106

    invoke-virtual {p1, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iput p2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    :cond_12a
    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v6, p0

    move-object v5, p0

    move-object v7, p1

    move v9, p2

    invoke-virtual/range {v5 .. v11}, Landroidx/mediarouter/media/w$d;->g(Landroidx/mediarouter/media/w$d;Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/p$e;ILandroidx/mediarouter/media/w$g;Ljava/util/Collection;)V

    return-void
.end method

.method public final j()V
    .registers 15

    new-instance v0, Landroidx/mediarouter/media/v$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->d:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_f
    :goto_f
    add-int/lit8 v2, v2, -0x1

    iget-boolean v7, p0, Landroidx/mediarouter/media/w$d;->m:Z

    if-ltz v2, :cond_54

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/ref/WeakReference;

    invoke-virtual {v8}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/mediarouter/media/w;

    if-nez v8, :cond_27

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_f

    :cond_27
    iget-object v8, v8, Landroidx/mediarouter/media/w;->b:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    add-int/2addr v4, v9

    const/4 v10, 0x0

    :goto_2f
    if-ge v10, v9, :cond_f

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/mediarouter/media/w$b;

    iget-object v12, v11, Landroidx/mediarouter/media/w$b;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, v12}, Landroidx/mediarouter/media/v$a;->b(Landroidx/mediarouter/media/v;)V

    iget v11, v11, Landroidx/mediarouter/media/w$b;->d:I

    and-int/lit8 v12, v11, 0x1

    const/4 v13, 0x1

    if-eqz v12, :cond_45

    const/4 v5, 0x1

    const/4 v6, 0x1

    :cond_45
    and-int/lit8 v12, v11, 0x4

    if-eqz v12, :cond_4c

    if-nez v7, :cond_4c

    const/4 v5, 0x1

    :cond_4c
    and-int/lit8 v11, v11, 0x8

    if-eqz v11, :cond_51

    const/4 v5, 0x1

    :cond_51
    add-int/lit8 v10, v10, 0x1

    goto :goto_2f

    :cond_54
    iput v4, p0, Landroidx/mediarouter/media/w$d;->x:I

    if-eqz v5, :cond_5d

    invoke-virtual {v0}, Landroidx/mediarouter/media/v$a;->c()Landroidx/mediarouter/media/v;

    move-result-object v1

    goto :goto_5f

    :cond_5d
    sget-object v1, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    :goto_5f
    invoke-virtual {v0}, Landroidx/mediarouter/media/v$a;->c()Landroidx/mediarouter/media/v;

    move-result-object v0

    iget-boolean v2, p0, Landroidx/mediarouter/media/w$d;->b:Z

    iget-object v4, p0, Landroidx/mediarouter/media/w$d;->c:Landroidx/mediarouter/media/e;

    const/4 v8, 0x0

    if-nez v2, :cond_6b

    goto :goto_a8

    :cond_6b
    iget-object v2, p0, Landroidx/mediarouter/media/w$d;->w:Landroidx/mediarouter/media/o;

    if-eqz v2, :cond_83

    invoke-virtual {v2}, Landroidx/mediarouter/media/o;->a()V

    iget-object v2, v2, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v2, v0}, Landroidx/mediarouter/media/v;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_83

    iget-object v2, p0, Landroidx/mediarouter/media/w$d;->w:Landroidx/mediarouter/media/o;

    invoke-virtual {v2}, Landroidx/mediarouter/media/o;->b()Z

    move-result v2

    if-ne v2, v6, :cond_83

    goto :goto_a8

    :cond_83
    invoke-virtual {v0}, Landroidx/mediarouter/media/v;->c()Z

    move-result v2

    if-eqz v2, :cond_93

    if-nez v6, :cond_93

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->w:Landroidx/mediarouter/media/o;

    if-nez v0, :cond_90

    goto :goto_a8

    :cond_90
    iput-object v8, p0, Landroidx/mediarouter/media/w$d;->w:Landroidx/mediarouter/media/o;

    goto :goto_9a

    :cond_93
    new-instance v2, Landroidx/mediarouter/media/o;

    invoke-direct {v2, v0, v6}, Landroidx/mediarouter/media/o;-><init>(Landroidx/mediarouter/media/v;Z)V

    iput-object v2, p0, Landroidx/mediarouter/media/w$d;->w:Landroidx/mediarouter/media/o;

    :goto_9a
    sget-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v0, :cond_a3

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->w:Landroidx/mediarouter/media/o;

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_a3
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->w:Landroidx/mediarouter/media/o;

    invoke-virtual {v4, v0}, Landroidx/mediarouter/media/p;->i(Landroidx/mediarouter/media/o;)V

    :goto_a8
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->v:Landroidx/mediarouter/media/o;

    if-eqz v0, :cond_c0

    invoke-virtual {v0}, Landroidx/mediarouter/media/o;->a()V

    iget-object v0, v0, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/v;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->v:Landroidx/mediarouter/media/o;

    invoke-virtual {v0}, Landroidx/mediarouter/media/o;->b()Z

    move-result v0

    if-ne v0, v6, :cond_c0

    goto :goto_108

    :cond_c0
    invoke-virtual {v1}, Landroidx/mediarouter/media/v;->c()Z

    move-result v0

    if-eqz v0, :cond_d0

    if-nez v6, :cond_d0

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->v:Landroidx/mediarouter/media/o;

    if-nez v0, :cond_cd

    goto :goto_108

    :cond_cd
    iput-object v8, p0, Landroidx/mediarouter/media/w$d;->v:Landroidx/mediarouter/media/o;

    goto :goto_d7

    :cond_d0
    new-instance v0, Landroidx/mediarouter/media/o;

    invoke-direct {v0, v1, v6}, Landroidx/mediarouter/media/o;-><init>(Landroidx/mediarouter/media/v;Z)V

    iput-object v0, p0, Landroidx/mediarouter/media/w$d;->v:Landroidx/mediarouter/media/o;

    :goto_d7
    sget-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v0, :cond_e0

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->v:Landroidx/mediarouter/media/o;

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_e0
    if-eqz v5, :cond_ed

    if-nez v6, :cond_ed

    if-eqz v7, :cond_ed

    const-string v0, "MediaRouter"

    const-string v1, "Forcing passive route discovery on a low-RAM device, system performance may be affected.  Please consider using CALLBACK_FLAG_REQUEST_DISCOVERY instead of CALLBACK_FLAG_FORCE_DISCOVERY."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_ed
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_f3
    if-ge v3, v1, :cond_108

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/w$f;

    iget-object v2, v2, Landroidx/mediarouter/media/w$f;->a:Landroidx/mediarouter/media/p;

    if-ne v2, v4, :cond_100

    goto :goto_105

    :cond_100
    iget-object v5, p0, Landroidx/mediarouter/media/w$d;->v:Landroidx/mediarouter/media/o;

    invoke-virtual {v2, v5}, Landroidx/mediarouter/media/p;->i(Landroidx/mediarouter/media/o;)V

    :goto_105
    add-int/lit8 v3, v3, 0x1

    goto :goto_f3

    :cond_108
    :goto_108
    return-void
.end method

.method public final k()V
    .registers 12
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-eqz v0, :cond_96

    iget v1, v0, Landroidx/mediarouter/media/w$g;->o:I

    iget-object v2, p0, Landroidx/mediarouter/media/w$d;->i:Landroidx/mediarouter/media/u0;

    iput v1, v2, Landroidx/mediarouter/media/u0;->a:I

    iget v1, v0, Landroidx/mediarouter/media/w$g;->p:I

    iput v1, v2, Landroidx/mediarouter/media/u0;->b:I

    iget v1, v0, Landroidx/mediarouter/media/w$g;->n:I

    iput v1, v2, Landroidx/mediarouter/media/u0;->c:I

    iget v1, v0, Landroidx/mediarouter/media/w$g;->l:I

    iput v1, v2, Landroidx/mediarouter/media/u0;->d:I

    iget-boolean v1, p0, Landroidx/mediarouter/media/w$d;->b:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_2c

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v0

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->c:Landroidx/mediarouter/media/e;

    if-ne v0, v1, :cond_2c

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    invoke-static {v0}, Landroidx/mediarouter/media/e;->l(Landroidx/mediarouter/media/p$e;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Landroidx/mediarouter/media/u0;->e:Ljava/lang/String;

    goto :goto_2e

    :cond_2c
    iput-object v3, v2, Landroidx/mediarouter/media/u0;->e:Ljava/lang/String;

    :goto_2e
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v4, 0x0

    if-gtz v1, :cond_8c

    iget-object v6, p0, Landroidx/mediarouter/media/w$d;->A:Landroidx/mediarouter/media/w$d$d;

    if-eqz v6, :cond_9d

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    if-eqz v1, :cond_84

    if-eq v0, v1, :cond_80

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->p:Landroidx/mediarouter/media/w$g;

    if-ne v0, v1, :cond_48

    goto :goto_80

    :cond_48
    iget v0, v2, Landroidx/mediarouter/media/u0;->c:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_50

    const/4 v4, 0x2

    const/4 v7, 0x2

    goto :goto_51

    :cond_50
    const/4 v7, 0x0

    :goto_51
    iget v8, v2, Landroidx/mediarouter/media/u0;->b:I

    iget v9, v2, Landroidx/mediarouter/media/u0;->a:I

    iget-object v10, v2, Landroidx/mediarouter/media/u0;->e:Ljava/lang/String;

    iget-object v0, v6, Landroidx/mediarouter/media/w$d$d;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz v0, :cond_9d

    iget-object v1, v6, Landroidx/mediarouter/media/w$d$d;->b:Landroidx/mediarouter/media/a0;

    if-eqz v1, :cond_6d

    if-nez v7, :cond_6d

    if-nez v8, :cond_6d

    iput v9, v1, Landroidx/media/p;->d:I

    invoke-virtual {v1}, Landroidx/media/p;->a()Landroid/media/VolumeProvider;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/media/VolumeProvider;->setCurrentVolume(I)V

    return-void

    :cond_6d
    new-instance v5, Landroidx/mediarouter/media/a0;

    invoke-direct/range {v5 .. v10}, Landroidx/mediarouter/media/a0;-><init>(Landroidx/mediarouter/media/w$d$d;IIILjava/lang/String;)V

    iput-object v5, v6, Landroidx/mediarouter/media/w$d$d;->b:Landroidx/mediarouter/media/a0;

    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat;->a:Landroid/support/v4/media/session/MediaSessionCompat$c;

    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat$c;->a:Landroid/media/session/MediaSession;

    invoke-virtual {v5}, Landroidx/media/p;->a()Landroid/media/VolumeProvider;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setPlaybackToRemote(Landroid/media/VolumeProvider;)V

    return-void

    :cond_80
    :goto_80
    invoke-virtual {v6}, Landroidx/mediarouter/media/w$d$d;->a()V

    return-void

    :cond_84
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "There is no default route.  The media router has not yet been fully initialized."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8c
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/w$d$g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v3

    :cond_96
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->A:Landroidx/mediarouter/media/w$d$d;

    if-eqz v0, :cond_9d

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$d$d;->a()V

    :cond_9d
    return-void
.end method

.method public final l(Landroidx/mediarouter/media/w$f;Landroidx/mediarouter/media/r;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v1, Landroidx/mediarouter/media/w$f;->d:Landroidx/mediarouter/media/r;

    iget-object v4, v1, Landroidx/mediarouter/media/w$f;->b:Ljava/util/ArrayList;

    if-eq v3, v2, :cond_1bd

    iput-object v2, v1, Landroidx/mediarouter/media/w$f;->d:Landroidx/mediarouter/media/r;

    iget-object v3, v0, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    const-string v5, "MediaRouter"

    iget-object v6, v0, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    if-eqz v2, :cond_3a

    iget-object v9, v2, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_1f
    if-ge v11, v10, :cond_3e

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/mediarouter/media/n;

    if-eqz v12, :cond_33

    invoke-virtual {v12}, Landroidx/mediarouter/media/n;->i()Z

    move-result v12

    if-nez v12, :cond_30

    goto :goto_33

    :cond_30
    add-int/lit8 v11, v11, 0x1

    goto :goto_1f

    :cond_33
    :goto_33
    iget-object v10, v0, Landroidx/mediarouter/media/w$d;->l:Landroidx/mediarouter/media/v0$d;

    iget-object v10, v10, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    if-ne v2, v10, :cond_3a

    goto :goto_3e

    :cond_3a
    const/16 v16, 0x1

    goto/16 :goto_166

    :cond_3e
    :goto_3e
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_4e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_116

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/mediarouter/media/n;

    if-eqz v13, :cond_62

    invoke-virtual {v13}, Landroidx/mediarouter/media/n;->i()Z

    move-result v15

    if-nez v15, :cond_66

    :cond_62
    const/16 v16, 0x1

    goto/16 :goto_103

    :cond_66
    invoke-virtual {v13}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    const/16 v16, 0x1

    :goto_71
    if-ge v8, v7, :cond_87

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v14, v17

    check-cast v14, Landroidx/mediarouter/media/w$g;

    iget-object v14, v14, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_84

    goto :goto_88

    :cond_84
    add-int/lit8 v8, v8, 0x1

    goto :goto_71

    :cond_87
    const/4 v8, -0x1

    :goto_88
    if-gez v8, :cond_bf

    invoke-virtual {v0, v1, v15}, Landroidx/mediarouter/media/w$d;->b(Landroidx/mediarouter/media/w$f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Landroidx/mediarouter/media/w$g;

    invoke-direct {v8, v1, v15, v7}, Landroidx/mediarouter/media/w$g;-><init>(Landroidx/mediarouter/media/w$f;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v7, v11, 0x1

    invoke-virtual {v4, v11, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v13}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-lez v11, :cond_ae

    new-instance v11, Ls0/c;

    invoke-direct {v11, v8, v13}, Ls0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_bd

    :cond_ae
    invoke-virtual {v8, v13}, Landroidx/mediarouter/media/w$g;->h(Landroidx/mediarouter/media/n;)I

    sget-boolean v11, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v11, :cond_b8

    invoke-virtual {v8}, Landroidx/mediarouter/media/w$g;->toString()Ljava/lang/String;

    :cond_b8
    const/16 v11, 0x101

    invoke-virtual {v6, v11, v8}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    :goto_bd
    move v11, v7

    goto :goto_4e

    :cond_bf
    if-ge v8, v11, :cond_d4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Ignoring route descriptor with duplicate id: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4e

    :cond_d4
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/mediarouter/media/w$g;

    add-int/lit8 v14, v11, 0x1

    invoke-static {v4, v8, v11}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    invoke-virtual {v13}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_f2

    new-instance v8, Ls0/c;

    invoke-direct {v8, v7, v13}, Ls0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_100

    :cond_f2
    invoke-virtual {v0, v7, v13}, Landroidx/mediarouter/media/w$d;->m(Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/n;)I

    move-result v8

    if-eqz v8, :cond_100

    iget-object v8, v0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-ne v7, v8, :cond_100

    move v11, v14

    const/4 v12, 0x1

    goto/16 :goto_4e

    :cond_100
    :goto_100
    move v11, v14

    goto/16 :goto_4e

    :goto_103
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Ignoring invalid system route descriptor: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_4e

    :cond_116
    const/16 v16, 0x1

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x0

    :goto_11d
    if-ge v7, v5, :cond_13f

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Ls0/c;

    iget-object v9, v8, Ls0/c;->a:Ljava/lang/Object;

    check-cast v9, Landroidx/mediarouter/media/w$g;

    iget-object v8, v8, Ls0/c;->b:Ljava/lang/Object;

    check-cast v8, Landroidx/mediarouter/media/n;

    invoke-virtual {v9, v8}, Landroidx/mediarouter/media/w$g;->h(Landroidx/mediarouter/media/n;)I

    sget-boolean v8, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v8, :cond_139

    invoke-virtual {v9}, Landroidx/mediarouter/media/w$g;->toString()Ljava/lang/String;

    :cond_139
    const/16 v8, 0x101

    invoke-virtual {v6, v8, v9}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    goto :goto_11d

    :cond_13f
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v7, v12

    const/4 v5, 0x0

    :cond_145
    :goto_145
    if-ge v5, v2, :cond_163

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v5, v5, 0x1

    check-cast v8, Ls0/c;

    iget-object v9, v8, Ls0/c;->a:Ljava/lang/Object;

    check-cast v9, Landroidx/mediarouter/media/w$g;

    iget-object v8, v8, Ls0/c;->b:Ljava/lang/Object;

    check-cast v8, Landroidx/mediarouter/media/n;

    invoke-virtual {v0, v9, v8}, Landroidx/mediarouter/media/w$d;->m(Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/n;)I

    move-result v8

    if-eqz v8, :cond_145

    iget-object v8, v0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-ne v9, v8, :cond_145

    const/4 v7, 0x1

    goto :goto_145

    :cond_163
    move v2, v7

    move v7, v11

    goto :goto_179

    :goto_166
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Ignoring invalid provider descriptor: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    const/4 v7, 0x0

    :goto_179
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    :goto_17f
    if-lt v5, v7, :cond_191

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/mediarouter/media/w$g;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroidx/mediarouter/media/w$g;->h(Landroidx/mediarouter/media/n;)I

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, -0x1

    goto :goto_17f

    :cond_191
    invoke-virtual {v0, v2}, Landroidx/mediarouter/media/w$d;->n(Z)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_19a
    if-lt v2, v7, :cond_1b1

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w$g;

    sget-boolean v5, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v5, :cond_1a9

    invoke-static {v3}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_1a9
    const/16 v5, 0x102

    invoke-virtual {v6, v5, v3}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_19a

    :cond_1b1
    sget-boolean v2, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v2, :cond_1b8

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$f;->toString()Ljava/lang/String;

    :cond_1b8
    const/16 v2, 0x203

    invoke-virtual {v6, v2, v1}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    :cond_1bd
    return-void
.end method

.method public final m(Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/n;)I
    .registers 5

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/w$g;->h(Landroidx/mediarouter/media/n;)I

    move-result p2

    if-eqz p2, :cond_38

    and-int/lit8 v0, p2, 0x1

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    if-eqz v0, :cond_18

    sget-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->toString()Ljava/lang/String;

    :cond_13
    const/16 v0, 0x103

    invoke-virtual {v1, v0, p1}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    :cond_18
    and-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_28

    sget-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v0, :cond_23

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->toString()Ljava/lang/String;

    :cond_23
    const/16 v0, 0x104

    invoke-virtual {v1, v0, p1}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    :cond_28
    and-int/lit8 v0, p2, 0x4

    if-eqz v0, :cond_38

    sget-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v0, :cond_33

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->toString()Ljava/lang/String;

    :cond_33
    const/16 v0, 0x105

    invoke-virtual {v1, v0, p1}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    :cond_38
    return p2
.end method

.method public final n(Z)V
    .registers 12

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    const/4 v1, 0x0

    const-string v2, "MediaRouter"

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$g;->e()Z

    move-result v0

    if-nez v0, :cond_22

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Clearing the default route because it is no longer selectable: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v1, p0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    :cond_22
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    iget-object v3, p0, Landroidx/mediarouter/media/w$d;->l:Landroidx/mediarouter/media/v0$d;

    const/4 v4, 0x0

    iget-object v5, p0, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    if-nez v0, :cond_6b

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6b

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v6, 0x0

    :cond_36
    if-ge v6, v0, :cond_6b

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v7}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v8

    if-ne v8, v3, :cond_36

    iget-object v8, v7, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    const-string v9, "DEFAULT_ROUTE"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_36

    invoke-virtual {v7}, Landroidx/mediarouter/media/w$g;->e()Z

    move-result v8

    if-eqz v8, :cond_36

    iput-object v7, p0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "Found default route: "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6b
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->p:Landroidx/mediarouter/media/w$g;

    if-eqz v0, :cond_8a

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$g;->e()Z

    move-result v0

    if-nez v0, :cond_8a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "Clearing the bluetooth route because it is no longer selectable: "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Landroidx/mediarouter/media/w$d;->p:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v1, p0, Landroidx/mediarouter/media/w$d;->p:Landroidx/mediarouter/media/w$g;

    :cond_8a
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->p:Landroidx/mediarouter/media/w$g;

    if-nez v0, :cond_d4

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d4

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_99
    if-ge v1, v0, :cond_d4

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v1, v1, 0x1

    check-cast v6, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v6}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v7

    if-ne v7, v3, :cond_99

    const-string v7, "android.media.intent.category.LIVE_AUDIO"

    invoke-virtual {v6, v7}, Landroidx/mediarouter/media/w$g;->k(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_99

    const-string v7, "android.media.intent.category.LIVE_VIDEO"

    invoke-virtual {v6, v7}, Landroidx/mediarouter/media/w$g;->k(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_99

    invoke-virtual {v6}, Landroidx/mediarouter/media/w$g;->e()Z

    move-result v7

    if-eqz v7, :cond_99

    iput-object v6, p0, Landroidx/mediarouter/media/w$d;->p:Landroidx/mediarouter/media/w$g;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Found bluetooth route: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/mediarouter/media/w$d;->p:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d4
    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-eqz v0, :cond_e6

    iget-boolean v0, v0, Landroidx/mediarouter/media/w$g;->g:Z

    if-nez v0, :cond_dd

    goto :goto_e6

    :cond_dd
    if-eqz p1, :cond_e5

    invoke-virtual {p0}, Landroidx/mediarouter/media/w$d;->f()V

    invoke-virtual {p0}, Landroidx/mediarouter/media/w$d;->k()V

    :cond_e5
    return-void

    :cond_e6
    :goto_e6
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unselecting the current route because it is no longer selectable: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroidx/mediarouter/media/w$d;->c()Landroidx/mediarouter/media/w$g;

    move-result-object p1

    invoke-virtual {p0, p1, v4}, Landroidx/mediarouter/media/w$d;->i(Landroidx/mediarouter/media/w$g;I)V

    return-void
.end method

###### Class androidx.mediarouter.media.w.d.a (androidx.mediarouter.media.w$d$a)
.class public final Landroidx/mediarouter/media/w$d$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/support/v4/media/session/MediaSessionCompat$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/w$d;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w$d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/w$d$a;->a:Landroidx/mediarouter/media/w$d;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/w$d$a;->a:Landroidx/mediarouter/media/w$d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

###### Class androidx.mediarouter.media.w.d.b (androidx.mediarouter.media.w$d$b)
.class public final Landroidx/mediarouter/media/w$d$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/mediarouter/media/p$b$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/w$d;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w$d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/w$d$b;->a:Landroidx/mediarouter/media/w$d;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V
    .registers 11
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

    iget-object v0, p0, Landroidx/mediarouter/media/w$d$b;->a:Landroidx/mediarouter/media/w$d;

    iget-object v1, v0, Landroidx/mediarouter/media/w$d;->t:Landroidx/mediarouter/media/p$b;

    if-ne p1, v1, :cond_32

    if-eqz p2, :cond_32

    iget-object p1, v0, Landroidx/mediarouter/media/w$d;->s:Landroidx/mediarouter/media/w$g;

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    invoke-virtual {p2}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroidx/mediarouter/media/w$d;->b(Landroidx/mediarouter/media/w$f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    new-instance v2, Landroidx/mediarouter/media/w$g;

    invoke-direct {v2, p1, v1, v3}, Landroidx/mediarouter/media/w$g;-><init>(Landroidx/mediarouter/media/w$f;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Landroidx/mediarouter/media/w$g;->h(Landroidx/mediarouter/media/n;)I

    iget-object p1, v0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-ne p1, v2, :cond_22

    goto :goto_43

    :cond_22
    iget-object v3, v0, Landroidx/mediarouter/media/w$d;->t:Landroidx/mediarouter/media/p$b;

    const/4 v4, 0x3

    iget-object v5, v0, Landroidx/mediarouter/media/w$d;->s:Landroidx/mediarouter/media/w$g;

    move-object v1, v0

    move-object v6, p3

    invoke-virtual/range {v0 .. v6}, Landroidx/mediarouter/media/w$d;->g(Landroidx/mediarouter/media/w$d;Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/p$e;ILandroidx/mediarouter/media/w$g;Ljava/util/Collection;)V

    const/4 p1, 0x0

    iput-object p1, v0, Landroidx/mediarouter/media/w$d;->s:Landroidx/mediarouter/media/w$g;

    iput-object p1, v0, Landroidx/mediarouter/media/w$d;->t:Landroidx/mediarouter/media/p$b;

    return-void

    :cond_32
    move-object v6, p3

    iget-object p3, v0, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    if-ne p1, p3, :cond_43

    if-eqz p2, :cond_3e

    iget-object p1, v0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0, p1, p2}, Landroidx/mediarouter/media/w$d;->m(Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/n;)I

    :cond_3e
    iget-object p1, v0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    invoke-virtual {p1, v6}, Landroidx/mediarouter/media/w$g;->l(Ljava/util/Collection;)V

    :cond_43
    :goto_43
    return-void
.end method

###### Class androidx.mediarouter.media.w.d.c (androidx.mediarouter.media.w$d$c)
.class public final Landroidx/mediarouter/media/w$d$c;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/w$b;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/ArrayList;

.field public final synthetic c:Landroidx/mediarouter/media/w$d;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w$d;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/w$d$c;->c:Landroidx/mediarouter/media/w$d;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/w$d$c;->a:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/w$d$c;->b:Ljava/util/ArrayList;

    return-void
.end method

.method public static a(Landroidx/mediarouter/media/w$b;ILjava/lang/Object;I)V
    .registers 10

    iget-object v0, p0, Landroidx/mediarouter/media/w$b;->a:Landroidx/mediarouter/media/w;

    iget-object v1, p0, Landroidx/mediarouter/media/w$b;->b:Landroidx/mediarouter/media/w$a;

    const v2, 0xff00

    and-int/2addr v2, p1

    const/16 v3, 0x100

    if-eq v2, v3, :cond_25

    const/16 p0, 0x200

    if-eq v2, p0, :cond_12

    goto/16 :goto_a2

    :cond_12
    check-cast p2, Landroidx/mediarouter/media/w$f;

    packed-switch p1, :pswitch_data_a4

    goto/16 :goto_a2

    :pswitch_19
    invoke-virtual {v1, v0}, Landroidx/mediarouter/media/w$a;->b(Landroidx/mediarouter/media/w;)V

    return-void

    :pswitch_1d
    invoke-virtual {v1, v0}, Landroidx/mediarouter/media/w$a;->c(Landroidx/mediarouter/media/w;)V

    return-void

    :pswitch_21
    invoke-virtual {v1, v0}, Landroidx/mediarouter/media/w$a;->a(Landroidx/mediarouter/media/w;)V

    return-void

    :cond_25
    const/16 v2, 0x108

    const/16 v3, 0x106

    if-eq p1, v2, :cond_32

    if-ne p1, v3, :cond_2e

    goto :goto_32

    :cond_2e
    move-object v4, p2

    check-cast v4, Landroidx/mediarouter/media/w$g;

    goto :goto_39

    :cond_32
    :goto_32
    move-object v4, p2

    check-cast v4, Ls0/c;

    iget-object v4, v4, Ls0/c;->b:Ljava/lang/Object;

    check-cast v4, Landroidx/mediarouter/media/w$g;

    :goto_39
    if-eq p1, v2, :cond_40

    if-ne p1, v3, :cond_3e

    goto :goto_40

    :cond_3e
    const/4 p2, 0x0

    goto :goto_46

    :cond_40
    :goto_40
    check-cast p2, Ls0/c;

    iget-object p2, p2, Ls0/c;->a:Ljava/lang/Object;

    check-cast p2, Landroidx/mediarouter/media/w$g;

    :goto_46
    if-eqz v4, :cond_a2

    iget v2, p0, Landroidx/mediarouter/media/w$b;->d:I

    and-int/lit8 v2, v2, 0x2

    const/4 v5, 0x1

    if-nez v2, :cond_7c

    iget-object p0, p0, Landroidx/mediarouter/media/w$b;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {v4, p0}, Landroidx/mediarouter/media/w$g;->g(Landroidx/mediarouter/media/v;)Z

    move-result p0

    if-eqz p0, :cond_58

    goto :goto_7c

    :cond_58
    sget-object p0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    const/4 v2, 0x0

    if-nez p0, :cond_5f

    :goto_5d
    const/4 p0, 0x0

    goto :goto_66

    :cond_5f
    iget-object p0, p0, Landroidx/mediarouter/media/w$d;->n:Landroidx/mediarouter/media/n0;

    if-nez p0, :cond_64

    goto :goto_5d

    :cond_64
    iget-boolean p0, p0, Landroidx/mediarouter/media/n0;->b:Z

    :goto_66
    if-eqz p0, :cond_7b

    invoke-virtual {v4}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result p0

    if-eqz p0, :cond_7b

    if-ne p1, v3, :cond_7b

    const/4 p0, 0x3

    if-ne p3, p0, :cond_7b

    if-eqz p2, :cond_7b

    invoke-virtual {p2}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result p0

    xor-int/2addr v5, p0

    goto :goto_7c

    :cond_7b
    const/4 v5, 0x0

    :cond_7c
    :goto_7c
    if-nez v5, :cond_7f

    goto :goto_a2

    :cond_7f
    packed-switch p1, :pswitch_data_ae

    goto :goto_a2

    :pswitch_83
    invoke-virtual {v1, v0, v4}, Landroidx/mediarouter/media/w$a;->h(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V

    return-void

    :pswitch_87
    invoke-virtual {v1, v0, v4, p3}, Landroidx/mediarouter/media/w$a;->j(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;I)V

    return-void

    :pswitch_8b
    invoke-virtual {v1, v0, v4}, Landroidx/mediarouter/media/w$a;->h(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V

    return-void

    :pswitch_8f
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_93
    invoke-virtual {v1, v4}, Landroidx/mediarouter/media/w$a;->k(Landroidx/mediarouter/media/w$g;)V

    return-void

    :pswitch_97
    invoke-virtual {v1, v0, v4}, Landroidx/mediarouter/media/w$a;->e(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V

    return-void

    :pswitch_9b
    invoke-virtual {v1, v0, v4}, Landroidx/mediarouter/media/w$a;->f(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V

    return-void

    :pswitch_9f
    invoke-virtual {v1, v0, v4}, Landroidx/mediarouter/media/w$a;->d(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V

    :cond_a2
    :goto_a2
    return-void

    nop

    :pswitch_data_a4
    .packed-switch 0x201
        :pswitch_21
        :pswitch_1d
        :pswitch_19
    .end packed-switch

    :pswitch_data_ae
    .packed-switch 0x101
        :pswitch_9f
        :pswitch_9b
        :pswitch_97
        :pswitch_93
        :pswitch_8f
        :pswitch_8b
        :pswitch_87
        :pswitch_83
    .end packed-switch
.end method


# virtual methods
.method public final b(ILjava/lang/Object;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)V
    .registers 12

    iget-object v0, p0, Landroidx/mediarouter/media/w$d$c;->a:Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/mediarouter/media/w$d$c;->c:Landroidx/mediarouter/media/w$d;

    iget-object v2, v1, Landroidx/mediarouter/media/w$d;->d:Ljava/util/ArrayList;

    iget-object v3, v1, Landroidx/mediarouter/media/w$d;->l:Landroidx/mediarouter/media/v0$d;

    iget v4, p1, Landroid/os/Message;->what:I

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget p1, p1, Landroid/os/Message;->arg1:I

    const/16 v6, 0x103

    if-ne v4, v6, :cond_27

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$d;->e()Landroidx/mediarouter/media/w$g;

    move-result-object v6

    iget-object v6, v6, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    move-object v7, v5

    check-cast v7, Landroidx/mediarouter/media/w$g;

    iget-object v7, v7, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_27

    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroidx/mediarouter/media/w$d;->n(Z)V

    :cond_27
    const/16 v6, 0x106

    const/4 v7, 0x0

    iget-object v8, p0, Landroidx/mediarouter/media/w$d$c;->b:Ljava/util/ArrayList;

    if-eq v4, v6, :cond_73

    const/16 v1, 0x108

    if-eq v4, v1, :cond_62

    packed-switch v4, :pswitch_data_da

    goto :goto_9d

    :pswitch_36
    move-object v1, v5

    check-cast v1, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v6

    if-eq v6, v3, :cond_9d

    invoke-virtual {v3, v1}, Landroidx/mediarouter/media/v0$b;->m(Landroidx/mediarouter/media/w$g;)I

    move-result v1

    if-ltz v1, :cond_9d

    iget-object v6, v3, Landroidx/mediarouter/media/v0$b;->r:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/v0$b$c;

    invoke-virtual {v3, v1}, Landroidx/mediarouter/media/v0$b;->x(Landroidx/mediarouter/media/v0$b$c;)V

    goto :goto_9d

    :pswitch_54
    move-object v1, v5

    check-cast v1, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v3, v1}, Landroidx/mediarouter/media/v0$b;->r(Landroidx/mediarouter/media/w$g;)V

    goto :goto_9d

    :pswitch_5b
    move-object v1, v5

    check-cast v1, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v3, v1}, Landroidx/mediarouter/media/v0$b;->q(Landroidx/mediarouter/media/w$g;)V

    goto :goto_9d

    :cond_62
    move-object v1, v5

    check-cast v1, Ls0/c;

    iget-object v1, v1, Ls0/c;->b:Ljava/lang/Object;

    check-cast v1, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v1}, Landroidx/mediarouter/media/v0$b;->q(Landroidx/mediarouter/media/w$g;)V

    invoke-virtual {v3, v1}, Landroidx/mediarouter/media/v0$b;->s(Landroidx/mediarouter/media/w$g;)V

    goto :goto_9d

    :cond_73
    move-object v6, v5

    check-cast v6, Ls0/c;

    iget-object v6, v6, Ls0/c;->b:Ljava/lang/Object;

    check-cast v6, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v3, v6}, Landroidx/mediarouter/media/v0$b;->s(Landroidx/mediarouter/media/w$g;)V

    iget-object v1, v1, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    if-eqz v1, :cond_9d

    invoke-virtual {v6}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v1

    if-eqz v1, :cond_9d

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v6, 0x0

    :goto_8c
    if-ge v6, v1, :cond_9a

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v6, v6, 0x1

    check-cast v9, Landroidx/mediarouter/media/w$g;

    invoke-virtual {v3, v9}, Landroidx/mediarouter/media/v0$b;->r(Landroidx/mediarouter/media/w$g;)V

    goto :goto_8c

    :cond_9a
    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V

    :cond_9d
    :goto_9d
    :try_start_9d
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_a1
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_bf

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w;

    if-nez v3, :cond_b9

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_a1

    :catchall_b7
    move-exception p1

    goto :goto_d5

    :cond_b9
    iget-object v3, v3, Landroidx/mediarouter/media/w;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_a1

    :cond_bf
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_c3
    if-ge v7, v1, :cond_d1

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/w$b;

    invoke-static {v2, v4, v5, p1}, Landroidx/mediarouter/media/w$d$c;->a(Landroidx/mediarouter/media/w$b;ILjava/lang/Object;I)V
    :try_end_ce
    .catchall {:try_start_9d .. :try_end_ce} :catchall_b7

    add-int/lit8 v7, v7, 0x1

    goto :goto_c3

    :cond_d1
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void

    :goto_d5
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    throw p1

    nop

    :pswitch_data_da
    .packed-switch 0x101
        :pswitch_5b
        :pswitch_54
        :pswitch_36
    .end packed-switch
.end method

###### Class androidx.mediarouter.media.w.d.C0034d (androidx.mediarouter.media.w$d$d)
.class public final Landroidx/mediarouter/media/w$d$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public final a:Landroid/support/v4/media/session/MediaSessionCompat;

.field public b:Landroidx/mediarouter/media/a0;

.field public final synthetic c:Landroidx/mediarouter/media/w$d;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w$d;Landroid/support/v4/media/session/MediaSessionCompat;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/w$d$d;->c:Landroidx/mediarouter/media/w$d;

    iput-object p2, p0, Landroidx/mediarouter/media/w$d$d;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/w$d$d;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz v0, :cond_23

    iget-object v1, p0, Landroidx/mediarouter/media/w$d$d;->c:Landroidx/mediarouter/media/w$d;

    iget-object v1, v1, Landroidx/mediarouter/media/w$d;->i:Landroidx/mediarouter/media/u0;

    iget v1, v1, Landroidx/mediarouter/media/u0;->d:I

    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat;->a:Landroid/support/v4/media/session/MediaSessionCompat$c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {v2, v1}, Landroid/media/AudioAttributes$Builder;->setLegacyStreamType(I)Landroid/media/AudioAttributes$Builder;

    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat$c;->a:Landroid/media/session/MediaSession;

    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setPlaybackToLocal(Landroid/media/AudioAttributes;)V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/mediarouter/media/w$d$d;->b:Landroidx/mediarouter/media/a0;

    :cond_23
    return-void
.end method

###### Class androidx.mediarouter.media.w.d.e (androidx.mediarouter.media.w$d$e)
.class public final Landroidx/mediarouter/media/w$d$e;
.super Landroidx/mediarouter/media/e$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/w$d;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w$d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/w$d$e;->a:Landroidx/mediarouter/media/w$d;

    return-void
.end method

###### Class androidx.mediarouter.media.w.d.f (androidx.mediarouter.media.w$d$f)
.class public final Landroidx/mediarouter/media/w$d$f;
.super Landroidx/mediarouter/media/p$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/w$d;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w$d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/w$d$f;->a:Landroidx/mediarouter/media/w$d;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/p;Landroidx/mediarouter/media/r;)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/w$d$f;->a:Landroidx/mediarouter/media/w$d;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/w$d;->d(Landroidx/mediarouter/media/p;)Landroidx/mediarouter/media/w$f;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {v0, p1, p2}, Landroidx/mediarouter/media/w$d;->l(Landroidx/mediarouter/media/w$f;Landroidx/mediarouter/media/r;)V

    :cond_b
    return-void
.end method

###### Class androidx.mediarouter.media.w.d.g (androidx.mediarouter.media.w$d$g)
.class public final Landroidx/mediarouter/media/w$d$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "g"
.end annotation

###### Class androidx.mediarouter.media.d0 (androidx.mediarouter.media.d0)
.class public final synthetic Landroidx/mediarouter/media/d0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/w$d$c;


# direct methods
.method public synthetic constructor <init>(Landroidx/mediarouter/media/w$d$c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/d0;->a:Landroidx/mediarouter/media/w$d$c;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/d0;->a:Landroidx/mediarouter/media/w$d$c;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.google.android.gms.internal.cast.c (com.google.android.gms.internal.cast.c)
.class public final synthetic Lcom/google/android/gms/internal/cast/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/internal/cast/d;

.field public final synthetic b:Landroidx/mediarouter/media/w$g;

.field public final synthetic c:Landroidx/mediarouter/media/w$g;

.field public final synthetic d:Lcom/google/android/gms/internal/cast/l5;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/internal/cast/d;Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/w$g;Lcom/google/android/gms/internal/cast/l5;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/c;->a:Lcom/google/android/gms/internal/cast/d;

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/c;->b:Landroidx/mediarouter/media/w$g;

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/c;->c:Landroidx/mediarouter/media/w$g;

    iput-object p4, p0, Lcom/google/android/gms/internal/cast/c;->d:Lcom/google/android/gms/internal/cast/l5;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 25

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/google/android/gms/internal/cast/c;->a:Lcom/google/android/gms/internal/cast/d;

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/d;->a:Lcom/google/android/gms/internal/cast/i;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcom/google/android/gms/internal/cast/i;->f:Lo7/b;

    new-instance v3, Ljava/util/HashSet;

    iget-object v4, v2, Lcom/google/android/gms/internal/cast/i;->a:Ljava/util/HashSet;

    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    iget-object v4, v1, Lcom/google/android/gms/internal/cast/c;->d:Lcom/google/android/gms/internal/cast/l5;

    const/4 v5, 0x0

    if-eqz v3, :cond_26

    const-string v2, "No need to prepare transfer without any callback"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/l5;->h()Z

    return-void

    :cond_26
    iget-object v3, v1, Lcom/google/android/gms/internal/cast/c;->b:Landroidx/mediarouter/media/w$g;

    iget v3, v3, Landroidx/mediarouter/media/w$g;->k:I

    const/4 v6, 0x1

    if-ne v3, v6, :cond_182

    iget-object v3, v1, Lcom/google/android/gms/internal/cast/c;->c:Landroidx/mediarouter/media/w$g;

    iget v3, v3, Landroidx/mediarouter/media/w$g;->k:I

    if-eqz v3, :cond_35

    goto/16 :goto_182

    :cond_35
    iget-object v3, v2, Lcom/google/android/gms/internal/cast/i;->c:Lj7/g;

    const/4 v7, 0x0

    if-nez v3, :cond_3c

    move-object v3, v7

    goto :goto_44

    :cond_3c
    invoke-virtual {v3}, Lj7/g;->c()Lj7/c;

    move-result-object v3

    if-eqz v3, :cond_44

    iput-object v2, v3, Lj7/c;->l:Lcom/google/android/gms/internal/cast/i;

    :cond_44
    :goto_44
    if-nez v3, :cond_51

    const-string v2, "No need to prepare transfer when there is no Cast session"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/l5;->h()Z

    return-void

    :cond_51
    invoke-virtual {v3}, Lj7/c;->i()Lk7/d;

    move-result-object v3

    if-eqz v3, :cond_16a

    invoke-virtual {v3}, Lk7/d;->j()Z

    move-result v8

    if-nez v8, :cond_5f

    goto/16 :goto_16a

    :cond_5f
    const-string v8, "Prepare route transfer for changing endpoint"

    new-array v9, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v8, v9}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object v7, v2, Lcom/google/android/gms/internal/cast/i;->e:Lcom/google/android/gms/cast/SessionState;

    iput v6, v2, Lcom/google/android/gms/internal/cast/i;->b:I

    iput-object v4, v2, Lcom/google/android/gms/internal/cast/i;->d:Lcom/google/android/gms/internal/cast/l5;

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v3}, Lk7/d;->A()Z

    move-result v0

    if-eqz v0, :cond_148

    invoke-virtual {v3}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    const-wide/32 v8, 0x40000

    invoke-virtual {v0, v8, v9}, Lcom/google/android/gms/cast/MediaStatus;->h(J)Z

    move-result v0

    if-eqz v0, :cond_ee

    iget-object v3, v3, Lk7/d;->c:Lo7/n;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3}, Lo7/s;->b()J

    move-result-wide v7

    :try_start_95
    const-string v0, "requestId"

    invoke-virtual {v4, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "type"

    const-string v9, "STORE_SESSION"

    invoke-virtual {v4, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "assistant_supported"

    invoke-virtual {v0, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v9, "display_supported"

    invoke-virtual {v0, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v6, "is_group"

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v6, "targetDeviceCapabilities"

    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_ba
    .catch Lorg/json/JSONException; {:try_start_95 .. :try_end_ba} :catch_bb

    goto :goto_cb

    :catch_bb
    move-exception v0

    iget-object v6, v3, Lo7/s;->a:Lo7/b;

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v9, v6, Lo7/b;->a:Ljava/lang/String;

    const-string v10, "store session failed to create JSON message"

    invoke-virtual {v6, v10, v5}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_cb
    :try_start_cb
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v7, v8, v0}, Lo7/s;->c(JLjava/lang/String;)V
    :try_end_d2
    .catch Ljava/lang/IllegalStateException; {:try_start_cb .. :try_end_d2} :catch_e8

    iget-object v0, v3, Lo7/n;->y:Lo7/q;

    new-instance v4, Lcom/google/android/gms/internal/cast/m;

    invoke-direct {v4, v3}, Lcom/google/android/gms/internal/cast/m;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v7, v8, v4}, Lo7/q;->a(JLo7/o;)V

    new-instance v0, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    iput-object v0, v3, Lo7/n;->z:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    goto :goto_151

    :catch_e8
    move-exception v0

    invoke-static {v0}, Lcom/google/android/gms/tasks/Tasks;->forException(Ljava/lang/Exception;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    goto :goto_151

    :cond_ee
    new-instance v0, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    invoke-virtual {v3}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v9

    invoke-virtual {v3}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v4

    if-eqz v9, :cond_140

    if-nez v4, :cond_100

    goto :goto_140

    :cond_100
    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3}, Lk7/d;->d()J

    move-result-wide v12

    iget-object v10, v4, Lcom/google/android/gms/cast/MediaStatus;->v:Lcom/google/android/gms/cast/MediaQueueData;

    iget-wide v14, v4, Lcom/google/android/gms/cast/MediaStatus;->d:D

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    invoke-static {v14, v15, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-gtz v3, :cond_138

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    invoke-static {v14, v15, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-ltz v3, :cond_138

    iget-object v3, v4, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    iget-object v4, v4, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    new-instance v8, Lcom/google/android/gms/cast/MediaLoadRequestData;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    invoke-direct/range {v8 .. v23}, Lcom/google/android/gms/cast/MediaLoadRequestData;-><init>(Lcom/google/android/gms/cast/MediaInfo;Lcom/google/android/gms/cast/MediaQueueData;Ljava/lang/Boolean;JD[JLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    new-instance v3, Lcom/google/android/gms/cast/SessionState;

    invoke-direct {v3, v8, v7}, Lcom/google/android/gms/cast/SessionState;-><init>(Lcom/google/android/gms/cast/MediaLoadRequestData;Lorg/json/JSONObject;)V

    move-object v7, v3

    goto :goto_140

    :cond_138
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "playbackRate must be between PLAYBACK_RATE_MIN and PLAYBACK_RATE_MAX"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_140
    :goto_140
    invoke-virtual {v0, v7}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    goto :goto_151

    :cond_148
    new-instance v0, Lo7/l;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    invoke-static {v0}, Lcom/google/android/gms/tasks/Tasks;->forException(Ljava/lang/Exception;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    :goto_151
    new-instance v3, Lcom/google/android/gms/internal/cast/h;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v2, v3, Lcom/google/android/gms/internal/cast/h;->a:Ljava/lang/Object;

    invoke-virtual {v0, v3}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v3, Landroidx/appcompat/app/m;

    invoke-direct {v3, v2}, Landroidx/appcompat/app/m;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    sget-object v0, Lcom/google/android/gms/internal/cast/c2;->Q:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    return-void

    :cond_16a
    :goto_16a
    const-string v3, "No need to prepare transfer when there is no media session"

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v5}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, v2, Lcom/google/android/gms/internal/cast/i;->c:Lj7/g;

    if-nez v0, :cond_176

    goto :goto_17e

    :cond_176
    invoke-virtual {v0}, Lj7/g;->c()Lj7/c;

    move-result-object v0

    if-eqz v0, :cond_17e

    iput-object v7, v0, Lj7/c;->l:Lcom/google/android/gms/internal/cast/i;

    :cond_17e
    :goto_17e
    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/l5;->h()Z

    return-void

    :cond_182
    :goto_182
    const-string v2, "No need to prepare transfer for non cast-to-phone case"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v4}, Lcom/google/android/gms/internal/cast/l5;->h()Z

    return-void
.end method

###### Class androidx.mediarouter.media.w.e (androidx.mediarouter.media.w$e)
.class public final Landroidx/mediarouter/media/w$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/media/p$e;

.field public final b:I

.field public final c:Landroidx/mediarouter/media/w$g;

.field public final d:Landroidx/mediarouter/media/w$g;

.field public final e:Landroidx/mediarouter/media/w$g;

.field public final f:Ljava/util/ArrayList;

.field public final g:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/mediarouter/media/w$d;",
            ">;"
        }
    .end annotation
.end field

.field public h:Lcom/google/android/gms/internal/cast/l5;

.field public i:Z

.field public j:Z


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w$d;Landroidx/mediarouter/media/w$g;Landroidx/mediarouter/media/p$e;ILandroidx/mediarouter/media/w$g;Ljava/util/Collection;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/mediarouter/media/w$d;",
            "Landroidx/mediarouter/media/w$g;",
            "Landroidx/mediarouter/media/p$e;",
            "I",
            "Landroidx/mediarouter/media/w$g;",
            "Ljava/util/Collection<",
            "Landroidx/mediarouter/media/p$b$b;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/mediarouter/media/w$e;->h:Lcom/google/android/gms/internal/cast/l5;

    const/4 v1, 0x0

    iput-boolean v1, p0, Landroidx/mediarouter/media/w$e;->i:Z

    iput-boolean v1, p0, Landroidx/mediarouter/media/w$e;->j:Z

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Landroidx/mediarouter/media/w$e;->g:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Landroidx/mediarouter/media/w$e;->d:Landroidx/mediarouter/media/w$g;

    iput-object p3, p0, Landroidx/mediarouter/media/w$e;->a:Landroidx/mediarouter/media/p$e;

    iput p4, p0, Landroidx/mediarouter/media/w$e;->b:I

    iget-object p2, p1, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    iput-object p2, p0, Landroidx/mediarouter/media/w$e;->c:Landroidx/mediarouter/media/w$g;

    iput-object p5, p0, Landroidx/mediarouter/media/w$e;->e:Landroidx/mediarouter/media/w$g;

    if-nez p6, :cond_21

    goto :goto_26

    :cond_21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_26
    iput-object v0, p0, Landroidx/mediarouter/media/w$e;->f:Ljava/util/ArrayList;

    iget-object p1, p1, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    new-instance p2, Landroidx/mediarouter/media/b0;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Landroidx/mediarouter/media/b0;-><init>(Ljava/lang/Object;I)V

    const-wide/16 p3, 0x3a98

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-boolean v0, p0, Landroidx/mediarouter/media/w$e;->i:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Landroidx/mediarouter/media/w$e;->j:Z

    if-eqz v0, :cond_9

    goto :goto_17

    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/mediarouter/media/w$e;->j:Z

    iget-object v0, p0, Landroidx/mediarouter/media/w$e;->a:Landroidx/mediarouter/media/p$e;

    if-eqz v0, :cond_17

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/p$e;->i(I)V

    invoke-virtual {v0}, Landroidx/mediarouter/media/p$e;->e()V

    :cond_17
    :goto_17
    return-void
.end method

.method public final b()V
    .registers 9

    iget-object v0, p0, Landroidx/mediarouter/media/w$e;->c:Landroidx/mediarouter/media/w$g;

    iget v1, p0, Landroidx/mediarouter/media/w$e;->b:I

    iget-object v2, p0, Landroidx/mediarouter/media/w$e;->g:Ljava/lang/ref/WeakReference;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-boolean v3, p0, Landroidx/mediarouter/media/w$e;->i:Z

    if-nez v3, :cond_cf

    iget-boolean v3, p0, Landroidx/mediarouter/media/w$e;->j:Z

    if-eqz v3, :cond_13

    goto/16 :goto_cf

    :cond_13
    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w$d;

    if-eqz v3, :cond_cc

    iget-object v4, v3, Landroidx/mediarouter/media/w$d;->z:Landroidx/mediarouter/media/w$e;

    if-ne v4, p0, :cond_cc

    iget-object v4, p0, Landroidx/mediarouter/media/w$e;->h:Lcom/google/android/gms/internal/cast/l5;

    if-eqz v4, :cond_2b

    iget-object v4, v4, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    instance-of v4, v4, Lcom/google/android/gms/internal/cast/y4;

    if-eqz v4, :cond_2b

    goto/16 :goto_cc

    :cond_2b
    const/4 v4, 0x1

    iput-boolean v4, p0, Landroidx/mediarouter/media/w$e;->i:Z

    const/4 v4, 0x0

    iput-object v4, v3, Landroidx/mediarouter/media/w$d;->z:Landroidx/mediarouter/media/w$e;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w$d;

    if-eqz v3, :cond_7f

    iget-object v5, v3, Landroidx/mediarouter/media/w$d;->u:Ljava/util/HashMap;

    iget-object v6, v3, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-eq v6, v0, :cond_40

    goto :goto_7f

    :cond_40
    iget-object v6, v3, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    const/16 v7, 0x107

    invoke-virtual {v6, v7, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    iput v1, v6, Landroid/os/Message;->arg1:I

    invoke-virtual {v6}, Landroid/os/Message;->sendToTarget()V

    iget-object v6, v3, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    if-eqz v6, :cond_59

    invoke-virtual {v6, v1}, Landroidx/mediarouter/media/p$e;->i(I)V

    iget-object v6, v3, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    invoke-virtual {v6}, Landroidx/mediarouter/media/p$e;->e()V

    :cond_59
    invoke-virtual {v5}, Ljava/util/HashMap;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7d

    invoke-virtual {v5}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_67
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/mediarouter/media/p$e;

    invoke-virtual {v7, v1}, Landroidx/mediarouter/media/p$e;->i(I)V

    invoke-virtual {v7}, Landroidx/mediarouter/media/p$e;->e()V

    goto :goto_67

    :cond_7a
    invoke-virtual {v5}, Ljava/util/HashMap;->clear()V

    :cond_7d
    iput-object v4, v3, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    :cond_7f
    :goto_7f
    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/w$d;

    if-nez v2, :cond_88

    goto :goto_cf

    :cond_88
    iget-object v3, v2, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    iget-object v4, p0, Landroidx/mediarouter/media/w$e;->d:Landroidx/mediarouter/media/w$g;

    iput-object v4, v2, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    iget-object v5, p0, Landroidx/mediarouter/media/w$e;->a:Landroidx/mediarouter/media/p$e;

    iput-object v5, v2, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    iget-object v5, p0, Landroidx/mediarouter/media/w$e;->e:Landroidx/mediarouter/media/w$g;

    if-nez v5, :cond_a7

    new-instance v5, Ls0/c;

    invoke-direct {v5, v0, v4}, Ls0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v0, 0x106

    invoke-virtual {v3, v0, v5}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iput v1, v0, Landroid/os/Message;->arg1:I

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_b7

    :cond_a7
    new-instance v0, Ls0/c;

    invoke-direct {v0, v5, v4}, Ls0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0x108

    invoke-virtual {v3, v4, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iput v1, v0, Landroid/os/Message;->arg1:I

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :goto_b7
    iget-object v0, v2, Landroidx/mediarouter/media/w$d;->u:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$d;->f()V

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$d;->k()V

    iget-object v0, p0, Landroidx/mediarouter/media/w$e;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_cf

    iget-object v1, v2, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v1, v0}, Landroidx/mediarouter/media/w$g;->l(Ljava/util/Collection;)V

    return-void

    :cond_cc
    :goto_cc
    invoke-virtual {p0}, Landroidx/mediarouter/media/w$e;->a()V

    :cond_cf
    :goto_cf
    return-void
.end method

###### Class androidx.mediarouter.media.w.f (androidx.mediarouter.media.w$f)
.class public final Landroidx/mediarouter/media/w$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/media/p;

.field public final b:Ljava/util/ArrayList;

.field public final c:Landroidx/mediarouter/media/p$d;

.field public d:Landroidx/mediarouter/media/r;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/p;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$f;->b:Ljava/util/ArrayList;

    iput-object p1, p0, Landroidx/mediarouter/media/w$f;->a:Landroidx/mediarouter/media/p;

    iget-object p1, p1, Landroidx/mediarouter/media/p;->b:Landroidx/mediarouter/media/p$d;

    iput-object p1, p0, Landroidx/mediarouter/media/w$f;->c:Landroidx/mediarouter/media/p$d;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Landroidx/mediarouter/media/w$g;
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/media/w$f;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_21

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w$g;

    iget-object v3, v3, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$g;

    return-object p1

    :cond_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_21
    const/4 p1, 0x0

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MediaRouter.RouteProviderInfo{ packageName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/mediarouter/media/w$f;->c:Landroidx/mediarouter/media/p$d;

    iget-object v1, v1, Landroidx/mediarouter/media/p$d;->a:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class androidx.mediarouter.media.w.g (androidx.mediarouter.media.w$g)
.class public final Landroidx/mediarouter/media/w$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/mediarouter/media/w$g$a;
    }
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/media/w$f;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Landroid/net/Uri;

.field public g:Z

.field public h:I

.field public i:Z

.field public final j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/content/IntentFilter;",
            ">;"
        }
    .end annotation
.end field

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:Landroid/os/Bundle;

.field public s:Landroid/content/IntentSender;

.field public t:Landroidx/mediarouter/media/n;

.field public u:Ljava/util/ArrayList;

.field public v:Lv/a;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w$f;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$g;->j:Ljava/util/ArrayList;

    const/4 v0, -0x1

    iput v0, p0, Landroidx/mediarouter/media/w$g;->q:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    iput-object p1, p0, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    iput-object p2, p0, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    iput-object p3, p0, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/w$g;)Landroidx/mediarouter/media/w$g$a;
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->v:Lv/a;

    if-eqz v0, :cond_1c

    iget-object v1, p1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lv/g;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    new-instance v0, Landroidx/mediarouter/media/w$g$a;

    iget-object v1, p0, Landroidx/mediarouter/media/w$g;->v:Lv/a;

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/p$b$b;

    invoke-direct {v0, p1}, Landroidx/mediarouter/media/w$g$a;-><init>(Landroidx/mediarouter/media/p$b$b;)V

    return-object v0

    :cond_1c
    const/4 p1, 0x0

    return-object p1
.end method

.method public final b()Landroidx/mediarouter/media/p;
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object v0, v0, Landroidx/mediarouter/media/w$f;->a:Landroidx/mediarouter/media/p;

    return-object v0
.end method

.method public final c()Z
    .registers 4

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    if-eqz v0, :cond_3a

    const/4 v1, 0x1

    if-ne v0, p0, :cond_d

    return v1

    :cond_d
    iget v0, p0, Landroidx/mediarouter/media/w$g;->m:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_13

    goto :goto_37

    :cond_13
    invoke-virtual {p0}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v0

    iget-object v0, v0, Landroidx/mediarouter/media/p;->b:Landroidx/mediarouter/media/p$d;

    iget-object v0, v0, Landroidx/mediarouter/media/p$d;->a:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_38

    const-string v0, "android.media.intent.category.LIVE_AUDIO"

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/w$g;->k(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_38

    const-string v0, "android.media.intent.category.LIVE_VIDEO"

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/w$g;->k(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_38

    :goto_37
    return v1

    :cond_38
    const/4 v0, 0x0

    return v0

    :cond_3a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "There is no default route.  The media router has not yet been fully initialized."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final d()Z
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_e

    return v1

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final e()Z
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->t:Landroidx/mediarouter/media/n;

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Landroidx/mediarouter/media/w$g;->g:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final f()Z
    .registers 2

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$d;->e()Landroidx/mediarouter/media/w$g;

    move-result-object v0

    if-ne v0, p0, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public final g(Landroidx/mediarouter/media/v;)Z
    .registers 10

    if-eqz p1, :cond_3e

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->j:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_3d

    invoke-virtual {p1}, Landroidx/mediarouter/media/v;->a()V

    iget-object v2, p1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_3d

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_1a
    if-ge v4, v3, :cond_3d

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/IntentFilter;

    if-eqz v5, :cond_3a

    const/4 v6, 0x0

    :goto_25
    if-ge v6, v2, :cond_3a

    iget-object v7, p1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Landroid/content/IntentFilter;->hasCategory(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_37

    const/4 p1, 0x1

    return p1

    :cond_37
    add-int/lit8 v6, v6, 0x1

    goto :goto_25

    :cond_3a
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_3d
    return v1

    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "selector must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final h(Landroidx/mediarouter/media/n;)I
    .registers 15

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->t:Landroidx/mediarouter/media/n;

    const/4 v1, 0x0

    if-eq v0, p1, :cond_22e

    iput-object p1, p0, Landroidx/mediarouter/media/w$g;->t:Landroidx/mediarouter/media/n;

    if-eqz p1, :cond_22e

    iget-object v0, p1, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->e()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_20

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->e()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    const/4 v2, 0x1

    goto :goto_21

    :cond_20
    const/4 v2, 0x0

    :goto_21
    iget-object v4, p0, Landroidx/mediarouter/media/w$g;->e:Ljava/lang/String;

    const-string v5, "status"

    invoke-virtual {v0, v5}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_36

    invoke-virtual {v0, v5}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroidx/mediarouter/media/w$g;->e:Ljava/lang/String;

    const/4 v2, 0x1

    :cond_36
    iget-object v4, p0, Landroidx/mediarouter/media/w$g;->f:Landroid/net/Uri;

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->c()Landroid/net/Uri;

    move-result-object v5

    invoke-static {v4, v5}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_49

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->c()Landroid/net/Uri;

    move-result-object v2

    iput-object v2, p0, Landroidx/mediarouter/media/w$g;->f:Landroid/net/Uri;

    const/4 v2, 0x1

    :cond_49
    iget-boolean v4, p0, Landroidx/mediarouter/media/w$g;->g:Z

    const-string v5, "enabled"

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eq v4, v6, :cond_5a

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Landroidx/mediarouter/media/w$g;->g:Z

    const/4 v2, 0x1

    :cond_5a
    iget v4, p0, Landroidx/mediarouter/media/w$g;->h:I

    const-string v5, "connectionState"

    invoke-virtual {v0, v5, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    if-eq v4, v6, :cond_6b

    invoke-virtual {v0, v5, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Landroidx/mediarouter/media/w$g;->h:I

    const/4 v2, 0x1

    :cond_6b
    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->a()V

    iget-object v4, p1, Landroidx/mediarouter/media/n;->c:Ljava/util/List;

    iget-object v5, p0, Landroidx/mediarouter/media/w$g;->j:Ljava/util/ArrayList;

    if-ne v5, v4, :cond_76

    goto/16 :goto_fd

    :cond_76
    if-eqz v5, :cond_f1

    if-nez v4, :cond_7c

    goto/16 :goto_f1

    :cond_7c
    invoke-virtual {v5}, Ljava/util/ArrayList;->listIterator()Ljava/util/ListIterator;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v4

    :cond_84
    :goto_84
    invoke-interface {v6}, Ljava/util/ListIterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e4

    invoke-interface {v4}, Ljava/util/ListIterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e4

    invoke-interface {v6}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/IntentFilter;

    invoke-interface {v4}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/IntentFilter;

    if-ne v7, v8, :cond_9f

    goto :goto_84

    :cond_9f
    if-eqz v7, :cond_f1

    if-nez v8, :cond_a4

    goto :goto_f1

    :cond_a4
    invoke-virtual {v7}, Landroid/content/IntentFilter;->countActions()I

    move-result v9

    invoke-virtual {v8}, Landroid/content/IntentFilter;->countActions()I

    move-result v10

    if-eq v9, v10, :cond_af

    goto :goto_f1

    :cond_af
    const/4 v10, 0x0

    :goto_b0
    if-ge v10, v9, :cond_c4

    invoke-virtual {v7, v10}, Landroid/content/IntentFilter;->getAction(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10}, Landroid/content/IntentFilter;->getAction(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c1

    goto :goto_f1

    :cond_c1
    add-int/lit8 v10, v10, 0x1

    goto :goto_b0

    :cond_c4
    invoke-virtual {v7}, Landroid/content/IntentFilter;->countCategories()I

    move-result v9

    invoke-virtual {v8}, Landroid/content/IntentFilter;->countCategories()I

    move-result v10

    if-eq v9, v10, :cond_cf

    goto :goto_f1

    :cond_cf
    const/4 v10, 0x0

    :goto_d0
    if-ge v10, v9, :cond_84

    invoke-virtual {v7, v10}, Landroid/content/IntentFilter;->getCategory(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10}, Landroid/content/IntentFilter;->getCategory(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_e1

    goto :goto_f1

    :cond_e1
    add-int/lit8 v10, v10, 0x1

    goto :goto_d0

    :cond_e4
    invoke-interface {v6}, Ljava/util/ListIterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_f1

    invoke-interface {v4}, Ljava/util/ListIterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_f1

    goto :goto_fd

    :cond_f1
    :goto_f1
    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->a()V

    iget-object v2, p1, Landroidx/mediarouter/media/n;->c:Ljava/util/List;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v2, 0x1

    :goto_fd
    iget v4, p0, Landroidx/mediarouter/media/w$g;->k:I

    const-string v5, "playbackType"

    invoke-virtual {v0, v5, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    if-eq v4, v6, :cond_10e

    invoke-virtual {v0, v5, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Landroidx/mediarouter/media/w$g;->k:I

    const/4 v2, 0x1

    :cond_10e
    iget v4, p0, Landroidx/mediarouter/media/w$g;->l:I

    const-string v5, "playbackStream"

    const/4 v6, -0x1

    invoke-virtual {v0, v5, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    if-eq v4, v7, :cond_120

    invoke-virtual {v0, v5, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Landroidx/mediarouter/media/w$g;->l:I

    const/4 v2, 0x1

    :cond_120
    iget v4, p0, Landroidx/mediarouter/media/w$g;->m:I

    const-string v5, "deviceType"

    invoke-virtual {v0, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v7

    if-eq v4, v7, :cond_131

    invoke-virtual {v0, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Landroidx/mediarouter/media/w$g;->m:I

    const/4 v2, 0x1

    :cond_131
    iget v4, p0, Landroidx/mediarouter/media/w$g;->n:I

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->g()I

    move-result v5

    const/4 v7, 0x3

    if-eq v4, v5, :cond_141

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->g()I

    move-result v2

    iput v2, p0, Landroidx/mediarouter/media/w$g;->n:I

    const/4 v2, 0x3

    :cond_141
    iget v4, p0, Landroidx/mediarouter/media/w$g;->o:I

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->f()I

    move-result v5

    if-eq v4, v5, :cond_150

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->f()I

    move-result v2

    iput v2, p0, Landroidx/mediarouter/media/w$g;->o:I

    const/4 v2, 0x3

    :cond_150
    iget v4, p0, Landroidx/mediarouter/media/w$g;->p:I

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->h()I

    move-result v5

    if-eq v4, v5, :cond_15f

    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->h()I

    move-result v2

    iput v2, p0, Landroidx/mediarouter/media/w$g;->p:I

    goto :goto_160

    :cond_15f
    move v7, v2

    :goto_160
    iget v2, p0, Landroidx/mediarouter/media/w$g;->q:I

    const-string v4, "presentationDisplayId"

    invoke-virtual {v0, v4, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-eq v2, v5, :cond_172

    invoke-virtual {v0, v4, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Landroidx/mediarouter/media/w$g;->q:I

    or-int/lit8 v7, v7, 0x5

    :cond_172
    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->r:Landroid/os/Bundle;

    const-string v4, "extras"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    invoke-static {v2, v5}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_188

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    iput-object v2, p0, Landroidx/mediarouter/media/w$g;->r:Landroid/os/Bundle;

    or-int/lit8 v7, v7, 0x1

    :cond_188
    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->s:Landroid/content/IntentSender;

    const-string v4, "settingsIntent"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/content/IntentSender;

    invoke-static {v2, v5}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1a2

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/content/IntentSender;

    iput-object v2, p0, Landroidx/mediarouter/media/w$g;->s:Landroid/content/IntentSender;

    or-int/lit8 v7, v7, 0x1

    :cond_1a2
    iget-boolean v2, p0, Landroidx/mediarouter/media/w$g;->i:Z

    const-string v4, "canDisconnect"

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eq v2, v5, :cond_1b4

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Landroidx/mediarouter/media/w$g;->i:Z

    or-int/lit8 v7, v7, 0x5

    :cond_1b4
    invoke-virtual {p1}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    iget-object v4, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-eq v2, v4, :cond_1cb

    const/4 v2, 0x1

    goto :goto_1cc

    :cond_1cb
    const/4 v2, 0x0

    :goto_1cc
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1d0
    :goto_1d0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_226

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, p0, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    iget-object v6, v6, Landroidx/mediarouter/media/w$f;->c:Landroidx/mediarouter/media/p$d;

    iget-object v6, v6, Landroidx/mediarouter/media/p$d;->a:Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    iget-object v5, v5, Landroidx/mediarouter/media/w$d;->f:Ljava/util/HashMap;

    new-instance v8, Ls0/c;

    invoke-direct {v8, v6, v4}, Ls0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v5, v5, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    :cond_201
    if-ge v8, v6, :cond_214

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Landroidx/mediarouter/media/w$g;

    iget-object v10, v9, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_201

    goto :goto_215

    :cond_214
    const/4 v9, 0x0

    :goto_215
    if-eqz v9, :cond_1d0

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v2, :cond_1d0

    iget-object v4, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d0

    const/4 v2, 0x1

    goto :goto_1d0

    :cond_226
    if-eqz v2, :cond_22d

    iput-object v0, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    or-int/lit8 p1, v7, 0x1

    return p1

    :cond_22d
    return v7

    :cond_22e
    return v1
.end method

.method public final i(I)V
    .registers 5

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget v1, p0, Landroidx/mediarouter/media/w$g;->p:I

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object v1, v0, Landroidx/mediarouter/media/w$d;->u:Ljava/util/HashMap;

    iget-object v2, v0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-ne p0, v2, :cond_1e

    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    if-eqz v0, :cond_1e

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/p$e;->g(I)V

    return-void

    :cond_1e
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/p$e;

    if-eqz v0, :cond_31

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/p$e;->g(I)V

    :cond_31
    return-void
.end method

.method public final j(I)V
    .registers 5

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    if-eqz p1, :cond_28

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v1, v0, Landroidx/mediarouter/media/w$d;->u:Ljava/util/HashMap;

    iget-object v2, v0, Landroidx/mediarouter/media/w$d;->q:Landroidx/mediarouter/media/w$g;

    if-ne p0, v2, :cond_15

    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->r:Landroidx/mediarouter/media/p$e;

    if-eqz v0, :cond_15

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/p$e;->j(I)V

    return-void

    :cond_15
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/p$e;

    if-eqz v0, :cond_28

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/p$e;->j(I)V

    :cond_28
    return-void
.end method

.method public final k(Ljava/lang/String;)Z
    .registers 7

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v1, :cond_1e

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/IntentFilter;

    invoke-virtual {v4, p1}, Landroid/content/IntentFilter;->hasCategory(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1b

    const/4 p1, 0x1

    return p1

    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_1e
    return v2
.end method

.method public final l(Ljava/util/Collection;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Landroidx/mediarouter/media/p$b$b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->v:Lv/a;

    if-nez v0, :cond_10

    new-instance v0, Lv/a;

    invoke-direct {v0}, Lv/a;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/w$g;->v:Lv/a;

    :cond_10
    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->v:Lv/a;

    invoke-virtual {v0}, Lv/g;->clear()V

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_19
    :goto_19
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/p$b$b;

    iget-object v1, v0, Landroidx/mediarouter/media/p$b$b;->a:Landroidx/mediarouter/media/n;

    invoke-virtual {v1}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    invoke-virtual {v2, v1}, Landroidx/mediarouter/media/w$f;->a(Ljava/lang/String;)Landroidx/mediarouter/media/w$g;

    move-result-object v1

    if-nez v1, :cond_34

    goto :goto_19

    :cond_34
    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->v:Lv/a;

    iget-object v3, v1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v2, v3, v0}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, v0, Landroidx/mediarouter/media/p$b$b;->b:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_43

    const/4 v2, 0x3

    if-ne v0, v2, :cond_19

    :cond_43
    iget-object v0, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_49
    sget-object p1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object p1, p1, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    const/16 v0, 0x103

    invoke-virtual {p1, v0, p0}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MediaRouter.RouteInfo{ uniqueId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", description="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->e:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", iconUri="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->f:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Landroidx/mediarouter/media/w$g;->g:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", connectionState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/mediarouter/media/w$g;->h:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", canDisconnect="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Landroidx/mediarouter/media/w$g;->i:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", playbackType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/mediarouter/media/w$g;->k:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", playbackStream="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/mediarouter/media/w$g;->l:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", deviceType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/mediarouter/media/w$g;->m:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", volumeHandling="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/mediarouter/media/w$g;->n:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", volume="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/mediarouter/media/w$g;->o:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", volumeMax="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/mediarouter/media/w$g;->p:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", presentationDisplayId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroidx/mediarouter/media/w$g;->q:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", extras="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->r:Landroid/os/Bundle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", settingsIntent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->s:Landroid/content/IntentSender;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", providerPackageName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroidx/mediarouter/media/w$g;->a:Landroidx/mediarouter/media/w$f;

    iget-object v2, v2, Landroidx/mediarouter/media/w$f;->c:Landroidx/mediarouter/media/p$d;

    iget-object v2, v2, Landroidx/mediarouter/media/p$d;->a:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result v1

    if-eqz v1, :cond_f8

    const-string v1, ", members=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_d2
    if-ge v2, v1, :cond_f3

    if-lez v2, :cond_db

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_db
    iget-object v3, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, p0, :cond_f0

    iget-object v3, p0, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/w$g;

    iget-object v3, v3, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f0
    add-int/lit8 v2, v2, 0x1

    goto :goto_d2

    :cond_f3
    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_f8
    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class androidx.mediarouter.media.w.g.a (androidx.mediarouter.media.w$g$a)
.class public final Landroidx/mediarouter/media/w$g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/media/p$b$b;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/p$b$b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/w$g$a;->a:Landroidx/mediarouter/media/p$b$b;

    return-void
.end method
