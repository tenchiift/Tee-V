###### Class androidx.media.a (androidx.media.a)
.class public final Landroidx/media/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroidx/media/MediaBrowserServiceCompat$h;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I

.field public final synthetic d:I

.field public final synthetic e:Landroidx/media/MediaBrowserServiceCompat$f;


# direct methods
.method public constructor <init>(IILandroid/os/Bundle;Landroidx/media/MediaBrowserServiceCompat$f;Landroidx/media/MediaBrowserServiceCompat$h;Ljava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Landroidx/media/a;->e:Landroidx/media/MediaBrowserServiceCompat$f;

    iput-object p5, p0, Landroidx/media/a;->a:Landroidx/media/MediaBrowserServiceCompat$h;

    iput-object p6, p0, Landroidx/media/a;->b:Ljava/lang/String;

    iput p1, p0, Landroidx/media/a;->c:I

    iput p2, p0, Landroidx/media/a;->d:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v5, p0, Landroidx/media/a;->a:Landroidx/media/MediaBrowserServiceCompat$h;

    iget-object v6, v5, Landroidx/media/MediaBrowserServiceCompat$h;->a:Landroid/os/Messenger;

    invoke-virtual {v6}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object v1, p0, Landroidx/media/a;->e:Landroidx/media/MediaBrowserServiceCompat$f;

    iget-object v2, v1, Landroidx/media/MediaBrowserServiceCompat$f;->a:Landroidx/media/MediaBrowserServiceCompat;

    iget-object v2, v2, Landroidx/media/MediaBrowserServiceCompat;->d:Lv/a;

    invoke-virtual {v2, v0}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/media/MediaBrowserServiceCompat$b;

    iget-object v1, v1, Landroidx/media/MediaBrowserServiceCompat$f;->a:Landroidx/media/MediaBrowserServiceCompat;

    iget v3, p0, Landroidx/media/a;->c:I

    iget v4, p0, Landroidx/media/a;->d:I

    iget-object v2, p0, Landroidx/media/a;->b:Ljava/lang/String;

    invoke-direct/range {v0 .. v5}, Landroidx/media/MediaBrowserServiceCompat$b;-><init>(Landroidx/media/MediaBrowserServiceCompat;Ljava/lang/String;IILandroidx/media/MediaBrowserServiceCompat$h;)V

    invoke-virtual {v1}, Landroidx/media/MediaBrowserServiceCompat;->a()Landroidx/media/MediaBrowserServiceCompat$a;

    const-string v0, "MBServiceCompat"

    const-string v1, "No root for client "

    const-string v3, " from service "

    invoke-static {v1, v2, v3}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-class v3, Landroidx/media/a;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_3b
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    const/4 v3, 0x2

    iput v3, v1, Landroid/os/Message;->what:I

    iput v3, v1, Landroid/os/Message;->arg1:I

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {v6, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_4b} :catch_4c

    return-void

    :catch_4c
    const-string v1, "Calling onConnectFailed() failed. Ignoring. pkg="

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
