###### Class s.j (s.j)
.class public final Ls/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lb/c;

.field public final b:Landroid/app/PendingIntent;


# direct methods
.method public constructor <init>(Lb/c;Landroid/app/PendingIntent;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_10

    if-eqz p2, :cond_8

    goto :goto_10

    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "CustomTabsSessionToken must have either a session id or a callback (or both)."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10
    :goto_10
    iput-object p1, p0, Ls/j;->a:Lb/c;

    iput-object p2, p0, Ls/j;->b:Landroid/app/PendingIntent;

    if-nez p1, :cond_17

    return-void

    :cond_17
    new-instance p1, Ls/j$a;

    invoke-direct {p1, p0}, Ls/j$a;-><init>(Ls/j;)V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    instance-of v0, p1, Ls/j;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_18

    :cond_6
    check-cast p1, Ls/j;

    iget-object v0, p1, Ls/j;->b:Landroid/app/PendingIntent;

    const/4 v2, 0x1

    iget-object v3, p0, Ls/j;->b:Landroid/app/PendingIntent;

    if-nez v3, :cond_11

    const/4 v4, 0x1

    goto :goto_12

    :cond_11
    const/4 v4, 0x0

    :goto_12
    if-nez v0, :cond_15

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    :goto_16
    if-eq v4, v2, :cond_19

    :goto_18
    return v1

    :cond_19
    if-eqz v3, :cond_20

    invoke-virtual {v3, v0}, Landroid/app/PendingIntent;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_20
    const-string v0, "CustomTabSessionToken must have valid binder or pending session"

    iget-object v1, p0, Ls/j;->a:Lb/c;

    if-eqz v1, :cond_3d

    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    iget-object p1, p1, Ls/j;->a:Lb/c;

    if-eqz p1, :cond_37

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_37
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3d
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Ls/j;->b:Landroid/app/PendingIntent;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/app/PendingIntent;->hashCode()I

    move-result v0

    return v0

    :cond_9
    iget-object v0, p0, Ls/j;->a:Lb/c;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0

    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "CustomTabSessionToken must have valid binder or pending session"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class s.j.a (s.j$a)
.class public final Ls/j$a;
.super Ls/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic c:Ls/j;


# direct methods
.method public constructor <init>(Ls/j;)V
    .registers 2

    iput-object p1, p0, Ls/j$a;->c:Ls/j;

    invoke-direct {p0}, Ls/b;-><init>()V

    return-void
.end method


# virtual methods
.method public final extraCallback(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1, p2}, Lb/c;->T(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const-string p1, "CustomTabsSessionToken"

    const-string p2, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final extraCallbackWithResult(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1, p2}, Lb/c;->F(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    const-string p1, "CustomTabsSessionToken"

    const-string p2, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public final onActivityLayout(IIIIILandroid/os/Bundle;)V
    .registers 15

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v1, v0, Ls/j;->a:Lb/c;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    invoke-interface/range {v1 .. v7}, Lb/c;->e(IIIIILandroid/os/Bundle;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    const-string p1, "CustomTabsSessionToken"

    const-string p2, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onActivityResized(IILandroid/os/Bundle;)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1, p2, p3}, Lb/c;->P0(IILandroid/os/Bundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const-string p1, "CustomTabsSessionToken"

    const-string p2, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onMessageChannelReady(Landroid/os/Bundle;)V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1}, Lb/c;->m1(Landroid/os/Bundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const-string p1, "CustomTabsSessionToken"

    const-string v0, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onMinimized(Landroid/os/Bundle;)V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1}, Lb/c;->H0(Landroid/os/Bundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const-string p1, "CustomTabsSessionToken"

    const-string v0, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onNavigationEvent(ILandroid/os/Bundle;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1, p2}, Lb/c;->Z0(ILandroid/os/Bundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const-string p1, "CustomTabsSessionToken"

    const-string p2, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onPostMessage(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1, p2}, Lb/c;->j1(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const-string p1, "CustomTabsSessionToken"

    const-string p2, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onRelationshipValidationResult(ILandroid/net/Uri;ZLandroid/os/Bundle;)V
    .registers 6

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1, p2, p3, p4}, Lb/c;->o1(ILandroid/net/Uri;ZLandroid/os/Bundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const-string p1, "CustomTabsSessionToken"

    const-string p2, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onUnminimized(Landroid/os/Bundle;)V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1}, Lb/c;->N0(Landroid/os/Bundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const-string p1, "CustomTabsSessionToken"

    const-string v0, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onWarmupCompleted(Landroid/os/Bundle;)V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ls/j$a;->c:Ls/j;

    iget-object v0, v0, Ls/j;->a:Lb/c;

    invoke-interface {v0, p1}, Lb/c;->X(Landroid/os/Bundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const-string p1, "CustomTabsSessionToken"

    const-string v0, "RemoteException during ICustomTabsCallback transaction"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
