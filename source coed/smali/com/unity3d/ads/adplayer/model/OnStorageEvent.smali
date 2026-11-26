###### Class com.unity3d.ads.adplayer.model.OnStorageEvent (com.unity3d.ads.adplayer.model.OnStorageEvent)
.class public final Lcom/unity3d/ads/adplayer/model/OnStorageEvent;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/ads/adplayer/model/WebViewEvent;


# instance fields
.field private final category:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final parameters:[Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/unity3d/services/core/device/StorageEvent;Lcom/unity3d/services/core/device/StorageManager$StorageType;Ljava/lang/Object;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "STORAGE"

    iput-object v0, p0, Lcom/unity3d/ads/adplayer/model/OnStorageEvent;->category:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/ads/adplayer/model/OnStorageEvent;->name:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const/4 p1, 0x1

    aput-object p3, p2, p1

    iput-object p2, p0, Lcom/unity3d/ads/adplayer/model/OnStorageEvent;->parameters:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getCategory()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/adplayer/model/OnStorageEvent;->category:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/adplayer/model/OnStorageEvent;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getParameters()[Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/adplayer/model/OnStorageEvent;->parameters:[Ljava/lang/Object;

    return-object v0
.end method
