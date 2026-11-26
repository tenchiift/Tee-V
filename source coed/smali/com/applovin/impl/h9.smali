###### Class com.applovin.impl.h9 (com.applovin.impl.h9)
.class public final synthetic Lcom/applovin/impl/h9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/u2$a;
.implements Lcom/applovin/impl/d$b;


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Lcom/applovin/impl/h9;->a:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/h9;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;)V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/h9;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n;

    iget-object v1, p0, Lcom/applovin/impl/h9;->b:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/sdk/l;

    check-cast p1, Lcom/applovin/mediation/MaxDebuggerAdUnitDetailActivity;

    invoke-static {v0, v1, p1}, Lcom/applovin/impl/q;->c(Lcom/applovin/impl/n;Lcom/applovin/impl/sdk/l;Lcom/applovin/mediation/MaxDebuggerAdUnitDetailActivity;)V

    return-void
.end method

.method public a(Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/h9;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/g0;

    iget-object v1, p0, Lcom/applovin/impl/h9;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-static {v0, v1, p1, p2}, Lcom/applovin/impl/g0;->a(Lcom/applovin/impl/g0;Ljava/util/List;Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V

    return-void
.end method
