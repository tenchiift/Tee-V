###### Class com.applovin.impl.mediation.p (com.applovin.impl.mediation.p)
.class public final synthetic Lcom/applovin/impl/mediation/p;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/u4$a;
.implements Lcom/applovin/impl/u4$b;


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput-object p1, p0, Lcom/applovin/impl/mediation/p;->a:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/p;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/p;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/mediation/p;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/MediationServiceImpl;

    iget-object v1, p0, Lcom/applovin/impl/mediation/p;->b:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/a3;

    iget-object v2, p0, Lcom/applovin/impl/mediation/p;->c:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/impl/mediation/ads/a$a;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/applovin/impl/mediation/MediationServiceImpl;->d(Lcom/applovin/impl/mediation/MediationServiceImpl;Lcom/applovin/impl/a3;Lcom/applovin/impl/mediation/ads/a$a;Ljava/lang/String;)V

    return-void
.end method

.method public a(ZLjava/lang/Object;Ljava/lang/Object;)V
    .registers 11

    iget-object v0, p0, Lcom/applovin/impl/mediation/p;->a:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/applovin/impl/n8;

    iget-object v0, p0, Lcom/applovin/impl/mediation/p;->b:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/applovin/sdk/AppLovinPostbackListener;

    iget-object v0, p0, Lcom/applovin/impl/mediation/p;->c:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    move-object v5, p2

    check-cast v5, Ljava/lang/String;

    move-object v6, p3

    check-cast v6, Ljava/lang/String;

    move v4, p1

    invoke-static/range {v1 .. v6}, Lcom/applovin/impl/n8;->d(Lcom/applovin/impl/n8;Lcom/applovin/sdk/AppLovinPostbackListener;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
