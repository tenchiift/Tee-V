###### Class com.unity3d.ads.core.data.model.ScarEvent (com.unity3d.ads.core.data.model.ScarEvent)
.class public abstract Lcom/unity3d/ads/core/data/model/ScarEvent;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lcom/unity3d/ads/core/data/model/ScarEvent;-><init>()V

    return-void
.end method

###### Class com.unity3d.ads.core.data.model.ScarEvent.Show (com.unity3d.ads.core.data.model.ScarEvent$Show)
.class public final Lcom/unity3d/ads/core/data/model/ScarEvent$Show;
.super Lcom/unity3d/ads/core/data/model/ScarEvent;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Show"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/unity3d/ads/core/data/model/ScarEvent$Show;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/unity3d/ads/core/data/model/ScarEvent$Show;

    invoke-direct {v0}, Lcom/unity3d/ads/core/data/model/ScarEvent$Show;-><init>()V

    sput-object v0, Lcom/unity3d/ads/core/data/model/ScarEvent$Show;->INSTANCE:Lcom/unity3d/ads/core/data/model/ScarEvent$Show;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/unity3d/ads/core/data/model/ScarEvent;-><init>(Lkotlin/jvm/internal/g;)V

    return-void
.end method
