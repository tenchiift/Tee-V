###### Class androidx.browser.customtabs.CustomTabsService (androidx.browser.customtabs.CustomTabsService)
.class public abstract Landroidx/browser/customtabs/CustomTabsService;
.super Landroid/app/Service;


# instance fields
.field public final a:Lv/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/g<",
            "Landroid/os/IBinder;",
            "Landroid/os/IBinder$DeathRecipient;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Landroidx/browser/customtabs/CustomTabsService$a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Lv/g;

    invoke-direct {v0}, Lv/g;-><init>()V

    iput-object v0, p0, Landroidx/browser/customtabs/CustomTabsService;->a:Lv/g;

    new-instance v0, Landroidx/browser/customtabs/CustomTabsService$a;

    invoke-direct {v0, p0}, Landroidx/browser/customtabs/CustomTabsService$a;-><init>(Landroidx/browser/customtabs/CustomTabsService;)V

    iput-object v0, p0, Landroidx/browser/customtabs/CustomTabsService;->b:Landroidx/browser/customtabs/CustomTabsService$a;

    return-void
.end method


# virtual methods
.method public abstract a()Landroid/os/Bundle;
.end method

.method public abstract b()Z
.end method

.method public abstract c()Z
.end method

.method public abstract d()I
.end method

.method public abstract e()Z
.end method

.method public abstract f()Z
.end method

.method public abstract g()Z
.end method

.method public abstract h()Z
.end method

.method public abstract i()Z
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    iget-object p1, p0, Landroidx/browser/customtabs/CustomTabsService;->b:Landroidx/browser/customtabs/CustomTabsService$a;

    return-object p1
.end method

###### Class androidx.browser.customtabs.CustomTabsService.a (androidx.browser.customtabs.CustomTabsService$a)
.class public final Landroidx/browser/customtabs/CustomTabsService$a;
.super Lb/d$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Landroidx/browser/customtabs/CustomTabsService;


# direct methods
.method public constructor <init>(Landroidx/browser/customtabs/CustomTabsService;)V
    .registers 2

    iput-object p1, p0, Landroidx/browser/customtabs/CustomTabsService$a;->b:Landroidx/browser/customtabs/CustomTabsService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    sget-object p1, Lb/d;->v:Ljava/lang/String;

    invoke-virtual {p0, p0, p1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static U0(Landroid/os/Bundle;)Landroid/app/PendingIntent;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "android.support.customtabs.extra.SESSION_ID"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    return-object v1
.end method


# virtual methods
.method public final V0(Lb/c;ILandroid/net/Uri;Landroid/os/Bundle;)Z
    .registers 5

    new-instance p2, Ls/j;

    invoke-static {p4}, Landroidx/browser/customtabs/CustomTabsService$a;->U0(Landroid/os/Bundle;)Landroid/app/PendingIntent;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Ls/j;-><init>(Lb/c;Landroid/app/PendingIntent;)V

    iget-object p1, p0, Landroidx/browser/customtabs/CustomTabsService$a;->b:Landroidx/browser/customtabs/CustomTabsService;

    invoke-virtual {p1}, Landroidx/browser/customtabs/CustomTabsService;->h()Z

    move-result p1

    return p1
.end method

.method public final b(Ls/c;)Z
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/browser/customtabs/CustomTabsService$a;->e1(Lb/c;Landroid/app/PendingIntent;)Z

    move-result p1

    return p1
.end method

.method public final e1(Lb/c;Landroid/app/PendingIntent;)Z
    .registers 6

    new-instance v0, Ls/j;

    invoke-direct {v0, p1, p2}, Ls/j;-><init>(Lb/c;Landroid/app/PendingIntent;)V

    const/4 p2, 0x0

    :try_start_6
    new-instance v1, Ls/f;

    invoke-direct {v1, p0, v0}, Ls/f;-><init>(Landroidx/browser/customtabs/CustomTabsService$a;Ls/j;)V

    iget-object v0, p0, Landroidx/browser/customtabs/CustomTabsService$a;->b:Landroidx/browser/customtabs/CustomTabsService;

    iget-object v0, v0, Landroidx/browser/customtabs/CustomTabsService;->a:Lv/g;

    monitor-enter v0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_10} :catch_2d

    :try_start_10
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {v2, v1, p2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    iget-object v2, p0, Landroidx/browser/customtabs/CustomTabsService$a;->b:Landroidx/browser/customtabs/CustomTabsService;

    iget-object v2, v2, Landroidx/browser/customtabs/CustomTabsService;->a:Lv/g;

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {v2, p1, v1}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_10 .. :try_end_23} :catchall_2a

    :try_start_23
    iget-object p1, p0, Landroidx/browser/customtabs/CustomTabsService$a;->b:Landroidx/browser/customtabs/CustomTabsService;

    invoke-virtual {p1}, Landroidx/browser/customtabs/CustomTabsService;->c()Z

    move-result p1
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_29} :catch_2d

    return p1

    :catchall_2a
    move-exception p1

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    :try_start_2c
    throw p1
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_2c .. :try_end_2d} :catch_2d

    :catch_2d
    return p2
