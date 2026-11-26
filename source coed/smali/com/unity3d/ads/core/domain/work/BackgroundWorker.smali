###### Class com.unity3d.ads.core.domain.work.BackgroundWorker (com.unity3d.ads.core.domain.work.BackgroundWorker)
.class public final Lcom/unity3d/ads/core/domain/work/BackgroundWorker;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lcom/unity3d/ads/core/domain/work/BackgroundWorker$Companion;

.field public static final TAG:Ljava/lang/String; = "UnityAdsBackgroundWorker"


# instance fields
.field private final workManager:Lk2/q;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/unity3d/ads/core/domain/work/BackgroundWorker$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/unity3d/ads/core/domain/work/BackgroundWorker$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lcom/unity3d/ads/core/domain/work/BackgroundWorker;->Companion:Lcom/unity3d/ads/core/domain/work/BackgroundWorker$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ll2/j;->c(Landroid/content/Context;)Ll2/j;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/ads/core/domain/work/BackgroundWorker;->workManager:Lk2/q;

    return-void
.end method


# virtual methods
.method public final getWorkManager()Lk2/q;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/core/domain/work/BackgroundWorker;->workManager:Lk2/q;

    return-object v0
.end method

.method public final invoke(Lcom/unity3d/ads/core/domain/work/UniversalRequestWorkerData;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/unity3d/ads/core/domain/work/UniversalRequestJob;",
            ">(",
            "Lcom/unity3d/ads/core/domain/work/UniversalRequestWorkerData;",
            ")V"
        }
    .end annotation

    new-instance v0, Lk2/m$a;

    const-class v1, Landroidx/work/ListenableWorker;

    invoke-direct {v0, v1}, Lk2/m$a;-><init>(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lcom/unity3d/ads/core/domain/work/UniversalRequestWorkerData;->invoke()Landroidx/work/b;

    move-result-object p1

    iget-object v1, v0, Lk2/r$a;->b:Lt2/p;

    iput-object p1, v1, Lt2/p;->e:Landroidx/work/b;

    const-string p1, "UnityAdsBackgroundWorker"

    iget-object v1, v0, Lk2/r$a;->c:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lk2/r$a;->a()Lk2/m;

    move-result-object p1

    invoke-virtual {p0}, Lcom/unity3d/ads/core/domain/work/BackgroundWorker;->getWorkManager()Lk2/q;

    move-result-object v0

    invoke-virtual {v0, p1}, Lk2/q;->a(Lk2/r;)V

    return-void
.end method

###### Class com.unity3d.ads.core.domain.work.BackgroundWorker.Companion (com.unity3d.ads.core.domain.work.BackgroundWorker$Companion)
.class public final Lcom/unity3d/ads/core/domain/work/BackgroundWorker$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lcom/unity3d/ads/core/domain/work/BackgroundWorker$Companion;-><init>()V

    return-void
.end method
