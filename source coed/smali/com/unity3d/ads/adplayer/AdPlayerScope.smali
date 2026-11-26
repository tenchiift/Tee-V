###### Class com.unity3d.ads.adplayer.AdPlayerScope (com.unity3d.ads.adplayer.AdPlayerScope)
.class public final Lcom/unity3d/ads/adplayer/AdPlayerScope;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/c0;


# instance fields
.field private final synthetic $$delegate_0:Lzc/c0;

.field private final defaultDispatcher:Lzc/y;

.field private final sdkErrorHandler:Lzc/z;


# direct methods
.method public constructor <init>(Lzc/y;Lzc/z;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/ads/adplayer/AdPlayerScope;->defaultDispatcher:Lzc/y;

    iput-object p2, p0, Lcom/unity3d/ads/adplayer/AdPlayerScope;->sdkErrorHandler:Lzc/z;

    invoke-virtual {p1, p2}, Lgc/a;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    invoke-static {p1}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/ads/adplayer/AdPlayerScope;->$$delegate_0:Lzc/c0;

    return-void
.end method


# virtual methods
.method public getCoroutineContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/adplayer/AdPlayerScope;->$$delegate_0:Lzc/c0;

    invoke-interface {v0}, Lzc/c0;->getCoroutineContext()Lgc/f;

    move-result-object v0

    return-object v0
.end method
