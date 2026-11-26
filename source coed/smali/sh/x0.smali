###### Class sh.x0 (sh.x0)
.class public final synthetic Lsh/x0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/x0;->a:I

    iput-object p1, p0, Lsh/x0;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lsh/x0;->a:I

    packed-switch v0, :pswitch_data_3c

    iget-object v0, p0, Lsh/x0;->b:Lsh/q1;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lsh/q1;->w(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e
    iget-object v0, p0, Lsh/x0;->b:Lsh/q1;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lsh/q1;->z(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_17
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    iget-object v1, p0, Lsh/x0;->b:Lsh/q1;

    iget-object v2, v1, Lsh/q1;->e:Lnh/u;

    iget-object v3, v2, Lnh/u;->b:Lng/e;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v5}, Lah/p2;->n(Lng/e;Ljava/lang/Integer;)V

    new-instance v0, Lah/b0;

    const/4 v3, 0x5

    invoke-direct {v0, v1, v3}, Lah/b0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4, v2, v0}, Log/i0$a;->c(ILnh/u;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_17
        :pswitch_e
    .end packed-switch
.end method
