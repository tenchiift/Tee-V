###### Class jg.s (jg.s)
.class public final synthetic Ljg/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/c;I)V
    .registers 3

    iput p2, p0, Ljg/s;->a:I

    iput-object p1, p0, Ljg/s;->b:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget v0, p0, Ljg/s;->a:I

    iget-object v1, p0, Ljg/s;->b:Lstudio/scillarium/ottnavigator/c;

    packed-switch v0, :pswitch_data_2c

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Lstudio/scillarium/ottnavigator/c;->m0(ZZ)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11
    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lsh/x;

    invoke-direct {v1, v0}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v2, Llh/u;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-direct {v2, v0, v1, v4, v3}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
