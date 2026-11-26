###### Class jg.k (jg.k)
.class public final synthetic Ljg/k;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/c;I)V
    .registers 3

    iput p2, p0, Ljg/k;->a:I

    iput-object p1, p0, Ljg/k;->b:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Ljg/k;->a:I

    iget-object v1, p0, Ljg/k;->b:Lstudio/scillarium/ottnavigator/c;

    packed-switch v0, :pswitch_data_22

    check-cast p1, Lpc/a;

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    new-instance p1, Log/h;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x6

    invoke-direct {p1, v0, v1}, Log/h;-><init>(Landroid/app/Activity;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_18
    check-cast p1, Landroid/app/Activity;

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/c;->c0()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_18
    .end packed-switch
.end method
