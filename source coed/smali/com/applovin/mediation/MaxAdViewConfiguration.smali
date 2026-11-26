###### Class com.applovin.mediation.MaxAdViewConfiguration (com.applovin.mediation.MaxAdViewConfiguration)
.class public abstract Lcom/applovin/mediation/MaxAdViewConfiguration;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder()Lcom/applovin/mediation/MaxAdViewConfiguration$Builder;
    .registers 1

    new-instance v0, Lcom/applovin/impl/mediation/MaxAdViewConfigurationImpl$BuilderImpl;

    invoke-direct {v0}, Lcom/applovin/impl/mediation/MaxAdViewConfigurationImpl$BuilderImpl;-><init>()V

    return-object v0
.end method


# virtual methods
.method public abstract getAdaptiveType()Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;
.end method

.method public abstract getAdaptiveWidth()I
.end method

.method public abstract getInlineMaximumHeight()I
.end method

###### Class com.applovin.mediation.MaxAdViewConfiguration.AdaptiveType (com.applovin.mediation.MaxAdViewConfiguration$AdaptiveType)
.class public final enum Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AdaptiveType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ANCHORED:Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

.field public static final enum INLINE:Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

.field public static final enum NONE:Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

.field private static final synthetic b:[Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    const/4 v1, 0x0

    const-string v2, "none"

    const-string v3, "NONE"

    invoke-direct {v0, v3, v1, v2}, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->NONE:Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    new-instance v0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    const/4 v1, 0x1

    const-string v2, "anchored"

    const-string v3, "ANCHORED"

    invoke-direct {v0, v3, v1, v2}, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->ANCHORED:Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    new-instance v0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    const/4 v1, 0x2

    const-string v2, "inline"

    const-string v3, "INLINE"

    invoke-direct {v0, v3, v1, v2}, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->INLINE:Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    invoke-static {}, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->a()[Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    move-result-object v0

    sput-object v0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->b:[Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->a:Ljava/lang/String;

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    sget-object v1, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->NONE:Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->ANCHORED:Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->INLINE:Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;
    .registers 2

    const-class v0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    return-object p0
.end method

.method public static values()[Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;
    .registers 1

    sget-object v0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->b:[Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    invoke-virtual {v0}, [Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;->a:Ljava/lang/String;

    return-object v0
.end method

###### Class com.applovin.mediation.MaxAdViewConfiguration.Builder (com.applovin.mediation.MaxAdViewConfiguration$Builder)
.class public interface abstract Lcom/applovin/mediation/MaxAdViewConfiguration$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Builder"
.end annotation


# virtual methods
.method public abstract build()Lcom/applovin/mediation/MaxAdViewConfiguration;
.end method

.method public abstract setAdaptiveType(Lcom/applovin/mediation/MaxAdViewConfiguration$AdaptiveType;)Lcom/applovin/mediation/MaxAdViewConfiguration$Builder;
.end method

.method public abstract setAdaptiveWidth(I)Lcom/applovin/mediation/MaxAdViewConfiguration$Builder;
.end method

.method public abstract setInlineMaximumHeight(I)Lcom/applovin/mediation/MaxAdViewConfiguration$Builder;
.end method
