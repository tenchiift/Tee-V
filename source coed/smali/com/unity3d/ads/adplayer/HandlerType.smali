###### Class com.unity3d.ads.adplayer.HandlerType (com.unity3d.ads.adplayer.HandlerType)
.class public final enum Lcom/unity3d/ads/adplayer/HandlerType;
.super Ljava/lang/Enum;


# static fields
.field private static final synthetic $VALUES:[Lcom/unity3d/ads/adplayer/HandlerType;

.field public static final enum CALLBACK:Lcom/unity3d/ads/adplayer/HandlerType;

.field public static final enum EVENT:Lcom/unity3d/ads/adplayer/HandlerType;

.field public static final enum INVOCATION:Lcom/unity3d/ads/adplayer/HandlerType;


# instance fields
.field private final jsPath:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/unity3d/ads/adplayer/HandlerType;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/unity3d/ads/adplayer/HandlerType;

    sget-object v1, Lcom/unity3d/ads/adplayer/HandlerType;->CALLBACK:Lcom/unity3d/ads/adplayer/HandlerType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/unity3d/ads/adplayer/HandlerType;->INVOCATION:Lcom/unity3d/ads/adplayer/HandlerType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/unity3d/ads/adplayer/HandlerType;->EVENT:Lcom/unity3d/ads/adplayer/HandlerType;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/unity3d/ads/adplayer/HandlerType;

    const/4 v1, 0x0

    const-string v2, "handleCallback"

    const-string v3, "CALLBACK"

    invoke-direct {v0, v3, v1, v2}, Lcom/unity3d/ads/adplayer/HandlerType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/ads/adplayer/HandlerType;->CALLBACK:Lcom/unity3d/ads/adplayer/HandlerType;

    new-instance v0, Lcom/unity3d/ads/adplayer/HandlerType;

    const/4 v1, 0x1

    const-string v2, "handleInvocation"

    const-string v3, "INVOCATION"

    invoke-direct {v0, v3, v1, v2}, Lcom/unity3d/ads/adplayer/HandlerType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/ads/adplayer/HandlerType;->INVOCATION:Lcom/unity3d/ads/adplayer/HandlerType;

    new-instance v0, Lcom/unity3d/ads/adplayer/HandlerType;

    const/4 v1, 0x2

    const-string v2, "handleEvent"

    const-string v3, "EVENT"

    invoke-direct {v0, v3, v1, v2}, Lcom/unity3d/ads/adplayer/HandlerType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/ads/adplayer/HandlerType;->EVENT:Lcom/unity3d/ads/adplayer/HandlerType;

    invoke-static {}, Lcom/unity3d/ads/adplayer/HandlerType;->$values()[Lcom/unity3d/ads/adplayer/HandlerType;

    move-result-object v0

    sput-object v0, Lcom/unity3d/ads/adplayer/HandlerType;->$VALUES:[Lcom/unity3d/ads/adplayer/HandlerType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/unity3d/ads/adplayer/HandlerType;->jsPath:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/unity3d/ads/adplayer/HandlerType;
    .registers 2

    const-class v0, Lcom/unity3d/ads/adplayer/HandlerType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/unity3d/ads/adplayer/HandlerType;

    return-object p0
.end method

.method public static values()[Lcom/unity3d/ads/adplayer/HandlerType;
    .registers 1

    sget-object v0, Lcom/unity3d/ads/adplayer/HandlerType;->$VALUES:[Lcom/unity3d/ads/adplayer/HandlerType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/unity3d/ads/adplayer/HandlerType;

    return-object v0
.end method


# virtual methods
.method public final getJsPath()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/adplayer/HandlerType;->jsPath:Ljava/lang/String;

    return-object v0
.end method
