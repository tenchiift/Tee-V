###### Class com.unity3d.services.core.configuration.PrivacyCallError (com.unity3d.services.core.configuration.PrivacyCallError)
.class public final enum Lcom/unity3d/services/core/configuration/PrivacyCallError;
.super Ljava/lang/Enum;


# static fields
.field private static final synthetic $VALUES:[Lcom/unity3d/services/core/configuration/PrivacyCallError;

.field public static final enum LOCKED_423:Lcom/unity3d/services/core/configuration/PrivacyCallError;

.field public static final enum NETWORK_ISSUE:Lcom/unity3d/services/core/configuration/PrivacyCallError;


# direct methods
.method private static final synthetic $values()[Lcom/unity3d/services/core/configuration/PrivacyCallError;
    .registers 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/unity3d/services/core/configuration/PrivacyCallError;

    sget-object v1, Lcom/unity3d/services/core/configuration/PrivacyCallError;->NETWORK_ISSUE:Lcom/unity3d/services/core/configuration/PrivacyCallError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/unity3d/services/core/configuration/PrivacyCallError;->LOCKED_423:Lcom/unity3d/services/core/configuration/PrivacyCallError;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/unity3d/services/core/configuration/PrivacyCallError;

    const-string v1, "NETWORK_ISSUE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/unity3d/services/core/configuration/PrivacyCallError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/services/core/configuration/PrivacyCallError;->NETWORK_ISSUE:Lcom/unity3d/services/core/configuration/PrivacyCallError;

    new-instance v0, Lcom/unity3d/services/core/configuration/PrivacyCallError;

    const-string v1, "LOCKED_423"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/unity3d/services/core/configuration/PrivacyCallError;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/unity3d/services/core/configuration/PrivacyCallError;->LOCKED_423:Lcom/unity3d/services/core/configuration/PrivacyCallError;

    invoke-static {}, Lcom/unity3d/services/core/configuration/PrivacyCallError;->$values()[Lcom/unity3d/services/core/configuration/PrivacyCallError;

    move-result-object v0

    sput-object v0, Lcom/unity3d/services/core/configuration/PrivacyCallError;->$VALUES:[Lcom/unity3d/services/core/configuration/PrivacyCallError;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/unity3d/services/core/configuration/PrivacyCallError;
    .registers 2

    const-class v0, Lcom/unity3d/services/core/configuration/PrivacyCallError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/unity3d/services/core/configuration/PrivacyCallError;

    return-object p0
.end method

.method public static values()[Lcom/unity3d/services/core/configuration/PrivacyCallError;
    .registers 1

    sget-object v0, Lcom/unity3d/services/core/configuration/PrivacyCallError;->$VALUES:[Lcom/unity3d/services/core/configuration/PrivacyCallError;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/unity3d/services/core/configuration/PrivacyCallError;

    return-object v0
.end method
