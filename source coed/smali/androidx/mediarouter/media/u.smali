###### Class androidx.mediarouter.media.u (androidx.mediarouter.media.u)
.class public final Landroidx/mediarouter/media/u;
.super Landroidx/mediarouter/media/w$c;


# instance fields
.field public final synthetic a:Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

.field public final synthetic b:Landroid/content/Intent;

.field public final synthetic c:Landroid/os/Messenger;

.field public final synthetic d:I

.field public final synthetic e:Landroidx/mediarouter/media/MediaRouteProviderService$c;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/MediaRouteProviderService$c;Landroidx/mediarouter/media/MediaRouteProviderService$c$a;ILandroid/content/Intent;Landroid/os/Messenger;I)V
    .registers 7

    iput-object p1, p0, Landroidx/mediarouter/media/u;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    iput-object p2, p0, Landroidx/mediarouter/media/u;->a:Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    iput-object p4, p0, Landroidx/mediarouter/media/u;->b:Landroid/content/Intent;

    iput-object p5, p0, Landroidx/mediarouter/media/u;->c:Landroid/os/Messenger;

    iput p6, p0, Landroidx/mediarouter/media/u;->d:I

    invoke-direct {p0}, Landroidx/mediarouter/media/w$c;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 16

    sget-boolean v0, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Landroidx/mediarouter/media/u;->a:Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    iget-object v0, p0, Landroidx/mediarouter/media/u;->b:Landroid/content/Intent;

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_11
    iget-object v0, p0, Landroidx/mediarouter/media/u;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    iget-object v1, p0, Landroidx/mediarouter/media/u;->c:Landroid/os/Messenger;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d(Landroid/os/Messenger;)I

    move-result v0

    if-ltz v0, :cond_3e

    if-eqz p2, :cond_32

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v0, "error"

    invoke-virtual {v6, v0, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget v3, p0, Landroidx/mediarouter/media/u;->d:I

    const/4 v4, 0x0

    iget-object v1, p0, Landroidx/mediarouter/media/u;->c:Landroid/os/Messenger;

    const/4 v2, 0x4

    move-object v5, p1

    invoke-static/range {v1 .. v6}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    return-void

    :cond_32
    move-object v5, p1

    const/4 v10, 0x0

    const/4 v12, 0x0

    iget-object v7, p0, Landroidx/mediarouter/media/u;->c:Landroid/os/Messenger;

    const/4 v8, 0x4

    iget v9, p0, Landroidx/mediarouter/media/u;->d:I

    move-object v11, v5

    invoke-static/range {v7 .. v12}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    :cond_3e
    return-void
.end method

.method public final b(Landroid/os/Bundle;)V
    .registers 9

    sget-boolean v0, Landroidx/mediarouter/media/MediaRouteProviderService;->f:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Landroidx/mediarouter/media/u;->a:Landroidx/mediarouter/media/MediaRouteProviderService$c$a;

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    iget-object v0, p0, Landroidx/mediarouter/media/u;->b:Landroid/content/Intent;

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_11
    iget-object v0, p0, Landroidx/mediarouter/media/u;->e:Landroidx/mediarouter/media/MediaRouteProviderService$c;

    iget-object v1, p0, Landroidx/mediarouter/media/u;->c:Landroid/os/Messenger;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/MediaRouteProviderService$c;->d(Landroid/os/Messenger;)I

    move-result v0

    if-ltz v0, :cond_26

    const/4 v4, 0x0

    const/4 v6, 0x0

    iget-object v1, p0, Landroidx/mediarouter/media/u;->c:Landroid/os/Messenger;

    const/4 v2, 0x3

    iget v3, p0, Landroidx/mediarouter/media/u;->d:I

    move-object v5, p1

    invoke-static/range {v1 .. v6}, Landroidx/mediarouter/media/MediaRouteProviderService;->f(Landroid/os/Messenger;IIILandroid/os/Bundle;Landroid/os/Bundle;)V

    :cond_26
    return-void
.end method
