###### Class com.unity3d.ads.core.extensions.TimeExtensionsKt (com.unity3d.ads.core.extensions.TimeExtensionsKt)
.class public final Lcom/unity3d/ads/core/extensions/TimeExtensionsKt;
.super Ljava/lang/Object;


# direct methods
.method public static final elapsedMillis(Lyc/f;)D
    .registers 3

    invoke-interface {p0}, Lyc/f;->a()J

    move-result-wide v0

    sget-object p0, Lyc/d;->c:Lyc/d;

    invoke-static {v0, v1, p0}, Lyc/b;->f(JLyc/d;)D

    move-result-wide v0

    return-wide v0
.end method
