###### Class com.unity3d.ads.adplayer.FullscreenAdPlayer (com.unity3d.ads.adplayer.FullscreenAdPlayer)
.class public interface abstract Lcom/unity3d/ads/adplayer/FullscreenAdPlayer;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/ads/adplayer/AdPlayer;

###### Class com.unity3d.ads.adplayer.FullscreenAdPlayer.DefaultImpls (com.unity3d.ads.adplayer.FullscreenAdPlayer$DefaultImpls)
.class public final Lcom/unity3d/ads/adplayer/FullscreenAdPlayer$DefaultImpls;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static destroy(Lcom/unity3d/ads/adplayer/FullscreenAdPlayer;Lgc/d;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/ads/adplayer/FullscreenAdPlayer;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/unity3d/ads/adplayer/AdPlayer$DefaultImpls;->destroy(Lcom/unity3d/ads/adplayer/AdPlayer;Lgc/d;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p0, p1, :cond_9

    return-object p0

    :cond_9
    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0
.end method

.method public static show(Lcom/unity3d/ads/adplayer/FullscreenAdPlayer;Lcom/unity3d/ads/adplayer/ShowOptions;)V
    .registers 2

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    return-void
.end method
