###### Class androidx.mediarouter.media.k0 (androidx.mediarouter.media.k0)
.class public final Landroidx/mediarouter/media/k0;
.super Landroid/media/MediaRouter$VolumeCallback;


# instance fields
.field public final a:Landroidx/mediarouter/media/j0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/j0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-direct {p0}, Landroid/media/MediaRouter$VolumeCallback;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/k0;->a:Landroidx/mediarouter/media/j0;

    return-void
.end method


# virtual methods
.method public final onVolumeSetRequest(Landroid/media/MediaRouter$RouteInfo;I)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/k0;->a:Landroidx/mediarouter/media/j0;

    invoke-interface {v0, p1, p2}, Landroidx/mediarouter/media/j0;->c(Landroid/media/MediaRouter$RouteInfo;I)V

    return-void
.end method

.method public final onVolumeUpdateRequest(Landroid/media/MediaRouter$RouteInfo;I)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/k0;->a:Landroidx/mediarouter/media/j0;

    invoke-interface {v0, p1, p2}, Landroidx/mediarouter/media/j0;->b(Landroid/media/MediaRouter$RouteInfo;I)V

    return-void
.end method
