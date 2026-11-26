###### Class com.applovin.impl.qa (com.applovin.impl.qa)
.class public final synthetic Lcom/applovin/impl/qa;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/u2$a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/applovin/impl/sdk/l;

.field public final synthetic c:Lcom/applovin/impl/p3;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/applovin/impl/p;Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/n;)V
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, Lcom/applovin/impl/qa;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/qa;->c:Lcom/applovin/impl/p3;

    iput-object p2, p0, Lcom/applovin/impl/qa;->b:Lcom/applovin/impl/sdk/l;

    iput-object p3, p0, Lcom/applovin/impl/qa;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/applovin/impl/q;Ljava/util/List;Lcom/applovin/impl/sdk/l;)V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Lcom/applovin/impl/qa;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/qa;->c:Lcom/applovin/impl/p3;

    iput-object p2, p0, Lcom/applovin/impl/qa;->d:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/qa;->b:Lcom/applovin/impl/sdk/l;

    return-void
.end method


# virtual methods
.method public final a(Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V
    .registers 6

    iget v0, p0, Lcom/applovin/impl/qa;->a:I

    packed-switch v0, :pswitch_data_22

    iget-object v0, p0, Lcom/applovin/impl/qa;->c:Lcom/applovin/impl/p3;

    check-cast v0, Lcom/applovin/impl/q;

    iget-object v1, p0, Lcom/applovin/impl/qa;->d:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v2, p0, Lcom/applovin/impl/qa;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/applovin/impl/q;->a(Lcom/applovin/impl/q;Ljava/util/List;Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V

    return-void

    :pswitch_13
    iget-object v0, p0, Lcom/applovin/impl/qa;->c:Lcom/applovin/impl/p3;

    check-cast v0, Lcom/applovin/impl/p;

    iget-object v1, p0, Lcom/applovin/impl/qa;->d:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/n;

    iget-object v2, p0, Lcom/applovin/impl/qa;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v0, v2, v1, p1, p2}, Lcom/applovin/impl/p;->a(Lcom/applovin/impl/p;Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/n;Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V

    return-void

    nop

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_13
    .end packed-switch
.end method
