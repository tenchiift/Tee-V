###### Class androidx.media.n (androidx.media.n)
.class public final Landroidx/media/n;
.super Landroid/media/VolumeProvider;


# instance fields
.field public final synthetic a:Landroidx/media/p;


# direct methods
.method public constructor <init>(Landroidx/media/p;IIILjava/lang/String;)V
    .registers 6

    iput-object p1, p0, Landroidx/media/n;->a:Landroidx/media/p;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/media/VolumeProvider;-><init>(IIILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final onAdjustVolume(I)V
    .registers 5

    iget-object v0, p0, Landroidx/media/n;->a:Landroidx/media/p;

    check-cast v0, Landroidx/mediarouter/media/a0;

    iget-object v1, v0, Landroidx/mediarouter/media/a0;->f:Landroidx/mediarouter/media/w$d$d;

    iget-object v1, v1, Landroidx/mediarouter/media/w$d$d;->c:Landroidx/mediarouter/media/w$d;

    iget-object v1, v1, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    new-instance v2, Landroidx/mediarouter/media/z;

    invoke-direct {v2, v0, p1}, Landroidx/mediarouter/media/z;-><init>(Landroidx/mediarouter/media/a0;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final onSetVolumeTo(I)V
    .registers 5

    iget-object v0, p0, Landroidx/media/n;->a:Landroidx/media/p;

    check-cast v0, Landroidx/mediarouter/media/a0;

    iget-object v1, v0, Landroidx/mediarouter/media/a0;->f:Landroidx/mediarouter/media/w$d$d;

    iget-object v1, v1, Landroidx/mediarouter/media/w$d$d;->c:Landroidx/mediarouter/media/w$d;

    iget-object v1, v1, Landroidx/mediarouter/media/w$d;->k:Landroidx/mediarouter/media/w$d$c;

    new-instance v2, Landroidx/mediarouter/media/y;

    invoke-direct {v2, v0, p1}, Landroidx/mediarouter/media/y;-><init>(Landroidx/mediarouter/media/a0;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
