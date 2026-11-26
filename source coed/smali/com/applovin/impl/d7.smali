###### Class com.applovin.impl.d7 (com.applovin.impl.d7)
.class public Lcom/applovin/impl/d7;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/applovin/impl/d7$a;

.field private final b:Ljava/lang/Integer;

.field private final c:Ljava/lang/String;

.field private final d:Ljava/lang/String;

.field private e:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/applovin/impl/d7;->d:Ljava/lang/String;

    sget-object p2, Lcom/applovin/impl/d7$a;->c:Lcom/applovin/impl/d7$a;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    const-string v0, "type"

    invoke-static {p1, v0, p2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result p2

    invoke-static {p2}, Lcom/applovin/impl/d7$a;->a(I)Lcom/applovin/impl/d7$a;

    move-result-object p2

    iput-object p2, p0, Lcom/applovin/impl/d7;->a:Lcom/applovin/impl/d7$a;

    const-string p2, "id"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getInteger(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/applovin/impl/d7;->b:Ljava/lang/Integer;

    const-string p2, "name"

    invoke-static {p1, p2, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/d7;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d7;->e:Ljava/lang/Boolean;

    return-object v0
.end method

.method public a(Ljava/lang/Boolean;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/d7;->e:Ljava/lang/Boolean;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d7;->d:Ljava/lang/String;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d7;->c:Ljava/lang/String;

    return-object v0
.end method

.method public d()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d7;->b:Ljava/lang/Integer;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/d7;->e:Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_9
    invoke-static {}, Lcom/applovin/impl/q0;->b()Lcom/applovin/impl/q0$a;

    move-result-object v0

    invoke-static {}, Lcom/applovin/impl/sdk/l;->p()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/applovin/impl/q0$a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    :goto_15
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/applovin/impl/d7;->d:Ljava/lang/String;

    const-string v3, " - "

    invoke-static {v1, v2, v3, v0}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public f()Lcom/applovin/impl/d7$a;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d7;->a:Lcom/applovin/impl/d7$a;

    return-object v0
.end method

###### Class com.applovin.impl.d7.a (com.applovin.impl.d7$a)
.class public final enum Lcom/applovin/impl/d7$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/d7$a;

.field public static final enum b:Lcom/applovin/impl/d7$a;

.field public static final enum c:Lcom/applovin/impl/d7$a;

.field private static final synthetic d:[Lcom/applovin/impl/d7$a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/d7$a;

    const-string v1, "TCF_VENDOR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/d7$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/d7$a;->a:Lcom/applovin/impl/d7$a;

    new-instance v0, Lcom/applovin/impl/d7$a;

    const-string v1, "ATP_NETWORK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/d7$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/d7$a;->b:Lcom/applovin/impl/d7$a;

    new-instance v0, Lcom/applovin/impl/d7$a;

    const-string v1, "OTHER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/d7$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/d7$a;->c:Lcom/applovin/impl/d7$a;

    invoke-static {}, Lcom/applovin/impl/d7$a;->a()[Lcom/applovin/impl/d7$a;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/d7$a;->d:[Lcom/applovin/impl/d7$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic a(I)Lcom/applovin/impl/d7$a;
    .registers 1

    invoke-static {p0}, Lcom/applovin/impl/d7$a;->b(I)Lcom/applovin/impl/d7$a;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic a()[Lcom/applovin/impl/d7$a;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/applovin/impl/d7$a;

    sget-object v1, Lcom/applovin/impl/d7$a;->a:Lcom/applovin/impl/d7$a;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/d7$a;->b:Lcom/applovin/impl/d7$a;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/d7$a;->c:Lcom/applovin/impl/d7$a;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method private static b(I)Lcom/applovin/impl/d7$a;
    .registers 2

    if-eqz p0, :cond_b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    sget-object p0, Lcom/applovin/impl/d7$a;->c:Lcom/applovin/impl/d7$a;

    return-object p0

    :cond_8
    sget-object p0, Lcom/applovin/impl/d7$a;->b:Lcom/applovin/impl/d7$a;

    return-object p0

    :cond_b
    sget-object p0, Lcom/applovin/impl/d7$a;->a:Lcom/applovin/impl/d7$a;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/d7$a;
    .registers 2

    const-class v0, Lcom/applovin/impl/d7$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/d7$a;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/d7$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/d7$a;->d:[Lcom/applovin/impl/d7$a;

    invoke-virtual {v0}, [Lcom/applovin/impl/d7$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/d7$a;

    return-object v0
.end method
