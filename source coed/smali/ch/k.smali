###### Class ch.k (ch.k)
.class public final synthetic Lch/k;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lch/k;->a:I

    iput-object p1, p0, Lch/k;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lch/k;->a:I

    const/4 v1, 0x0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    iget-object v3, p0, Lch/k;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_80

    check-cast v3, Lch/j;

    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {v3, p2}, Lch/j;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_16
    check-cast v3, Lcg/z;

    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v4, 0x66d700000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x66db00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;->a(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;Ljava/lang/String;)Lng/c;

    move-result-object v0

    if-eqz v0, :cond_66

    new-instance v3, Ljg/j;

    const/4 v4, 0x1

    invoke-direct {v3, p2, v4}, Ljg/j;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    const/16 v5, 0x14

    invoke-static {v5, p1, v0, v1, v3}, Lng/b;->a(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)Z

    move-result p1

    if-nez p1, :cond_66

    const-wide v5, 0x66e400000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljg/j1;

    invoke-direct {v1}, Ljg/j1;-><init>()V

    new-instance v2, Lah/y0;

    const/4 v3, 0x5

    invoke-direct {v2, v0, v3}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    iput-object v2, v1, Ljg/j1;->X:Lpc/a;

    sget-object v0, Lcc/r;->a:Lcc/r;

    new-instance v0, Landroidx/lifecycle/s;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2, p1, v1, v4, v0}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V

    :cond_66
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_69
    check-cast v3, Lfh/f;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/String;

    const-wide p1, 0x843000000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v3, v1}, Lfh/f;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_80
    .packed-switch 0x0
        :pswitch_69
        :pswitch_16
    .end packed-switch
.end method
