###### Class com.unity3d.ads.core.data.model.OfferwallShowEvent (com.unity3d.ads.core.data.model.OfferwallShowEvent)
.class public abstract Lcom/unity3d/ads/core/data/model/OfferwallShowEvent;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lcom/unity3d/ads/core/data/model/OfferwallShowEvent;-><init>()V

    return-void
.end method

###### Class com.unity3d.ads.core.data.model.OfferwallShowEvent.Show (com.unity3d.ads.core.data.model.OfferwallShowEvent$Show)
.class public final Lcom/unity3d/ads/core/data/model/OfferwallShowEvent$Show;
.super Lcom/unity3d/ads/core/data/model/OfferwallShowEvent;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Show"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/unity3d/ads/core/data/model/OfferwallShowEvent$Show;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/unity3d/ads/core/data/model/OfferwallShowEvent$Show;

    invoke-direct {v0}, Lcom/unity3d/ads/core/data/model/OfferwallShowEvent$Show;-><init>()V

    sput-object v0, Lcom/unity3d/ads/core/data/model/OfferwallShowEvent$Show;->INSTANCE:Lcom/unity3d/ads/core/data/model/OfferwallShowEvent$Show;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/unity3d/ads/core/data/model/OfferwallShowEvent;-><init>(Lkotlin/jvm/internal/g;)V

    return-void
.end method
