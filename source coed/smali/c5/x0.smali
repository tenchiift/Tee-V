###### Class c5.x0 (c5.x0)
.class public final synthetic Lc5/x0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lc5/x0;->a:I

    iput-object p1, p0, Lc5/x0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lc5/x0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lc5/x0;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget v0, p0, Lc5/x0;->a:I

    packed-switch v0, :pswitch_data_84

    iget-object v0, p0, Lc5/x0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/y1;

    iget-object v1, p0, Lc5/x0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/b;

    iget-object v2, p0, Lc5/x0;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/impl/u4;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/y1;->m(Lcom/applovin/impl/y1;Lcom/applovin/impl/b;Lcom/applovin/impl/u4;)V

    return-void

    :pswitch_15
    iget-object v0, p0, Lc5/x0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/sdk/AppLovinAdRewardListener;

    iget-object v1, p0, Lc5/x0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    iget-object v2, p0, Lc5/x0;->d:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/v2;->h(Lcom/applovin/sdk/AppLovinAdRewardListener;Lcom/applovin/sdk/AppLovinAd;Ljava/util/Map;)V

    return-void

    :pswitch_25
    iget-object v0, p0, Lc5/x0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/g2;

    iget-object v1, p0, Lc5/x0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/f2;

    iget-object v2, p0, Lc5/x0;->d:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/g2;->b(Lcom/applovin/impl/g2;Lcom/applovin/impl/f2;Ljava/util/List;)V

    return-void

    :pswitch_35
    iget-object v0, p0, Lc5/x0;->b:Ljava/lang/Object;

    check-cast v0, Lc5/y0;

    iget-object v1, p0, Lc5/x0;->c:Ljava/lang/Object;

    check-cast v1, Lq9/r$a;

    iget-object v2, p0, Lc5/x0;->d:Ljava/lang/Object;

    check-cast v2, Lg6/q$a;

    iget-object v0, v0, Lc5/y0;->c:Ld5/a;

    invoke-virtual {v1}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v1

    iget-object v3, v0, Ld5/a;->c:Ld5/a$a;

    iget-object v0, v0, Ld5/a;->f:Lc5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v4

    iput-object v4, v3, Ld5/a$a;->b:Lq9/r;

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6b

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lq9/l0;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg6/q$a;

    iput-object v1, v3, Ld5/a$a;->e:Lg6/q$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v2, v3, Ld5/a$a;->f:Lg6/q$a;

    :cond_6b
    iget-object v1, v3, Ld5/a$a;->d:Lg6/q$a;

    if-nez v1, :cond_7b

    iget-object v1, v3, Ld5/a$a;->b:Lq9/r;

    iget-object v2, v3, Ld5/a$a;->e:Lg6/q$a;

    iget-object v4, v3, Ld5/a$a;->a:Lc5/q1$b;

    invoke-static {v0, v1, v2, v4}, Ld5/a$a;->b(Lc5/e;Lq9/r;Lg6/q$a;Lc5/q1$b;)Lg6/q$a;

    move-result-object v1

    iput-object v1, v3, Ld5/a$a;->d:Lg6/q$a;

    :cond_7b
    invoke-interface {v0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v3, v0}, Ld5/a$a;->d(Lc5/q1;)V

    return-void

    nop

    :pswitch_data_84
    .packed-switch 0x0
        :pswitch_35
        :pswitch_25
        :pswitch_15
    .end packed-switch
.end method
