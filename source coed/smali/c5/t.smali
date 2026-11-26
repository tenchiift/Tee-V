###### Class c5.t (c5.t)
.class public final synthetic Lc5/t;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Lq/a;
.implements Lp9/d;
.implements Ll9/h$d;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ld5/b$a;Ljava/util/List;)V
    .registers 3

    const/4 p1, 0x2

    iput p1, p0, Lc5/t;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lc5/t;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lc5/t;->a:I

    iput-object p1, p0, Lc5/t;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lc5/t;->a:I

    packed-switch v0, :pswitch_data_1a

    iget-object v0, p0, Lc5/t;->b:Ljava/lang/Object;

    check-cast v0, Ls5/d;

    check-cast p1, Ls5/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1

    :pswitch_f
    iget-object v0, p0, Lc5/t;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->x(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_f
    .end packed-switch
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Lc5/t;->a:I

    packed-switch v0, :pswitch_data_1a

    check-cast p1, Ld5/b;

    invoke-interface {p1}, Ld5/b;->i()V

    return-void

    :pswitch_b
    iget-object v0, p0, Lc5/t;->b:Ljava/lang/Object;

    check-cast v0, Lc5/e1;

    check-cast p1, Lc5/g1$b;

    iget-boolean v1, v0, Lc5/e1;->l:Z

    iget v0, v0, Lc5/e1;->e:I

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->S(IZ)V

    return-void

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_b
    .end packed-switch
.end method
