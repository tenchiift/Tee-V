###### Class com.applovin.impl.n9 (com.applovin.impl.n9)
.class public final synthetic Lcom/applovin/impl/n9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/u2$a;
.implements Lq/a;


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Lcom/applovin/impl/n9;->a:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/n9;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/n9;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/g7;

    iget-object v1, p0, Lcom/applovin/impl/n9;->b:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/sdk/l;

    invoke-static {v0, v1, p1, p2}, Lcom/applovin/impl/g7;->a(Lcom/applovin/impl/g7;Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V

    return-void
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/n9;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    iget-object v1, p0, Lcom/applovin/impl/n9;->b:Ljava/lang/Object;

    check-cast v1, Landroid/view/MotionEvent;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, v1, p1}, Lcom/applovin/impl/sdk/ad/b;->s(Lcom/applovin/impl/sdk/ad/b;Landroid/view/MotionEvent;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
