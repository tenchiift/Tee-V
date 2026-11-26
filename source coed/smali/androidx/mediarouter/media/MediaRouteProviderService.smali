###### Class androidx.mediarouter.media.MediaRouteProviderService (androidx.mediarouter.media.MediaRouteProviderService)
.class public abstract Landroidx/mediarouter/media/MediaRouteProviderService;
.super Landroid/app/Service;


# static fields
.field public static final f:Z


# instance fields
.field public final a:Landroid/os/Messenger;

.field public final b:Landroidx/mediarouter/media/MediaRouteProviderService$d;

.field public final c:Landroidx/mediarouter/media/MediaRouteProviderService$c$b;

.field public d:Landroidx/mediarouter/media/p;

.field public final e:Landroidx/mediarouter/media/MediaRouteProviderService$c;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "MediaRouteProviderSrv"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Landroidx/mediarouter/media/MediaRouteProviderService$e;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/MediaRouteProviderService$e;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService;)V

    new-instance v1, Landroid/os/Messenger;

    invoke-direct {v1, v0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->a:Landroid/os/Messenger;

    new-instance v0, Landroidx/mediarouter/media/MediaRouteProviderService$d;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/MediaRouteProviderService$d;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService;)V

    iput-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->b:Landroidx/mediarouter/media/MediaRouteProviderService$d;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_24

    new-instance v0, Landroidx/mediarouter/media/MediaRouteProviderService$b;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/MediaRouteProviderService$b;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService;)V

    iput-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    goto :goto_2b

    :cond_24
    new-instance v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/MediaRouteProviderService$c;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService;)V

    iput-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    :goto_2b
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroidx/mediarouter/media/MediaRouteProviderService$c$b;

    invoke-direct {v1, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c$b;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService$c;)V

    iput-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->c:Landroidx/mediarouter/media/MediaRouteProviderService$c$b;

    return-void
.end method

