###### Class androidx.mediarouter.media.h0 (androidx.mediarouter.media.h0)
.class public final Landroidx/mediarouter/media/h0;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/Object;)I
    .registers 1

    check-cast p0, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {p0}, Landroid/media/MediaRouter$RouteInfo;->getDeviceType()I

    move-result p0

    return p0
.end method
