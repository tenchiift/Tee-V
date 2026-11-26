###### Class com.unity3d.ads.ShowConfiguration (com.unity3d.ads.ShowConfiguration)
.class public final Lcom/unity3d/ads/ShowConfiguration;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unity3d/ads/ShowConfiguration$Builder;
    }
.end annotation


# instance fields
.field private final customRewardString:Ljava/lang/String;

.field private final extras:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/ads/ShowConfiguration;->customRewardString:Ljava/lang/String;

    iput-object p2, p0, Lcom/unity3d/ads/ShowConfiguration;->extras:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/g;)V
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_5

    const/4 p1, 0x0

    :cond_5
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    sget-object p2, Ldc/v;->a:Ldc/v;

    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/unity3d/ads/ShowConfiguration;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/jvm/internal/g;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/unity3d/ads/ShowConfiguration;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public final getCustomRewardString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/ShowConfiguration;->customRewardString:Ljava/lang/String;

    return-object v0
.end method

.method public final getExtras()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/unity3d/ads/ShowConfiguration;->extras:Ljava/util/Map;

    return-object v0
.end method

###### Class com.unity3d.ads.ShowConfiguration.Builder (com.unity3d.ads.ShowConfiguration$Builder)
.class public final Lcom/unity3d/ads/ShowConfiguration$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private customRewardString:Ljava/lang/String;

.field private extras:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ldc/v;->a:Ldc/v;

    iput-object v0, p0, Lcom/unity3d/ads/ShowConfiguration$Builder;->extras:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final build()Lcom/unity3d/ads/ShowConfiguration;
    .registers 5

    new-instance v0, Lcom/unity3d/ads/ShowConfiguration;

    iget-object v1, p0, Lcom/unity3d/ads/ShowConfiguration$Builder;->customRewardString:Ljava/lang/String;

    iget-object v2, p0, Lcom/unity3d/ads/ShowConfiguration$Builder;->extras:Ljava/util/Map;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/unity3d/ads/ShowConfiguration;-><init>(Ljava/lang/String;Ljava/util/Map;Lkotlin/jvm/internal/g;)V

    return-object v0
.end method

.method public final withCustomRewardString(Ljava/lang/String;)Lcom/unity3d/ads/ShowConfiguration$Builder;
    .registers 2

    iput-object p1, p0, Lcom/unity3d/ads/ShowConfiguration$Builder;->customRewardString:Ljava/lang/String;

    return-object p0
.end method

.method public final withExtras(Ljava/util/Map;)Lcom/unity3d/ads/ShowConfiguration$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/unity3d/ads/ShowConfiguration$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/unity3d/ads/ShowConfiguration$Builder;->extras:Ljava/util/Map;

    return-object p0
.end method
