###### Class com.applovin.impl.wa (com.applovin.impl.wa)
.class public final synthetic Lcom/applovin/impl/wa;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/d$b;
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Lcom/applovin/impl/wa;->a:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/wa;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;)V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/wa;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n;

    iget-object v1, p0, Lcom/applovin/impl/wa;->b:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/sdk/l;

    check-cast p1, Lcom/applovin/mediation/MaxDebuggerAdUnitWaterfallsListActivity;

    invoke-static {v0, v1, p1}, Lcom/applovin/impl/q;->b(Lcom/applovin/impl/n;Lcom/applovin/impl/sdk/l;Lcom/applovin/mediation/MaxDebuggerAdUnitWaterfallsListActivity;)V

    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/wa;->a:Ljava/lang/Object;

    check-cast v0, Lc5/g1$e;

    iget-object v1, p0, Lcom/applovin/impl/wa;->b:Ljava/lang/Object;

    check-cast v1, Lc5/g1$e;

    check-cast p1, Lc5/g1$b;

    const/4 v2, 0x4

    invoke-interface {p1, v2}, Lc5/g1$b;->E(I)V

    invoke-interface {p1, v2, v0, v1}, Lc5/g1$b;->P(ILc5/g1$e;Lc5/g1$e;)V

    return-void
.end method
