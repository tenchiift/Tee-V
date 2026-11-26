###### Class c5.p (c5.p)
.class public final synthetic Lc5/p;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lc5/p;->a:I

    iput-object p1, p0, Lc5/p;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Lc5/p;->a:I

    packed-switch v0, :pswitch_data_20

    iget-object v0, p0, Lc5/p;->b:Ljava/lang/Object;

    check-cast v0, Li5/h;

    check-cast p1, Lc5/g1$b;

    invoke-virtual {v0}, Lc5/e;->c()Lc5/t0;

    move-result-object v0

    const/4 v1, 0x3

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->R(Lc5/t0;I)V

    return-void

    :pswitch_14
    iget-object v0, p0, Lc5/p;->b:Ljava/lang/Object;

    check-cast v0, Lc5/e1;

    check-cast p1, Lc5/g1$b;

    iget-object v0, v0, Lc5/e1;->f:Lc5/m;

    invoke-interface {p1, v0}, Lc5/g1$b;->H(Lc5/d1;)V

    return-void

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
