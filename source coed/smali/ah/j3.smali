###### Class ah.j3 (ah.j3)
.class public final Lah/j3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/j3;->a:I

    iput-object p1, p0, Lah/j3;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lah/j3;->a:I

    iget-object v1, p0, Lah/j3;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_24

    check-cast v1, Loh/h3;

    invoke-virtual {v1}, Loh/h3;->r()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f
    check-cast v1, Ljava/lang/String;

    return-object v1

    :pswitch_12
    sget-boolean v0, Lvh/m1;->a:Z

    check-cast v1, Landroidx/fragment/app/FragmentActivity;

    invoke-static {v1}, Lvh/m1;->o(Landroid/app/Activity;)Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    if-eqz v0, :cond_21

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v2}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    :cond_21
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_12
        :pswitch_f
    .end packed-switch
.end method
