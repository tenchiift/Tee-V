###### Class jg.j (jg.j)
.class public final synthetic Ljg/j;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/c;I)V
    .registers 3

    iput p2, p0, Ljg/j;->a:I

    iput-object p1, p0, Ljg/j;->b:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Ljg/j;->a:I

    iget-object v1, p0, Ljg/j;->b:Lstudio/scillarium/ottnavigator/c;

    packed-switch v0, :pswitch_data_40

    check-cast p1, Lng/c;

    const-wide v2, 0x66c400000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x66d200000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljg/j1;

    invoke-direct {v2}, Ljg/j1;-><init>()V

    new-instance v3, Lah/l5;

    const/4 v4, 0x6

    invoke-direct {v3, p1, v4}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    iput-object v3, v2, Ljg/j1;->X:Lpc/a;

    sget-object p1, Lcc/r;->a:Lcc/r;

    new-instance p1, Landroidx/lifecycle/s;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3, p1}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_37
    check-cast p1, Landroid/app/Activity;

    const/4 p1, 0x3

    invoke-static {v1, p1}, Lstudio/scillarium/ottnavigator/c;->b0(Lstudio/scillarium/ottnavigator/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_37
    .end packed-switch
.end method
