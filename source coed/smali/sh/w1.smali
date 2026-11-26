###### Class sh.w1 (sh.w1)
.class public final synthetic Lsh/w1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lnh/u;


# direct methods
.method public synthetic constructor <init>(ILnh/u;)V
    .registers 3

    iput p1, p0, Lsh/w1;->a:I

    iput-object p2, p0, Lsh/w1;->b:Lnh/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lsh/w1;->a:I

    packed-switch v0, :pswitch_data_2a

    iget-object v0, p0, Lsh/w1;->b:Lnh/u;

    iget-object v1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    if-eqz v1, :cond_12

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_12
    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Log/i0;->z(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_21
    iget-object v0, p0, Lsh/w1;->b:Lnh/u;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lvh/h0;->c(Lnh/u;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_21
    .end packed-switch
.end method
