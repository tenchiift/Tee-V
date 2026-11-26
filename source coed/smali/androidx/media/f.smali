###### Class androidx.media.f (androidx.media.f)
.class public final Landroidx/media/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroidx/media/MediaBrowserServiceCompat$h;

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:I

.field public final synthetic e:Landroidx/media/MediaBrowserServiceCompat$f;


# direct methods
.method public constructor <init>(IILandroid/os/Bundle;Landroidx/media/MediaBrowserServiceCompat$f;Landroidx/media/MediaBrowserServiceCompat$h;Ljava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Landroidx/media/f;->e:Landroidx/media/MediaBrowserServiceCompat$f;

    iput-object p5, p0, Landroidx/media/f;->a:Landroidx/media/MediaBrowserServiceCompat$h;

    iput p1, p0, Landroidx/media/f;->b:I

    iput-object p6, p0, Landroidx/media/f;->c:Ljava/lang/String;

    iput p2, p0, Landroidx/media/f;->d:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v5, p0, Landroidx/media/f;->a:Landroidx/media/MediaBrowserServiceCompat$h;

    iget-object v0, v5, Landroidx/media/MediaBrowserServiceCompat$h;->a:Landroid/os/Messenger;

    invoke-virtual {v0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v6

    iget-object v0, p0, Landroidx/media/f;->e:Landroidx/media/MediaBrowserServiceCompat$f;

    iget-object v1, v0, Landroidx/media/MediaBrowserServiceCompat$f;->a:Landroidx/media/MediaBrowserServiceCompat;

    iget-object v1, v1, Landroidx/media/MediaBrowserServiceCompat;->d:Lv/a;

    invoke-virtual {v1, v6}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Landroidx/media/MediaBrowserServiceCompat$f;->a:Landroidx/media/MediaBrowserServiceCompat;

    iget-object v0, v1, Landroidx/media/MediaBrowserServiceCompat;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_19
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_4a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media/MediaBrowserServiceCompat$b;

    iget v3, v0, Landroidx/media/MediaBrowserServiceCompat$b;->c:I

    iget v4, p0, Landroidx/media/f;->b:I

    if-ne v3, v4, :cond_19

    iget-object v3, p0, Landroidx/media/f;->c:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_38

    iget v3, p0, Landroidx/media/f;->d:I

    if-gtz v3, :cond_47

    :cond_38
    move-object v2, v0

    new-instance v0, Landroidx/media/MediaBrowserServiceCompat$b;

    move-object v3, v2

    iget-object v2, v3, Landroidx/media/MediaBrowserServiceCompat$b;->a:Ljava/lang/String;

    move-object v4, v3

    iget v3, v4, Landroidx/media/MediaBrowserServiceCompat$b;->b:I

    iget v4, v4, Landroidx/media/MediaBrowserServiceCompat$b;->c:I

    invoke-direct/range {v0 .. v5}, Landroidx/media/MediaBrowserServiceCompat$b;-><init>(Landroidx/media/MediaBrowserServiceCompat;Ljava/lang/String;IILandroidx/media/MediaBrowserServiceCompat$h;)V

    move-object v2, v0

    :cond_47
    invoke-interface {v7}, Ljava/util/Iterator;->remove()V

    :cond_4a
    if-nez v2, :cond_58

    new-instance v0, Landroidx/media/MediaBrowserServiceCompat$b;

    iget v3, p0, Landroidx/media/f;->d:I

    iget v4, p0, Landroidx/media/f;->b:I

    iget-object v2, p0, Landroidx/media/f;->c:Ljava/lang/String;

    invoke-direct/range {v0 .. v5}, Landroidx/media/MediaBrowserServiceCompat$b;-><init>(Landroidx/media/MediaBrowserServiceCompat;Ljava/lang/String;IILandroidx/media/MediaBrowserServiceCompat$h;)V

    move-object v2, v0

    :cond_58
    iget-object v0, v1, Landroidx/media/MediaBrowserServiceCompat;->d:Lv/a;

    invoke-virtual {v0, v6, v2}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    :try_start_5e
    invoke-interface {v6, v2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_61
    .catch Landroid/os/RemoteException; {:try_start_5e .. :try_end_61} :catch_62

    return-void

    :catch_62
    const-string v0, "MBServiceCompat"

    const-string v1, "IBinder is already dead."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
