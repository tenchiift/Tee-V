###### Class jg.u (jg.u)
.class public final synthetic Ljg/u;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/c;I)V
    .registers 3

    iput p2, p0, Ljg/u;->a:I

    iput-object p1, p0, Ljg/u;->b:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Ljg/u;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Ljg/u;->b:Lstudio/scillarium/ottnavigator/c;

    packed-switch v0, :pswitch_data_1a

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v3, v2, v1}, Lstudio/scillarium/ottnavigator/c;->m0(ZZ)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11
    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v3, v1, v2}, Lstudio/scillarium/ottnavigator/c;->m0(ZZ)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