.end method

.method public final k0(Lb/c;Landroid/net/Uri;Landroid/os/Bundle;Ljava/util/ArrayList;)Z
    .registers 5

    new-instance p2, Ls/j;

    invoke-static {p3}, Landroidx/browser/customtabs/CustomTabsService$a;->U0(Landroid/os/Bundle;)Landroid/app/PendingIntent;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Ls/j;-><init>(Lb/c;Landroid/app/PendingIntent;)V

    iget-object p1, p0, Landroidx/browser/customtabs/CustomTabsService$a;->b:Landroidx/browser/customtabs/CustomTabsService;

    invoke-virtual {p1}, Landroidx/browser/customtabs/CustomTabsService;->b()Z

    move-result p1

    return p1
.end method

.method public final p1()Z
    .registers 2

    iget-object v0, p0, Landroidx/browser/customtabs/CustomTabsService$a;->b:Landroidx/browser/customtabs/CustomTabsService;

    invoke-virtual {v0}, Landroidx/browser/customtabs/CustomTabsService;->i()Z

    move-result v0

    return v0
.end method

###### Class s.f (s.f)
.class public final synthetic Ls/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic a:Landroidx/browser/customtabs/CustomTabsService$a;

.field public final synthetic b:Ls/j;


# direct methods
.method public synthetic constructor <init>(Landroidx/browser/customtabs/CustomTabsService$a;Ls/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls/f;->a:Landroidx/browser/customtabs/CustomTabsService$a;

    iput-object p2, p0, Ls/f;->b:Ls/j;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 6

    iget-object v0, p0, Ls/f;->a:Landroidx/browser/customtabs/CustomTabsService$a;

    iget-object v1, p0, Ls/f;->b:Ls/j;

    iget-object v0, v0, Landroidx/browser/customtabs/CustomTabsService$a;->b:Landroidx/browser/customtabs/CustomTabsService;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_9
    iget-object v2, v0, Landroidx/browser/customtabs/CustomTabsService;->a:Lv/g;

    monitor-enter v2
    :try_end_c
    .catch Ljava/util/NoSuchElementException; {:try_start_9 .. :try_end_c} :catch_31

    :try_start_c
    iget-object v1, v1, Ls/j;->a:Lb/c;

    if-nez v1, :cond_12

    const/4 v1, 0x0

    goto :goto_16

    :cond_12
    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    :goto_16
    if-nez v1, :cond_1c

    monitor-exit v2

    return-void

    :catchall_1a
    move-exception v0

    goto :goto_2f

    :cond_1c
    iget-object v3, v0, Landroidx/browser/customtabs/CustomTabsService;->a:Lv/g;

    invoke-virtual {v3, v1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder$DeathRecipient;

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    iget-object v0, v0, Landroidx/browser/customtabs/CustomTabsService;->a:Lv/g;

    invoke-virtual {v0, v1}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2

    return-void

    :goto_2f
    monitor-exit v2
    :try_end_30
    .catchall {:try_start_c .. :try_end_30} :catchall_1a

    :try_start_30
    throw v0
    :try_end_31
    .catch Ljava/util/NoSuchElementException; {:try_start_30 .. :try_end_31} :catch_31

    :catch_31
    return-void
.end method
