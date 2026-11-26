###### Class sh.p0 (sh.p0)
.class public final synthetic Lsh/p0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/p0;->a:I

    iput-object p1, p0, Lsh/p0;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lsh/p0;->a:I

    packed-switch v0, :pswitch_data_22

    iget-object v0, p0, Lsh/p0;->b:Lsh/q1;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lsh/q1;->E(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e
    iget-object v0, p0, Lsh/p0;->b:Lsh/q1;

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    iget-object v1, v0, Lnh/u;->b:Lng/e;

    iget-object v2, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v5, 0x0

    const/16 v6, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_e
    .end packed-switch
.end method
