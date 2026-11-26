###### Class c5.s (c5.s)
.class public final synthetic Lc5/s;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Lcom/applovin/mediation/adapter/MaxAdapter$OnCompletionListener;
.implements Lq/a;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lc5/s;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lc5/s;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->y(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lc5/s;->a:Ljava/lang/Object;

    check-cast v0, Lc5/u0;

    check-cast p1, Lc5/g1$b;

    invoke-interface {p1, v0}, Lc5/g1$b;->k(Lc5/u0;)V

    return-void
.end method

.method public onCompletion(Lcom/applovin/mediation/adapter/MaxAdapter$InitializationStatus;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lc5/s;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/u4;

    invoke-static {v0, p1, p2}, Lcom/applovin/impl/mediation/f;->b(Lcom/applovin/impl/u4;Lcom/applovin/mediation/adapter/MaxAdapter$InitializationStatus;Ljava/lang/String;)V

    return-void
.end method