.method public static a(Landroidx/mediarouter/media/r;I)Landroid/os/Bundle;
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    iget-object v1, p0, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-boolean p0, p0, Landroidx/mediarouter/media/r;->b:Z

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ge p1, v2, :cond_f

    const/4 p0, 0x0

    :cond_f
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/n;

    iget-object v4, v2, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    const-string v5, "minClientVersion"

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-lt p1, v4, :cond_13

    iget-object v4, v2, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    const-string v5, "maxClientVersion"

    const v6, 0x7fffffff

    invoke-virtual {v4, v5, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-gt p1, v4, :cond_13

    if-nez v0, :cond_3f

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_45

    :cond_3f
    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_49

    :goto_45
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_49
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "route descriptor already added"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_51
    if-nez v0, :cond_55

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_55
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    if-eqz v0, :cond_80

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_80

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_6b
    if-ge v3, v1, :cond_7b

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/mediarouter/media/n;

    iget-object v4, v4, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_6b

    :cond_7b
    const-string v0, "routes"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_80
    const-string v0, "supportsDynamicGroupRoute"

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p1
.end method

.method public static c(Landroid/os/Messenger;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Client connection "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Landroid/os/Messenger;I)V
    .registers 8

    if-eqz p1, :cond_b

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x1

    const/4 v3, 0x0

    move-object v0, p0

    move v2, p1

    invoke-static/range {v0 .. v5}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    :cond_b
    return-void
.end method

.method public static f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V
    .registers 7

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput p1, v0, Landroid/os/Message;->what:I

    iput p2, v0, Landroid/os/Message;->arg1:I

    iput p3, v0, Landroid/os/Message;->arg2:I

    iput-object p4, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p5}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    :try_start_f
    invoke-virtual {p0, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_12
    .catch Landroid/os/DeadObjectException; {:try_start_f .. :try_end_12} :catch_2b
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Could not send message to "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/mediarouter/media/MediaRouteProviderService;->c(Landroid/os/Messenger;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "MediaRouteProviderSrv"

    invoke-static {p2, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_2b
    return-void
.end method


# virtual methods
.method public final attachBaseContext(Landroid/content/Context;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/app/Service;->attachBaseContext(Landroid/content/Context;)V

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    invoke-interface {v0, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$a;->a(Landroid/content/Context;)V

    return-void
.end method

.method public final b()V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    if-nez v0, :cond_44

    invoke-virtual {p0}, Landroidx/mediarouter/media/MediaRouteProviderService;->d()Landroidx/mediarouter/media/p;

    move-result-object v0

    if-eqz v0, :cond_44

    iget-object v1, v0, Landroidx/mediarouter/media/p;->b:Landroidx/mediarouter/media/p$d;

    iget-object v1, v1, Landroidx/mediarouter/media/p$d;->a:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    iput-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->c:Landroidx/mediarouter/media/MediaRouteProviderService$c$b;

    iput-object v1, v0, Landroidx/mediarouter/media/p;->d:Landroidx/mediarouter/media/p$a;

    return-void

    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "onCreateMediaRouteProvider() returned a provider whose package name does not match the package name of the service.  A media route provider service can only export its own media route providers.  Provider package name: "

    const-string v3, ".  Service package name: "

    invoke-static {v2, v1, v3}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_44
    return-void
.end method

.method public abstract d()Landroidx/mediarouter/media/p;
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    invoke-interface {v0, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$a;->b(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p1

    return-object p1
.end method

.method public final onDestroy()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    if-eqz v0, :cond_a

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/mediarouter/media/p;->d:Landroidx/mediarouter/media/p$a;

    :cond_a
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

###### Class androidx.mediarouter.media.MediaRouteProviderService.a (androidx.mediarouter.media.MediaRouteProviderService$a)
.class public interface abstract Landroidx/mediarouter/media/MediaRouteProviderService$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Landroid/content/Context;)V
.end method

.method public abstract b(Landroid/content/Intent;)Landroid/os/IBinder;
.end method

###### Class androidx.mediarouter.media.MediaRouteProviderService.b (androidx.mediarouter.media.MediaRouteProviderService$b)
.class public final Landroidx/mediarouter/media/MediaRouteProviderService$b;
.super Landroidx/mediarouter/media/MediaRouteProviderService$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/mediarouter/media/MediaRouteProviderService$b$a;
    }
.end annotation


# instance fields
.field public e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

.field public final f:Landroidx/mediarouter/media/s;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService;)V

    new-instance p1, Landroidx/mediarouter/media/s;

    invoke-direct {p1, p0}, Landroidx/mediarouter/media/s;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService$b;)V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->f:Landroidx/mediarouter/media/s;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->attachBaseContext(Landroid/content/Context;)V

    :cond_7
    return-void
.end method

.method public final b(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    invoke-virtual {v0}, Landroidx/mediarouter/media/MediaRouteProviderService;->b()V

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    if-nez v1, :cond_1b

    new-instance v1, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    invoke-direct {v1, p0}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService$b;)V

    iput-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1b

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    invoke-virtual {v1, v0}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->attachBaseContext(Landroid/content/Context;)V

    :cond_1b
    invoke-super {p0, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->b(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_22

    return-object v0

    :cond_22
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    invoke-virtual {v0, p1}, Landroid/app/Service;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p1

    return-object p1
.end method

.method public final c(Landroid/os/Messenger;ILjava/lang/String;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;
    .registers 5

    new-instance v0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;

    invoke-direct {v0, p0, p1, p2, p3}, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService$b;Landroid/os/Messenger;ILjava/lang/String;)V

    return-object v0
.end method

.method public final f(Landroidx/mediarouter/media/r;)V
    .registers 3

    invoke-super {p0, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->f(Landroidx/mediarouter/media/r;)V

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->h(Landroidx/mediarouter/media/r;)V

    return-void
.end method

###### Class androidx.mediarouter.media.MediaRouteProviderService.b.a (androidx.mediarouter.media.MediaRouteProviderService$b$a)
.class public final Landroidx/mediarouter/media/MediaRouteProviderService$b$a;
.super Landroidx/mediarouter/media/MediaRouteProviderService$c$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final h:Lv/a;

.field public final i:Landroid/os/Handler;

.field public final j:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic k:Landroidx/mediarouter/media/MediaRouteProviderService$b;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService$b;Landroid/os/Messenger;ILjava/lang/String;)V
    .registers 5

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->k:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService$c;Landroid/os/Messenger;ILjava/lang/String;)V

    new-instance p1, Lv/a;

    invoke-direct {p1}, Lv/a;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->h:Lv/a;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->i:Landroid/os/Handler;

    const/4 p1, 0x4

    if-ge p3, p1, :cond_22

    new-instance p1, Lv/a;

    invoke-direct {p1}, Lv/a;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->j:Ljava/util/Map;

    return-void

    :cond_22
    sget-object p1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->j:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/r;)Landroid/os/Bundle;
    .registers 11

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->j:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    iget v2, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->b:I

    if-eqz v1, :cond_f

    invoke-static {p1, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->a(Landroidx/mediarouter/media/r;I)Landroid/os/Bundle;

    move-result-object p1

    return-object p1

    :cond_f
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p1, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_82

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/mediarouter/media/n;

    invoke-virtual {v4}, Landroidx/mediarouter/media/n;->d()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7e

    new-instance v6, Landroid/os/Bundle;

    iget-object v7, v4, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    invoke-direct {v6, v7}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v4}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4e

    new-instance v7, Ljava/util/ArrayList;

    invoke-virtual {v4}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_4f

    :cond_4e
    move-object v7, v5

    :goto_4f
    invoke-virtual {v4}, Landroidx/mediarouter/media/n;->a()V

    iget-object v8, v4, Landroidx/mediarouter/media/n;->c:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_61

    new-instance v5, Ljava/util/ArrayList;

    iget-object v4, v4, Landroidx/mediarouter/media/n;->c:Ljava/util/List;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :cond_61
    const-string v4, "enabled"

    const/4 v8, 0x0

    invoke-virtual {v6, v4, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    if-eqz v5, :cond_6e

    const-string v4, "controlFilters"

    invoke-virtual {v6, v4, v5}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_6e
    if-eqz v7, :cond_75

    const-string v4, "groupMemberIds"

    invoke-virtual {v6, v4, v7}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_75
    new-instance v4, Landroidx/mediarouter/media/n;

    invoke-direct {v4, v6}, Landroidx/mediarouter/media/n;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_7e
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_82
    iget-boolean p1, p1, Landroidx/mediarouter/media/r;->b:Z

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8b

    goto :goto_90

    :cond_8b
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_90
    new-instance v0, Landroidx/mediarouter/media/r;

    invoke-direct {v0, v5, p1}, Landroidx/mediarouter/media/r;-><init>(Ljava/util/List;Z)V

    invoke-static {v0, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->a(Landroidx/mediarouter/media/r;I)Landroid/os/Bundle;

    move-result-object p1

    return-object p1
.end method

.method public final b(ILjava/lang/String;)Landroid/os/Bundle;
    .registers 11

    invoke-super {p0, p1, p2}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->b(ILjava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1f

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->c:Ljava/lang/String;

    if-eqz v1, :cond_1f

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->k:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v2, v1, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroidx/mediarouter/media/p$e;

    iget-object v6, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->c:Ljava/lang/String;

    move-object v3, p0

    move v5, p1

    move-object v7, p2

    invoke-virtual/range {v2 .. v7}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->e(Landroidx/mediarouter/media/MediaRouteProviderService$b$a;Landroidx/mediarouter/media/p$e;ILjava/lang/String;Ljava/lang/String;)V

    :cond_1f
    return-object v0
.end method

.method public final c(ILjava/lang/String;Ljava/lang/String;)Z
    .registers 13

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->h:Lv/a;

    invoke-virtual {v0, p2}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/p$e;

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    if-eqz v1, :cond_11

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p1, 0x1

    return p1

    :cond_11
    invoke-super {p0, p1, p2, p3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->c(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez p3, :cond_31

    if-eqz v1, :cond_31

    iget-object p3, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->c:Ljava/lang/String;

    if-eqz p3, :cond_31

    iget-object p3, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->k:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v3, p3, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    move-object v5, p3

    check-cast v5, Landroidx/mediarouter/media/p$e;

    iget-object v7, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->c:Ljava/lang/String;

    move-object v4, p0

    move v6, p1

    move-object v8, p2

    invoke-virtual/range {v3 .. v8}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->e(Landroidx/mediarouter/media/MediaRouteProviderService$b$a;Landroidx/mediarouter/media/p$e;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_33

    :cond_31
    move v6, p1

    move-object v8, p2

    :goto_33
    if-eqz v1, :cond_3e

    invoke-virtual {v2, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/p$e;

    invoke-virtual {v0, v8, p1}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3e
    return v1
.end method

.method public final f(I)Z
    .registers 9

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->k:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    iget-object v1, v0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->d:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_f

    goto :goto_26

    :cond_f
    iget-object v2, v0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->d:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->remove(I)V

    iget-object v2, v0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->a:Ljava/lang/Object;

    monitor-enter v2

    :try_start_17
    iget-object v0, v0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->c:Lv/a;

    invoke-virtual {v0, v1}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;

    monitor-exit v2
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_a4

    if-eqz v0, :cond_26

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter$d;->a(Z)V

    :cond_26
    :goto_26
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/p$e;

    if-eqz v0, :cond_57

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->h:Lv/a;

    invoke-virtual {v1}, Lv/a;->entrySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Lv/a$a;

    invoke-virtual {v1}, Lv/a$a;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_57

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_3c

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->h:Lv/a;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_57
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->j:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_61
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p1, :cond_61

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->j:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_88

    goto :goto_9f

    :cond_88
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->k:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    iget-object v0, v0, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    if-eqz v0, :cond_9f

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->a(Landroidx/mediarouter/media/r;)Landroid/os/Bundle;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    :cond_9f
    :goto_9f
    invoke-super {p0, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->f(I)Z

    move-result p1

    return p1

    :catchall_a4
    move-exception v0

    move-object p1, v0

    :try_start_a6
    monitor-exit v2
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a4

    throw p1
.end method

.method public final g(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V
    .registers 5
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

    invoke-super {p0, p1, p2, p3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->g(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$b$a;->k:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1, p2, p3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->g(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V

    :cond_c
    return-void
.end method

###### Class androidx.mediarouter.media.s (androidx.mediarouter.media.s)
.class public final synthetic Landroidx/mediarouter/media/s;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/mediarouter/media/p$b$c;


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/MediaRouteProviderService$b;


# direct methods
.method public synthetic constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService$b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/s;->a:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/media/s;->a:Landroidx/mediarouter/media/MediaRouteProviderService$b;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$b;->e:Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;

    invoke-virtual {v0, p1, p2, p3}, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->g(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V

    return-void
.end method

###### Class androidx.mediarouter.media.MediaRouteProviderService.c (androidx.mediarouter.media.MediaRouteProviderService$c)
.class public Landroidx/mediarouter/media/MediaRouteProviderService$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/mediarouter/media/MediaRouteProviderService$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/mediarouter/media/MediaRouteProviderService$c$b;,
        Landroidx/mediarouter/media/MediaRouteProviderService$c$a;
    }
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/media/MediaRouteProviderService;

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/MediaRouteProviderService$c$a;",
            ">;"
        }
    .end annotation
.end field

.field public c:Landroidx/mediarouter/media/o;

.field public d:Landroidx/mediarouter/media/o;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->b:Ljava/util/ArrayList;

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .registers 2

    return-void
.end method

.method public b(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.media.MediaRouteProviderService"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    iget-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteProviderService;->b()V

    iget-object v0, p1, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    if-eqz v0, :cond_1c

    iget-object p1, p1, Landroidx/mediarouter/media/MediaRouteProviderService;->a:Landroid/os/Messenger;

    invoke-virtual {p1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    return-object p1

    :cond_1c
    const/4 p1, 0x0

    return-object p1
.end method

.method public c(Landroid/os/Messenger;ILjava/lang/String;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;
    .registers 5

    new-instance v0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    invoke-direct {v0, p0, p1, p2, p3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService$c;Landroid/os/Messenger;ILjava/lang/String;)V

    return-object v0
.end method

.method public final d(Landroid/os/Messenger;)I
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_1f

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    iget-object v3, v3, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    invoke-virtual {v3}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v4

    if-ne v3, v4, :cond_1c

    return v2

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_1f
    const/4 p1, -0x1

    return p1
.end method

.method public final e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;
    .registers 3

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d(Landroid/os/Messenger;)I

    move-result p1

    if-ltz p1, :cond_f

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    return-object p1

    :cond_f
    const/4 p1, 0x0

    return-object p1
.end method

.method public f(Landroidx/mediarouter/media/r;)V
    .registers 12

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_29

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    iget-object v4, v3, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    invoke-virtual {v3, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a(Landroidx/mediarouter/media/r;)Landroid/os/Bundle;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v5, 0x5

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    sget-boolean v4, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v4, :cond_26

    invoke-virtual {v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_29
    return-void
.end method

.method public final g()Z
    .registers 10

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d:Landroidx/mediarouter/media/o;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroidx/mediarouter/media/o;->b()Z

    move-result v0

    new-instance v3, Landroidx/mediarouter/media/v$a;

    iget-object v4, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d:Landroidx/mediarouter/media/o;

    invoke-virtual {v4}, Landroidx/mediarouter/media/o;->a()V

    iget-object v4, v4, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-direct {v3, v4}, Landroidx/mediarouter/media/v$a;-><init>(Landroidx/mediarouter/media/v;)V

    goto :goto_19

    :cond_17
    move-object v3, v1

    const/4 v0, 0x0

    :goto_19
    iget-object v4, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_20
    if-ge v6, v5, :cond_5a

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    iget-object v7, v7, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->d:Landroidx/mediarouter/media/o;

    if-eqz v7, :cond_57

    invoke-virtual {v7}, Landroidx/mediarouter/media/o;->a()V

    iget-object v8, v7, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v8}, Landroidx/mediarouter/media/v;->c()Z

    move-result v8

    if-eqz v8, :cond_3d

    invoke-virtual {v7}, Landroidx/mediarouter/media/o;->b()Z

    move-result v8

    if-eqz v8, :cond_57

    :cond_3d
    invoke-virtual {v7}, Landroidx/mediarouter/media/o;->b()Z

    move-result v8

    or-int/2addr v0, v8

    if-nez v3, :cond_4f

    new-instance v3, Landroidx/mediarouter/media/v$a;

    invoke-virtual {v7}, Landroidx/mediarouter/media/o;->a()V

    iget-object v7, v7, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-direct {v3, v7}, Landroidx/mediarouter/media/v$a;-><init>(Landroidx/mediarouter/media/v;)V

    goto :goto_57

    :cond_4f
    invoke-virtual {v7}, Landroidx/mediarouter/media/o;->a()V

    iget-object v7, v7, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v3, v7}, Landroidx/mediarouter/media/v$a;->b(Landroidx/mediarouter/media/v;)V

    :cond_57
    :goto_57
    add-int/lit8 v6, v6, 0x1

    goto :goto_20

    :cond_5a
    if-nez v3, :cond_5d

    goto :goto_66

    :cond_5d
    new-instance v1, Landroidx/mediarouter/media/o;

    invoke-virtual {v3}, Landroidx/mediarouter/media/v$a;->c()Landroidx/mediarouter/media/v;

    move-result-object v3

    invoke-direct {v1, v3, v0}, Landroidx/mediarouter/media/o;-><init>(Landroidx/mediarouter/media/v;Z)V

    :goto_66
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->c:Landroidx/mediarouter/media/o;

    invoke-static {v0, v1}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_79

    iput-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->c:Landroidx/mediarouter/media/o;

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/p;->i(Landroidx/mediarouter/media/o;)V

    const/4 v0, 0x1

    return v0

    :cond_79
    return v2
.end method

###### Class androidx.mediarouter.media.MediaRouteProviderService.c.a (androidx.mediarouter.media.MediaRouteProviderService$c$a)
.class public Landroidx/mediarouter/media/MediaRouteProviderService$c$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/os/Messenger;

.field public final b:I

.field public final c:Ljava/lang/String;

.field public d:Landroidx/mediarouter/media/o;

.field public final e:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/mediarouter/media/p$e;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Landroidx/mediarouter/media/MediaRouteProviderService$c$a$a;

.field public final synthetic g:Landroidx/mediarouter/media/MediaRouteProviderService$c;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService$c;Landroid/os/Messenger;ILjava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->g:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    new-instance p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a$a;

    invoke-direct {p1, p0}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a$a;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService$c$a;)V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->f:Landroidx/mediarouter/media/MediaRouteProviderService$c$a$a;

    iput-object p2, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    iput p3, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->b:I

    iput-object p4, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Landroidx/mediarouter/media/r;)Landroid/os/Bundle;
    .registers 3

    iget v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->b:I

    invoke-static {p1, v0}, Landroidx/mediarouter/media/MediaRouteProviderService;->a(Landroidx/mediarouter/media/r;I)Landroid/os/Bundle;

    move-result-object p1

    return-object p1
.end method

.method public b(ILjava/lang/String;)Landroid/os/Bundle;
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->g:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v2

    if-gez v2, :cond_3c

    iget-object v2, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    invoke-virtual {v2, p2}, Landroidx/mediarouter/media/p;->d(Ljava/lang/String;)Landroidx/mediarouter/media/p$b;

    move-result-object p2

    if-eqz p2, :cond_3c

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lj0/a;->d(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v0

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->f:Landroidx/mediarouter/media/MediaRouteProviderService$c$a$a;

    invoke-virtual {p2, v0, v2}, Landroidx/mediarouter/media/p$b;->q(Ljava/util/concurrent/Executor;Landroidx/mediarouter/media/p$b$c;)V

    invoke-virtual {v1, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "groupableTitle"

    invoke-virtual {p2}, Landroidx/mediarouter/media/p$b;->k()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "transferableTitle"

    invoke-virtual {p2}, Landroidx/mediarouter/media/p$b;->l()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_3c
    const/4 p1, 0x0

    return-object p1
.end method

.method public final binderDied()V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->g:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->b:Landroidx/mediarouter/media/MediaRouteProviderService$d;

    const/4 v1, 0x1

    iget-object v2, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    invoke-virtual {v0, v1, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public c(ILjava/lang/String;Ljava/lang/String;)Z
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->g:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    iget-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v2

    if-gez v2, :cond_22

    if-nez p3, :cond_15

    iget-object p3, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    invoke-virtual {p3, p2}, Landroidx/mediarouter/media/p;->e(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object p2

    goto :goto_1b

    :cond_15
    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    invoke-virtual {v0, p2, p3}, Landroidx/mediarouter/media/p;->f(Ljava/lang/String;Ljava/lang/String;)Landroidx/mediarouter/media/p$e;

    move-result-object p2

    :goto_1b
    if-eqz p2, :cond_22

    invoke-virtual {v1, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p1, 0x1

    return p1

    :cond_22
    const/4 p1, 0x0

    return p1
.end method

.method public final d()V
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_16

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/mediarouter/media/p$e;

    invoke-virtual {v4}, Landroidx/mediarouter/media/p$e;->e()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_16
    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    invoke-virtual {v0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {v0, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->d:Landroidx/mediarouter/media/o;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    iput-object v1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->d:Landroidx/mediarouter/media/o;

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->g:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    invoke-virtual {v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->g()Z

    :cond_32
    return-void
.end method

.method public final e(I)Landroidx/mediarouter/media/p$e;
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/p$e;

    return-object p1
.end method

.method public f(I)Z
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/p$e;

    if-eqz v1, :cond_12

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    invoke-virtual {v1}, Landroidx/mediarouter/media/p$e;->e()V

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public g(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V
    .registers 10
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

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_1c

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Ignoring unknown dynamic group route controller: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MediaRouteProviderSrv"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1c
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_29
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/p$b$b;

    iget-object v1, v0, Landroidx/mediarouter/media/p$b$b;->f:Landroid/os/Bundle;

    if-nez v1, :cond_6d

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iput-object v1, v0, Landroidx/mediarouter/media/p$b$b;->f:Landroid/os/Bundle;

    iget-object v2, v0, Landroidx/mediarouter/media/p$b$b;->a:Landroidx/mediarouter/media/n;

    iget-object v2, v2, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    const-string v4, "mrDescriptor"

    invoke-virtual {v1, v4, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v1, v0, Landroidx/mediarouter/media/p$b$b;->f:Landroid/os/Bundle;

    const-string v2, "selectionState"

    iget v4, v0, Landroidx/mediarouter/media/p$b$b;->b:I

    invoke-virtual {v1, v2, v4}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, v0, Landroidx/mediarouter/media/p$b$b;->f:Landroid/os/Bundle;

    const-string v2, "isUnselectable"

    iget-boolean v4, v0, Landroidx/mediarouter/media/p$b$b;->c:Z

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v1, v0, Landroidx/mediarouter/media/p$b$b;->f:Landroid/os/Bundle;

    const-string v2, "isGroupable"

    iget-boolean v4, v0, Landroidx/mediarouter/media/p$b$b;->d:Z

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v1, v0, Landroidx/mediarouter/media/p$b$b;->f:Landroid/os/Bundle;

    const-string v2, "isTransferable"

    iget-boolean v4, v0, Landroidx/mediarouter/media/p$b$b;->e:Z

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_6d
    iget-object v0, v0, Landroidx/mediarouter/media/p$b$b;->f:Landroid/os/Bundle;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_29

    :cond_73
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    if-eqz p2, :cond_81

    const-string p3, "groupRoute"

    iget-object p2, p2, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    invoke-virtual {v4, p3, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    :cond_81
    const-string p2, "dynamicRoutes"

    invoke-virtual {v4, p2, p1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const/4 v2, 0x0

    const/4 v5, 0x0

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    const/4 v1, 0x7

    invoke-static/range {v0 .. v5}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    invoke-static {v0}, Landroidx/mediarouter/media/MediaRouteProviderService;->c(Landroid/os/Messenger;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class androidx.mediarouter.media.MediaRouteProviderService.c.a.C0029a (androidx.mediarouter.media.MediaRouteProviderService$c$a$a)
.class public final Landroidx/mediarouter/media/MediaRouteProviderService$c$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/mediarouter/media/p$b$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/MediaRouteProviderService$c$a;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService$c$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a$a;->a:Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V
    .registers 5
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

    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$a$a;->a:Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    invoke-virtual {v0, p1, p2, p3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->g(Landroidx/mediarouter/media/p$b;Landroidx/mediarouter/media/n;Ljava/util/Collection;)V

    return-void
.end method

###### Class androidx.mediarouter.media.MediaRouteProviderService.c.b (androidx.mediarouter.media.MediaRouteProviderService$c$b)
.class public final Landroidx/mediarouter/media/MediaRouteProviderService$c$b;
.super Landroidx/mediarouter/media/p$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/MediaRouteProviderService$c;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService$c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$b;->a:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/p;Landroidx/mediarouter/media/r;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$c$b;->a:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->f(Landroidx/mediarouter/media/r;)V

    return-void
.end method

###### Class androidx.mediarouter.media.MediaRouteProviderService.d (androidx.mediarouter.media.MediaRouteProviderService$d)
.class public final Landroidx/mediarouter/media/MediaRouteProviderService$d;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/MediaRouteProviderService;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/MediaRouteProviderService$d;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 4

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    goto :goto_26

    :cond_6
    iget-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$d;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/Messenger;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d(Landroid/os/Messenger;)I

    move-result p1

    if-ltz p1, :cond_26

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    sget-boolean v0, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v0, :cond_23

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_23
    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->d()V

    :cond_26
    :goto_26
    return-void
.end method

###### Class androidx.mediarouter.media.MediaRouteProviderService.e (androidx.mediarouter.media.MediaRouteProviderService$e)
.class public final Landroidx/mediarouter/media/MediaRouteProviderService$e;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/mediarouter/media/MediaRouteProviderService;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService;)V
    .registers 3

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/mediarouter/media/MediaRouteProviderService$e;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 14

    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-eqz v0, :cond_29d

    :try_start_4
    invoke-virtual {v0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v1
    :try_end_8
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_8} :catch_29d

    if-eqz v1, :cond_29d

    iget v1, p1, Landroid/os/Message;->what:I

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    iget-object v7, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p1}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v8

    const/4 v4, 0x0

    iget-object v5, p0, Landroidx/mediarouter/media/MediaRouteProviderService$e;->a:Ljava/lang/ref/WeakReference;

    const/4 v6, 0x1

    const/4 v9, 0x0

    if-ne v1, v6, :cond_35

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/mediarouter/media/MediaRouteProviderService;

    invoke-virtual {v10}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    iget p1, p1, Landroid/os/Message;->sendingUid:I

    invoke-virtual {v10, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_35

    array-length v10, p1

    if-lez v10, :cond_35

    aget-object p1, p1, v4

    goto :goto_36

    :cond_35
    move-object p1, v9

    :goto_36
    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/media/MediaRouteProviderService;

    if-eqz v5, :cond_286

    iget-object v5, v5, Landroidx/mediarouter/media/MediaRouteProviderService;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    const-string v10, "volume"

    const-string v11, "memberRouteId"

    packed-switch v1, :pswitch_data_2a0

    goto/16 :goto_286

    :pswitch_49
    const-string p1, "memberRouteIds"

    invoke-virtual {v8, p1}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_286

    invoke-virtual {v5, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object v1

    if-eqz v1, :cond_286

    invoke-virtual {v1, v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e(I)Landroidx/mediarouter/media/p$e;

    move-result-object v3

    instance-of v4, v3, Landroidx/mediarouter/media/p$b;

    if-eqz v4, :cond_286

    check-cast v3, Landroidx/mediarouter/media/p$b;

    invoke-virtual {v3, p1}, Landroidx/mediarouter/media/p$b;->p(Ljava/util/List;)V

    sget-boolean v3, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v3, :cond_6e

    invoke-virtual {v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_6e
    invoke-static {v0, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_72
    invoke-virtual {v8, v11}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_286

    invoke-virtual {v5, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object v1

    if-eqz v1, :cond_286

    invoke-virtual {v1, v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e(I)Landroidx/mediarouter/media/p$e;

    move-result-object v3

    instance-of v4, v3, Landroidx/mediarouter/media/p$b;

    if-eqz v4, :cond_286

    check-cast v3, Landroidx/mediarouter/media/p$b;

    invoke-virtual {v3, p1}, Landroidx/mediarouter/media/p$b;->o(Ljava/lang/String;)V

    sget-boolean p1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz p1, :cond_92

    invoke-virtual {v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_92
    invoke-static {v0, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_96
    invoke-virtual {v8, v11}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_286

    invoke-virtual {v5, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object v1

    if-eqz v1, :cond_286

    invoke-virtual {v1, v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e(I)Landroidx/mediarouter/media/p$e;

    move-result-object v3

    instance-of v4, v3, Landroidx/mediarouter/media/p$b;

    if-eqz v4, :cond_286

    check-cast v3, Landroidx/mediarouter/media/p$b;

    invoke-virtual {v3, p1}, Landroidx/mediarouter/media/p$b;->n(Ljava/lang/String;)V

    sget-boolean p1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz p1, :cond_b6

    invoke-virtual {v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_b6
    invoke-static {v0, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_ba
    invoke-virtual {v8, v11}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_286

    invoke-virtual {v5, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object v1

    if-eqz v1, :cond_286

    invoke-virtual {v1, v3, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->b(ILjava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    if-eqz v4, :cond_286

    sget-boolean p1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz p1, :cond_d3

    invoke-virtual {v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_d3
    const/4 v3, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x6

    invoke-static/range {v0 .. v5}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void

    :pswitch_da
    if-eqz v7, :cond_e0

    instance-of p1, v7, Landroid/os/Bundle;

    if-eqz p1, :cond_286

    :cond_e0
    move-object p1, v7

    check-cast p1, Landroid/os/Bundle;

    if-eqz p1, :cond_eb

    new-instance v1, Landroidx/mediarouter/media/o;

    invoke-direct {v1, p1}, Landroidx/mediarouter/media/o;-><init>(Landroid/os/Bundle;)V

    goto :goto_ec

    :cond_eb
    move-object v1, v9

    :goto_ec
    if-eqz v1, :cond_ff

    invoke-virtual {v1}, Landroidx/mediarouter/media/o;->a()V

    iget-object p1, v1, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {p1}, Landroidx/mediarouter/media/v;->a()V

    iget-object p1, p1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {p1, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ff

    move-object v9, v1

    :cond_ff
    invoke-virtual {v5, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object p1

    if-eqz p1, :cond_286

    iget-object v1, p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->d:Landroidx/mediarouter/media/o;

    invoke-static {v1, v9}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_114

    iput-object v9, p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->d:Landroidx/mediarouter/media/o;

    iget-object v1, p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->g:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    invoke-virtual {v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->g()Z

    :cond_114
    sget-boolean v1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v1, :cond_123

    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    invoke-static {v9}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    iget-object p1, v5, Landroidx/mediarouter/media/MediaRouteProviderService$c;->c:Landroidx/mediarouter/media/o;

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_123
    invoke-static {v0, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_127
    instance-of p1, v7, Landroid/content/Intent;

    if-eqz p1, :cond_286

    move-object v4, v7

    check-cast v4, Landroid/content/Intent;

    move v6, v2

    invoke-virtual {v5, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object v2

    if-eqz v2, :cond_15b

    invoke-virtual {v2, v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e(I)Landroidx/mediarouter/media/p$e;

    move-result-object p1

    if-eqz p1, :cond_15b

    if-eqz v6, :cond_148

    move-object v1, v5

    move-object v5, v0

    new-instance v0, Landroidx/mediarouter/media/u;

    invoke-direct/range {v0 .. v6}, Landroidx/mediarouter/media/u;-><init>(Landroidx/mediarouter/media/MediaRouteProviderService$c;Landroidx/mediarouter/media/MediaRouteProviderService$c$a;ILandroid/content/Intent;Landroid/os/Messenger;I)V

    move-object v9, v0

    :goto_145
    move-object v1, v2

    move v2, v6

    goto :goto_14a

    :cond_148
    move-object v5, v0

    goto :goto_145

    :goto_14a
    invoke-virtual {p1, v4, v9}, Landroidx/mediarouter/media/p$e;->d(Landroid/content/Intent;Landroidx/mediarouter/media/w$c;)Z

    move-result p1

    if-eqz p1, :cond_15d

    sget-boolean p1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz p1, :cond_29c

    invoke-virtual {v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    invoke-static {v4}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void

    :cond_15b
    move-object v5, v0

    move v2, v6

    :cond_15d
    move-object v0, v5

    goto/16 :goto_286

    :pswitch_160
    move-object v1, v5

    move-object v5, v0

    invoke-virtual {v8, v10, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_15d

    invoke-virtual {v1, v5}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object v0

    if-eqz v0, :cond_15d

    invoke-virtual {v0, v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e(I)Landroidx/mediarouter/media/p$e;

    move-result-object v1

    if-eqz v1, :cond_15d

    invoke-virtual {v1, p1}, Landroidx/mediarouter/media/p$e;->j(I)V

    sget-boolean p1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz p1, :cond_17e

    invoke-virtual {v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_17e
    invoke-static {v5, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_182
    move-object v1, v5

    move-object v5, v0

    const/4 p1, -0x1

    invoke-virtual {v8, v10, p1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ltz p1, :cond_15d

    invoke-virtual {v1, v5}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object v0

    if-eqz v0, :cond_15d

    invoke-virtual {v0, v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e(I)Landroidx/mediarouter/media/p$e;

    move-result-object v1

    if-eqz v1, :cond_15d

    invoke-virtual {v1, p1}, Landroidx/mediarouter/media/p$e;->g(I)V

    sget-boolean p1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz p1, :cond_1a1

    invoke-virtual {v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_1a1
    invoke-static {v5, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_1a5
    move-object v1, v5

    move-object v5, v0

    if-nez v8, :cond_1aa

    goto :goto_1b0

    :cond_1aa
    const-string p1, "unselectReason"

    invoke-virtual {v8, p1, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    :goto_1b0
    invoke-virtual {v1, v5}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object p1

    if-eqz p1, :cond_15d

    invoke-virtual {p1, v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e(I)Landroidx/mediarouter/media/p$e;

    move-result-object v0

    if-eqz v0, :cond_15d

    invoke-virtual {v0, v4}, Landroidx/mediarouter/media/p$e;->i(I)V

    sget-boolean v0, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v0, :cond_1c6

    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_1c6
    invoke-static {v5, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_1ca
    move-object v1, v5

    move-object v5, v0

    invoke-virtual {v1, v5}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object p1

    if-eqz p1, :cond_15d

    invoke-virtual {p1, v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->e(I)Landroidx/mediarouter/media/p$e;

    move-result-object v0

    if-eqz v0, :cond_15d

    invoke-virtual {v0}, Landroidx/mediarouter/media/p$e;->f()V

    sget-boolean v0, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v0, :cond_1e2

    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_1e2
    invoke-static {v5, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_1e6
    move-object v1, v5

    move-object v5, v0

    invoke-virtual {v1, v5}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object p1

    if-eqz p1, :cond_15d

    invoke-virtual {p1, v3}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->f(I)Z

    move-result v0

    if-eqz v0, :cond_15d

    sget-boolean v0, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v0, :cond_1fb

    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_1fb
    invoke-static {v5, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_1ff
    move-object v1, v5

    move-object v5, v0

    const-string p1, "routeId"

    invoke-virtual {v8, p1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "routeGroupId"

    invoke-virtual {v8, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_15d

    invoke-virtual {v1, v5}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->e(Landroid/os/Messenger;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object v1

    if-eqz v1, :cond_15d

    invoke-virtual {v1, v3, p1, v0}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->c(ILjava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_15d

    sget-boolean p1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz p1, :cond_222

    invoke-virtual {v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_222
    invoke-static {v5, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_226
    move-object v1, v5

    move-object v5, v0

    invoke-virtual {v1, v5}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d(Landroid/os/Messenger;)I

    move-result p1

    if-ltz p1, :cond_15d

    iget-object v0, v1, Landroidx/mediarouter/media/MediaRouteProviderService$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    sget-boolean v0, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v0, :cond_23d

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_23d
    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->d()V

    invoke-static {v5, v2}, Landroidx/mediarouter/media/MediaRouteProviderService;->e(Landroid/os/Messenger;I)V

    return-void

    :pswitch_244
    move-object v1, v5

    move-object v5, v0

    if-lt v3, v6, :cond_282

    invoke-virtual {v1, v5}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d(Landroid/os/Messenger;)I

    move-result v0

    if-gez v0, :cond_15d

    invoke-virtual {v1, v5, v3, p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->c(Landroid/os/Messenger;ILjava/lang/String;)Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    move-result-object p1

    :try_start_252
    iget-object v0, p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->a:Landroid/os/Messenger;

    invoke-virtual {v0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {v0, p1, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_25b
    .catch Landroid/os/RemoteException; {:try_start_252 .. :try_end_25b} :catch_27d

    iget-object v0, v1, Landroidx/mediarouter/media/MediaRouteProviderService$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v0, :cond_267

    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->toString()Ljava/lang/String;

    :cond_267
    if-eqz v2, :cond_29c

    iget-object v0, v1, Landroidx/mediarouter/media/MediaRouteProviderService$c;->a:Landroidx/mediarouter/media/MediaRouteProviderService;

    iget-object v0, v0, Landroidx/mediarouter/media/MediaRouteProviderService;->d:Landroidx/mediarouter/media/p;

    iget-object v0, v0, Landroidx/mediarouter/media/p;->g:Landroidx/mediarouter/media/r;

    iget p1, p1, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->b:I

    invoke-static {v0, p1}, Landroidx/mediarouter/media/MediaRouteProviderService;->a(Landroidx/mediarouter/media/r;I)Landroid/os/Bundle;

    move-result-object v4

    move-object v0, v5

    const/4 v5, 0x0

    const/4 v1, 0x2

    const/4 v3, 0x3

    invoke-static/range {v0 .. v5}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void

    :catch_27d
    move-object v0, v5

    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouteProviderService$c$a;->binderDied()V

    goto :goto_286

    :cond_282
    move-object v0, v5

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_286
    :goto_286
    sget-boolean p1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz p1, :cond_293

    invoke-static {v0}, Landroidx/mediarouter/media/MediaRouteProviderService;->c(Landroid/os/Messenger;)Ljava/lang/String;

    invoke-static {v7}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v8}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_293
    if-eqz v2, :cond_29c

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    :cond_29c
    return-void

    :catch_29d
    :cond_29d
    sget-boolean p1, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    return-void

    :pswitch_data_2a0
    .packed-switch 0x1
        :pswitch_244
        :pswitch_226
        :pswitch_1ff
        :pswitch_1e6
        :pswitch_1ca
        :pswitch_1a5
        :pswitch_182
        :pswitch_160
        :pswitch_127
        :pswitch_da
        :pswitch_ba
        :pswitch_96
        :pswitch_72
        :pswitch_49
    .end packed-switch
.end method
