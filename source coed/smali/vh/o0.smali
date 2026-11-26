###### Class vh.o0 (vh.o0)
.class public final synthetic Lvh/o0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lvh/r0;


# direct methods
.method public synthetic constructor <init>(ILvh/r0;)V
    .registers 3

    iput p1, p0, Lvh/o0;->a:I

    iput-object p2, p0, Lvh/o0;->b:Lvh/r0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lvh/o0;->a:I

    packed-switch v0, :pswitch_data_22

    new-instance v0, Lsh/a;

    iget-object v1, p0, Lvh/o0;->b:Lvh/r0;

    iget-object v2, v1, Lvh/r0;->b:Log/a0$a;

    const/4 v3, 0x0

    const/16 v4, 0xe

    invoke-direct {v0, v2, v3, v3, v4}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    iget-object v1, v1, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lsh/a;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_19
    iget-object v0, p0, Lvh/o0;->b:Lvh/r0;

    invoke-virtual {v0}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_19
    .end packed-switch
.end method
