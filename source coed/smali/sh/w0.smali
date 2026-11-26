###### Class sh.w0 (sh.w0)
.class public final synthetic Lsh/w0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/w0;->a:I

    iput-object p1, p0, Lsh/w0;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lsh/w0;->a:I

    packed-switch v0, :pswitch_data_20

    iget-object v0, p0, Lsh/w0;->b:Lsh/q1;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lsh/q1;->w(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e
    iget-object v0, p0, Lsh/w0;->b:Lsh/q1;

    invoke-virtual {v0}, Lsh/q1;->A()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_16
    iget-object v0, p0, Lsh/w0;->b:Lsh/q1;

    iget-object v1, v0, Lsh/q1;->e:Lnh/u;

    invoke-virtual {v0, v1}, Lsh/q1;->B(Lnh/u;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_16
        :pswitch_e
    .end packed-switch
.end method
