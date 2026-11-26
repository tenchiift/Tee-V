###### Class com.applovin.impl.q0 (com.applovin.impl.q0)
.class public abstract Lcom/applovin/impl/q0;
.super Ljava/lang/Object;


# static fields
.field private static final a:Lcom/applovin/impl/q0$a;

.field private static final b:Lcom/applovin/impl/q0$a;

.field private static final c:Lcom/applovin/impl/q0$a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/q0$a;

    sget-object v1, Lcom/applovin/impl/b5;->r:Lcom/applovin/impl/b5;

    const-string v2, "Age Restricted User"

    invoke-direct {v0, v2, v1}, Lcom/applovin/impl/q0$a;-><init>(Ljava/lang/String;Lcom/applovin/impl/b5;)V

    sput-object v0, Lcom/applovin/impl/q0;->a:Lcom/applovin/impl/q0$a;

    new-instance v0, Lcom/applovin/impl/q0$a;

    sget-object v1, Lcom/applovin/impl/b5;->q:Lcom/applovin/impl/b5;

    const-string v2, "Has User Consent"

    invoke-direct {v0, v2, v1}, Lcom/applovin/impl/q0$a;-><init>(Ljava/lang/String;Lcom/applovin/impl/b5;)V

    sput-object v0, Lcom/applovin/impl/q0;->b:Lcom/applovin/impl/q0$a;

    new-instance v0, Lcom/applovin/impl/q0$a;

    sget-object v1, Lcom/applovin/impl/b5;->s:Lcom/applovin/impl/b5;

    const-string v2, "\"Do Not Sell\""

    invoke-direct {v0, v2, v1}, Lcom/applovin/impl/q0$a;-><init>(Ljava/lang/String;Lcom/applovin/impl/b5;)V

    sput-object v0, Lcom/applovin/impl/q0;->c:Lcom/applovin/impl/q0$a;

    return-void
.end method

.method public static a()Lcom/applovin/impl/q0$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/q0;->c:Lcom/applovin/impl/q0$a;

    return-object v0
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/applovin/impl/q0;->b:Lcom/applovin/impl/q0$a;

    invoke-static {v1, p0}, Lcom/applovin/impl/q0;->a(Lcom/applovin/impl/q0$a;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/applovin/impl/q0;->c:Lcom/applovin/impl/q0$a;

    invoke-static {v1, p0}, Lcom/applovin/impl/q0;->a(Lcom/applovin/impl/q0$a;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Lcom/applovin/impl/q0$a;Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/applovin/impl/q0$a;->a(Lcom/applovin/impl/q0$a;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/applovin/impl/q0$a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Lcom/applovin/impl/b5;Ljava/lang/Boolean;Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p2, :cond_17

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to update compliance value for key: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AppLovinSdk"

    invoke-static {p1, p0}, Lcom/applovin/impl/sdk/p;->h(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_17
    const/4 v1, 0x0

    :try_start_18
    invoke-static {p0, v1, p2}, Lcom/applovin/impl/c5;->a(Lcom/applovin/impl/b5;Ljava/lang/Object;Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-static {p0, p1, p2}, Lcom/applovin/impl/c5;->b(Lcom/applovin/impl/b5;Ljava/lang/Object;Landroid/content/Context;)V
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_29

    const/4 p0, 0x1

    if-eqz v1, :cond_28

    if-eq v1, p1, :cond_27

    return p0

    :cond_27
    return v0

    :cond_28
    return p0

    :catchall_29
    move-exception p0

    const-string p1, "Unable to update compliance"

    const-string p2, "ComplianceManager"

    invoke-static {p2, p1, p0}, Lcom/applovin/impl/sdk/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    sget-object p1, Lcom/applovin/impl/sdk/l;->E0:Lcom/applovin/impl/sdk/l;

    if-eqz p1, :cond_3e

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->E()Lcom/applovin/impl/s1;

    move-result-object p1

    const-string v1, "updateCompliance"

    invoke-virtual {p1, p2, v1, p0}, Lcom/applovin/impl/s1;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3e
    return v0
.end method

.method public static a(ZLandroid/content/Context;)Z
    .registers 3

    sget-object v0, Lcom/applovin/impl/b5;->s:Lcom/applovin/impl/b5;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v0, p0, p1}, Lcom/applovin/impl/q0;->a(Lcom/applovin/impl/b5;Ljava/lang/Boolean;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static b()Lcom/applovin/impl/q0$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/q0;->b:Lcom/applovin/impl/q0$a;

    return-object v0
.end method

.method public static b(ZLandroid/content/Context;)Z
    .registers 3

    sget-object v0, Lcom/applovin/impl/b5;->q:Lcom/applovin/impl/b5;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v0, p0, p1}, Lcom/applovin/impl/q0;->a(Lcom/applovin/impl/b5;Ljava/lang/Boolean;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static c()Lcom/applovin/impl/q0$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/q0;->a:Lcom/applovin/impl/q0$a;

    return-object v0
.end method

###### Class com.applovin.impl.q0.a (com.applovin.impl.q0$a)
.class public Lcom/applovin/impl/q0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:Lcom/applovin/impl/b5;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/applovin/impl/b5;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/q0$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/applovin/impl/q0$a;->b:Lcom/applovin/impl/b5;

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/q0$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/q0$a;->a:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/q0$a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public a(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/applovin/impl/q0$a;->b(Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    const-string p1, "No value set"

    return-object p1
.end method

.method public b(Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_19

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get value for key: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/q0$a;->b:Lcom/applovin/impl/b5;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "AppLovinSdk"

    invoke-static {v1, p1}, Lcom/applovin/impl/sdk/p;->h(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_19
    iget-object v1, p0, Lcom/applovin/impl/q0$a;->b:Lcom/applovin/impl/b5;

    invoke-static {v1, v0, p1}, Lcom/applovin/impl/c5;->a(Lcom/applovin/impl/b5;Ljava/lang/Object;Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method
