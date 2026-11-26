###### Class com.applovin.impl.v3 (com.applovin.impl.v3)
.class public Lcom/applovin/impl/v3;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/applovin/impl/v3$a;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/v3$a;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/v3;->a:Lcom/applovin/impl/v3$a;

    iput-object p2, p0, Lcom/applovin/impl/v3;->b:Ljava/lang/String;

    return-void
.end method

.method public static a(Lcom/applovin/impl/a3;)Lcom/applovin/impl/v3;
    .registers 4

    invoke-virtual {p0}, Lcom/applovin/impl/a3;->T()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/applovin/impl/a3;->getFormat()Lcom/applovin/mediation/MaxAdFormat;

    move-result-object p0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1c

    if-nez p0, :cond_11

    goto :goto_1c

    :cond_11
    new-instance v1, Lcom/applovin/impl/s3;

    new-instance v2, Lcom/applovin/impl/l3;

    invoke-direct {v2, v0, p0}, Lcom/applovin/impl/l3;-><init>(Ljava/lang/String;Lcom/applovin/mediation/MaxAdFormat;)V

    invoke-direct {v1, v2}, Lcom/applovin/impl/s3;-><init>(Lcom/applovin/impl/l3;)V

    return-object v1

    :cond_1c
    :goto_1c
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Lcom/applovin/mediation/MaxAdFormat;)Lcom/applovin/impl/v3;
    .registers 3

    invoke-virtual {p0}, Lcom/applovin/mediation/MaxAdFormat;->getLabel()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    :cond_c
    new-instance v0, Lcom/applovin/impl/v3;

    sget-object v1, Lcom/applovin/impl/v3$a;->b:Lcom/applovin/impl/v3$a;

    invoke-direct {v0, v1, p0}, Lcom/applovin/impl/v3;-><init>(Lcom/applovin/impl/v3$a;Ljava/lang/String;)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Lcom/applovin/impl/v3;
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    new-instance v0, Lcom/applovin/impl/v3;

    sget-object v1, Lcom/applovin/impl/v3$a;->a:Lcom/applovin/impl/v3$a;

    invoke-direct {v0, v1, p0}, Lcom/applovin/impl/v3;-><init>(Lcom/applovin/impl/v3$a;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public a()Lcom/applovin/impl/v3$a;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/v3;->a:Lcom/applovin/impl/v3$a;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/v3;->b:Ljava/lang/String;

    return-object v0
.end method

###### Class com.applovin.impl.v3.a (com.applovin.impl.v3$a)
.class public final enum Lcom/applovin/impl/v3$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/v3$a;

.field public static final enum b:Lcom/applovin/impl/v3$a;

.field public static final enum c:Lcom/applovin/impl/v3$a;

.field private static final synthetic d:[Lcom/applovin/impl/v3$a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/v3$a;

    const-string v1, "AD_UNIT_ID"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/v3$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/v3$a;->a:Lcom/applovin/impl/v3$a;

    new-instance v0, Lcom/applovin/impl/v3$a;

    const-string v1, "AD_FORMAT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/v3$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/v3$a;->b:Lcom/applovin/impl/v3$a;

    new-instance v0, Lcom/applovin/impl/v3$a;

    const-string v1, "AD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/v3$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/v3$a;->c:Lcom/applovin/impl/v3$a;

    invoke-static {}, Lcom/applovin/impl/v3$a;->a()[Lcom/applovin/impl/v3$a;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/v3$a;->d:[Lcom/applovin/impl/v3$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/v3$a;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/applovin/impl/v3$a;

    sget-object v1, Lcom/applovin/impl/v3$a;->a:Lcom/applovin/impl/v3$a;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/v3$a;->b:Lcom/applovin/impl/v3$a;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/v3$a;->c:Lcom/applovin/impl/v3$a;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/v3$a;
    .registers 2

    const-class v0, Lcom/applovin/impl/v3$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/v3$a;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/v3$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/v3$a;->d:[Lcom/applovin/impl/v3$a;

    invoke-virtual {v0}, [Lcom/applovin/impl/v3$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/v3$a;

    return-object v0
.end method
