###### Class sh.r0 (sh.r0)
.class public final synthetic Lsh/r0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/r0;->a:I

    iput-object p1, p0, Lsh/r0;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lsh/r0;->a:I

    packed-switch v0, :pswitch_data_36

    new-instance v0, Lsh/u0;

    const/4 v1, 0x1

    iget-object v2, p0, Lsh/r0;->b:Lsh/q1;

    invoke-direct {v0, v2, v1}, Lsh/u0;-><init>(Lsh/q1;I)V

    invoke-virtual {v2, v0}, Lsh/q1;->E(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_13
    iget-object v0, p0, Lsh/r0;->b:Lsh/q1;

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    goto :goto_20

    :cond_1f
    move-object v0, v1

    :goto_20
    sget-object v2, Lkg/e3;->r:Lkg/e3;

    invoke-virtual {v0, v2, v1}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_28
    new-instance v0, Lsh/y0;

    const/4 v1, 0x2

    iget-object v2, p0, Lsh/r0;->b:Lsh/q1;

    invoke-direct {v0, v2, v1}, Lsh/y0;-><init>(Lsh/q1;I)V

    invoke-virtual {v2, v0}, Lsh/q1;->u(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_28
        :pswitch_13
    .end packed-switch
.end method
