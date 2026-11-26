###### Class com.applovin.impl.la (com.applovin.impl.la)
.class public final synthetic Lcom/applovin/impl/la;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/applovin/impl/sdk/n;Lcom/applovin/impl/sdk/ad/b;Landroid/content/Context;)V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Lcom/applovin/impl/la;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/la;->c:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/la;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/la;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lcom/applovin/impl/la;->a:I

    iput-object p1, p0, Lcom/applovin/impl/la;->c:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/la;->d:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/la;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/la;->a:I

    iget-object v1, p0, Lcom/applovin/impl/la;->b:Ljava/lang/Object;

    iget-object v2, p0, Lcom/applovin/impl/la;->d:Ljava/lang/Object;

    iget-object v3, p0, Lcom/applovin/impl/la;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_30

    check-cast v3, Le5/l$a;

    check-cast v2, Lcom/google/android/exoplayer2/Format;

    check-cast v1, Lf5/h;

    iget-object v0, v3, Le5/l$a;->b:Le5/l;

    sget v3, Ld7/j0;->a:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, v2, v1}, Le5/l;->N(Lcom/google/android/exoplayer2/Format;Lf5/h;)V

    return-void

    :pswitch_1c
    check-cast v3, Lcom/applovin/impl/sdk/n;

    check-cast v1, Lcom/applovin/impl/sdk/ad/b;

    check-cast v2, Landroid/content/Context;

    invoke-static {v3, v1, v2}, Lcom/applovin/impl/sdk/n;->b(Lcom/applovin/impl/sdk/n;Lcom/applovin/impl/sdk/ad/b;Landroid/content/Context;)V

    return-void

    :pswitch_26
    check-cast v3, Lcom/applovin/impl/sdk/l;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lcom/applovin/impl/sdk/ad/b;

    invoke-static {v3, v2, v1}, Lcom/applovin/impl/n7;->b(Lcom/applovin/impl/sdk/l;Ljava/lang/String;Lcom/applovin/impl/sdk/ad/b;)V

    return-void

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_26
        :pswitch_1c
    .end packed-switch
.end method
