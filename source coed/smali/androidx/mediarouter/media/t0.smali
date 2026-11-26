###### Class androidx.mediarouter.media.t0 (androidx.mediarouter.media.t0)
.class public final Landroidx/mediarouter/media/t0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroidx/mediarouter/media/w$d;

.field public final c:Landroid/os/Handler;

.field public final d:Landroid/content/pm/PackageManager;

.field public final e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/q0;",
            ">;"
        }
    .end annotation
.end field

.field public f:Z

.field public final g:Landroidx/mediarouter/media/t0$a;

.field public final h:Landroidx/mediarouter/media/t0$b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/mediarouter/media/w$d;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/t0;->e:Ljava/util/ArrayList;

    new-instance v0, Landroidx/mediarouter/media/t0$a;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/t0$a;-><init>(Landroidx/mediarouter/media/t0;)V

    iput-object v0, p0, Landroidx/mediarouter/media/t0;->g:Landroidx/mediarouter/media/t0$a;

    new-instance v0, Landroidx/mediarouter/media/t0$b;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/t0$b;-><init>(Landroidx/mediarouter/media/t0;)V

    iput-object v0, p0, Landroidx/mediarouter/media/t0;->h:Landroidx/mediarouter/media/t0$b;

    iput-object p1, p0, Landroidx/mediarouter/media/t0;->a:Landroid/content/Context;

    iput-object p2, p0, Landroidx/mediarouter/media/t0;->b:Landroidx/mediarouter/media/w$d;

    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    iput-object p2, p0, Landroidx/mediarouter/media/t0;->c:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/media/t0;->d:Landroid/content/pm/PackageManager;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 15

    iget-boolean v0, p0, Landroidx/mediarouter/media/t0;->f:Z

    if-nez v0, :cond_6

    goto/16 :goto_184

    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    iget-object v3, p0, Landroidx/mediarouter/media/t0;->d:Landroid/content/pm/PackageManager;

    const/4 v4, 0x0

    if-lt v1, v2, :cond_36

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.MediaRoute2ProviderService"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v4}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Collection$-EL;->stream(Ljava/util/Collection;)Lj$/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/media/s0;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-interface {v0, v1}, Lj$/util/stream/Stream;->map(Ljava/util/function/Function;)Lj$/util/stream/Stream;

    move-result-object v0

    invoke-static {}, Lj$/util/stream/Collectors;->toList()Lj$/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Lj$/util/stream/Stream;->collect(Lj$/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    :cond_36
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.media.MediaRouteProviderService"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v4}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_46
    :goto_46
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    iget-object v5, p0, Landroidx/mediarouter/media/t0;->b:Landroidx/mediarouter/media/w$d;

    const/4 v6, 0x1

    iget-object v7, p0, Landroidx/mediarouter/media/t0;->e:Ljava/util/ArrayList;

    if-eqz v3, :cond_131

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-nez v3, :cond_5c

    goto :goto_46

    :cond_5c
    sget-object v8, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    if-nez v8, :cond_62

    const/4 v8, 0x0

    goto :goto_64

    :cond_62
    iget-boolean v8, v8, Landroidx/mediarouter/media/w$d;->b:Z

    :goto_64
    if-eqz v8, :cond_94

    if-eqz v0, :cond_94

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6f

    goto :goto_94

    :cond_6f
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_73
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_94

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/pm/ServiceInfo;

    iget-object v10, v3, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v11, v9, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_73

    iget-object v10, v3, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    iget-object v9, v9, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_73

    goto :goto_46

    :cond_94
    :goto_94
    iget-object v8, v3, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v9, v3, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_9d
    if-ge v11, v10, :cond_bf

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/mediarouter/media/q0;

    iget-object v12, v12, Landroidx/mediarouter/media/q0;->i:Landroid/content/ComponentName;

    invoke-virtual {v12}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_bc

    invoke-virtual {v12}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_bc

    goto :goto_c0

    :cond_bc
    add-int/lit8 v11, v11, 0x1

    goto :goto_9d

    :cond_bf
    const/4 v11, -0x1

    :goto_c0
    if-gez v11, :cond_f4

    new-instance v8, Landroidx/mediarouter/media/q0;

    new-instance v9, Landroid/content/ComponentName;

    iget-object v10, v3, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v9, v10, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Landroidx/mediarouter/media/t0;->a:Landroid/content/Context;

    invoke-direct {v8, v3, v9}, Landroidx/mediarouter/media/q0;-><init>(Landroid/content/Context;Landroid/content/ComponentName;)V

    new-instance v3, Landroidx/mediarouter/media/r0;

    invoke-direct {v3, p0, v8}, Landroidx/mediarouter/media/r0;-><init>(Landroidx/mediarouter/media/t0;Landroidx/mediarouter/media/q0;)V

    iput-object v3, v8, Landroidx/mediarouter/media/q0;->p:Landroidx/mediarouter/media/r0;

    iget-boolean v3, v8, Landroidx/mediarouter/media/q0;->l:Z

    if-nez v3, :cond_e9

    sget-boolean v3, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v3, :cond_e4

    invoke-virtual {v8}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_e4
    iput-boolean v6, v8, Landroidx/mediarouter/media/q0;->l:Z

    invoke-virtual {v8}, Landroidx/mediarouter/media/q0;->n()V

    :cond_e9
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {v7, v2, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v5, v8}, Landroidx/mediarouter/media/w$d;->a(Landroidx/mediarouter/media/p;)V

    :goto_f1
    move v2, v3

    goto/16 :goto_46

    :cond_f4
    if-lt v11, v2, :cond_46

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/q0;

    iget-boolean v5, v3, Landroidx/mediarouter/media/q0;->l:Z

    if-nez v5, :cond_10c

    sget-boolean v5, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v5, :cond_107

    invoke-virtual {v3}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_107
    iput-boolean v6, v3, Landroidx/mediarouter/media/q0;->l:Z

    invoke-virtual {v3}, Landroidx/mediarouter/media/q0;->n()V

    :cond_10c
    iget-object v5, v3, Landroidx/mediarouter/media/q0;->n:Landroidx/mediarouter/media/q0$a;

    if-nez v5, :cond_12b

    iget-boolean v5, v3, Landroidx/mediarouter/media/q0;->l:Z

    if-eqz v5, :cond_122

    iget-object v5, v3, Landroidx/mediarouter/media/p;->e:Landroidx/mediarouter/media/o;

    if-eqz v5, :cond_119

    goto :goto_123

    :cond_119
    iget-object v5, v3, Landroidx/mediarouter/media/q0;->k:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_122

    goto :goto_123

    :cond_122
    const/4 v6, 0x0

    :goto_123
    if-eqz v6, :cond_12b

    invoke-virtual {v3}, Landroidx/mediarouter/media/q0;->m()V

    invoke-virtual {v3}, Landroidx/mediarouter/media/q0;->j()V

    :cond_12b
    add-int/lit8 v3, v2, 0x1

    invoke-static {v7, v11, v2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    goto :goto_f1

    :cond_131
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_184

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v6

    :goto_13c
    if-lt v0, v2, :cond_184

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/q0;

    invoke-virtual {v5, v1}, Landroidx/mediarouter/media/w$d;->d(Landroidx/mediarouter/media/p;)Landroidx/mediarouter/media/w$f;

    move-result-object v3

    const/4 v6, 0x0

    if-eqz v3, :cond_16c

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iput-object v6, v1, Landroidx/mediarouter/media/p;->d:Landroidx/mediarouter/media/p$a;

    invoke-virtual {v1, v6}, Landroidx/mediarouter/media/p;->i(Landroidx/mediarouter/media/o;)V

    invoke-virtual {v5, v3, v6}, Landroidx/mediarouter/media/w$d;->l(Landroidx/mediarouter/media/w$f;Landroidx/mediarouter/media/r;)V

    sget-boolean v8, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v8, :cond_160

    invoke-virtual {v3}, Landroidx/mediarouter/media/w$f;->toString()Ljava/lang/String;

    :cond_160
    iget-object v8, v5, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    const/16 v9, 0x202

    invoke-virtual {v8, v9, v3}, Landroidx/mediarouter/media/w$d$c;->b(ILjava/lang/Object;)V

    iget-object v8, v5, Landroidx/mediarouter/media/w$d;->g:Ljava/util/ArrayList;

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_16c
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iput-object v6, v1, Landroidx/mediarouter/media/q0;->p:Landroidx/mediarouter/media/r0;

    iget-boolean v3, v1, Landroidx/mediarouter/media/q0;->l:Z

    if-eqz v3, :cond_181

    sget-boolean v3, Landroidx/mediarouter/media/q0;->q:Z

    if-eqz v3, :cond_17c

    invoke-virtual {v1}, Landroidx/mediarouter/media/q0;->toString()Ljava/lang/String;

    :cond_17c
    iput-boolean v4, v1, Landroidx/mediarouter/media/q0;->l:Z

    invoke-virtual {v1}, Landroidx/mediarouter/media/q0;->n()V

    :cond_181
    add-int/lit8 v0, v0, -0x1

    goto :goto_13c

    :cond_184
    :goto_184
    return-void
.end method

###### Class androidx.mediarouter.media.t0.a (androidx.mediarouter.media.t0$a)
.class public final Landroidx/mediarouter/media/t0$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/t0;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/t0;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/t0$a;->a:Landroidx/mediarouter/media/t0;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/media/t0$a;->a:Landroidx/mediarouter/media/t0;

    invoke-virtual {p1}, Landroidx/mediarouter/media/t0;->a()V

    return-void
.end method

###### Class androidx.mediarouter.media.t0.b (androidx.mediarouter.media.t0$b)
.class public final Landroidx/mediarouter/media/t0$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/t0;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/t0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/t0$b;->a:Landroidx/mediarouter/media/t0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/t0$b;->a:Landroidx/mediarouter/media/t0;

    invoke-virtual {v0}, Landroidx/mediarouter/media/t0;->a()V

    return-void
.end method
