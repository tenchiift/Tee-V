###### Class com.applovin.impl.r1 (com.applovin.impl.r1)
.class public Lcom/applovin/impl/r1;
.super Ljava/lang/Object;


# instance fields
.field private final a:J

.field private b:Ljava/lang/String;

.field private c:Lcom/applovin/impl/a3;

.field private d:Lcom/applovin/impl/sdk/ad/b;


# direct methods
.method public constructor <init>(Ljava/lang/Object;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p2, p0, Lcom/applovin/impl/r1;->a:J

    instance-of p2, p1, Lcom/applovin/impl/sdk/ad/b;

    if-eqz p2, :cond_2a

    check-cast p1, Lcom/applovin/impl/sdk/ad/b;

    iput-object p1, p0, Lcom/applovin/impl/r1;->d:Lcom/applovin/impl/sdk/ad/b;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/ad/AppLovinAdImpl;->getAdZone()Lcom/applovin/impl/u;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/u;->d()Lcom/applovin/mediation/MaxAdFormat;

    move-result-object p1

    if-eqz p1, :cond_26

    iget-object p1, p0, Lcom/applovin/impl/r1;->d:Lcom/applovin/impl/sdk/ad/b;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/ad/AppLovinAdImpl;->getAdZone()Lcom/applovin/impl/u;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/u;->d()Lcom/applovin/mediation/MaxAdFormat;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/mediation/MaxAdFormat;->getLabel()Ljava/lang/String;

    move-result-object p1

    goto :goto_27

    :cond_26
    const/4 p1, 0x0

    :goto_27
    iput-object p1, p0, Lcom/applovin/impl/r1;->b:Ljava/lang/String;

    return-void

    :cond_2a
    instance-of p2, p1, Lcom/applovin/impl/a3;

    if-eqz p2, :cond_3c

    check-cast p1, Lcom/applovin/impl/a3;

    iput-object p1, p0, Lcom/applovin/impl/r1;->c:Lcom/applovin/impl/a3;

    invoke-virtual {p1}, Lcom/applovin/impl/a3;->getFormat()Lcom/applovin/mediation/MaxAdFormat;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/mediation/MaxAdFormat;->getLabel()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/r1;->b:Ljava/lang/String;

    :cond_3c
    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r1;->d:Lcom/applovin/impl/sdk/ad/b;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Lcom/applovin/impl/r1;->c:Lcom/applovin/impl/a3;

    return-object v0
.end method

.method public a(Ljava/lang/Object;)V
    .registers 3

    instance-of v0, p1, Lcom/applovin/impl/sdk/ad/b;

    if-eqz v0, :cond_9

    check-cast p1, Lcom/applovin/impl/sdk/ad/b;

    iput-object p1, p0, Lcom/applovin/impl/r1;->d:Lcom/applovin/impl/sdk/ad/b;

    return-void

    :cond_9
    instance-of v0, p1, Lcom/applovin/impl/a3;

    if-eqz v0, :cond_11

    check-cast p1, Lcom/applovin/impl/a3;

    iput-object p1, p0, Lcom/applovin/impl/r1;->c:Lcom/applovin/impl/a3;

    :cond_11
    return-void
.end method

.method public b()J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/r1;->a:J

    return-wide v0
.end method

.method public c()Lcom/applovin/impl/sdk/ad/b;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r1;->d:Lcom/applovin/impl/sdk/ad/b;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r1;->b:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "Unknown"

    return-object v0
.end method

.method public e()Lcom/applovin/impl/a3;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r1;->c:Lcom/applovin/impl/a3;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r1;->d:Lcom/applovin/impl/sdk/ad/b;

    if-eqz v0, :cond_7

    const-string v0, "AppLovin"

    return-object v0

    :cond_7
    iget-object v0, p0, Lcom/applovin/impl/r1;->c:Lcom/applovin/impl/a3;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/applovin/impl/a3;->getNetworkName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_10
    const-string v0, "Unknown"

    return-object v0
.end method
