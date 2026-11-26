###### Class com.unity3d.services.core.domain.SDKDispatchers (com.unity3d.services.core.domain.SDKDispatchers)
.class public final Lcom/unity3d/services/core/domain/SDKDispatchers;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/services/core/domain/ISDKDispatchers;


# instance fields
.field private final default:Lzc/y;

.field private final io:Lzc/y;

.field private final main:Lzc/y;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lzc/r0;->b:Lgd/b;

    iput-object v0, p0, Lcom/unity3d/services/core/domain/SDKDispatchers;->io:Lzc/y;

    sget-object v0, Lzc/r0;->a:Lgd/c;

    iput-object v0, p0, Lcom/unity3d/services/core/domain/SDKDispatchers;->default:Lzc/y;

    sget-object v0, Led/r;->a:Lad/g;

    iput-object v0, p0, Lcom/unity3d/services/core/domain/SDKDispatchers;->main:Lzc/y;

    return-void
.end method


# virtual methods
.method public getDefault()Lzc/y;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/services/core/domain/SDKDispatchers;->default:Lzc/y;

    return-object v0
.end method

.method public getIo()Lzc/y;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/services/core/domain/SDKDispatchers;->io:Lzc/y;

    return-object v0
.end method

.method public getMain()Lzc/y;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/services/core/domain/SDKDispatchers;->main:Lzc/y;

    return-object v0
.end method
