###### Class lh.f (lh.f)
.class public final synthetic Llh/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Llh/f;->a:I

    iput-object p1, p0, Llh/f;->b:Ljava/lang/Object;

    iput-object p2, p0, Llh/f;->c:Ljava/lang/Object;

    iput-object p3, p0, Llh/f;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    iget v0, p0, Llh/f;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Llh/f;->d:Ljava/lang/Object;

    iget-object v4, p0, Llh/f;->c:Ljava/lang/Object;

    iget-object v5, p0, Llh/f;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_d8

    check-cast v5, Lwh/e;

    check-cast v4, Ljava/lang/String;

    check-cast v3, Ljava/lang/String;

    new-instance v0, Lsh/a3;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1303e5

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x8bd00000000L

    sget-object v9, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v7, 0x6

    invoke-direct {v0, v6, v2, v1, v7}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v1, v5, Lwh/e;->a:Landroid/app/Activity;

    new-instance v2, Lah/c5;

    const/16 v6, 0x10

    invoke-direct {v2, v5, v6}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    new-instance v6, Lbg/e;

    invoke-direct {v6, v5, v4, v3}, Lbg/e;-><init>(Lwh/e;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2, v6}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_44
    check-cast v5, Landroid/app/Activity;

    check-cast v4, Llh/f;

    check-cast v3, Loh/p;

    new-instance v0, Lsh/a3;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130026

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xe

    invoke-direct {v0, v6, v2, v1, v7}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    new-instance v1, Lah/m2;

    const/16 v2, 0xd

    invoke-direct {v1, v4, v2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lmg/s;

    const/4 v6, 0x3

    invoke-direct {v2, v6, v4, v3}, Lmg/s;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v5, v1, v2}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_71
    check-cast v5, Loh/i1;

    check-cast v4, Ljava/util/ArrayList;

    check-cast v3, Lhh/v$b;

    invoke-virtual {v5, v4, v3, v1}, Loh/i1;->a(Ljava/util/ArrayList;Lhh/v$b;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_7d
    check-cast v5, Loh/b0;

    check-cast v4, Landroid/app/Activity;

    check-cast v3, Lng/c;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1300cb

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v3, Lng/c;->b:Ljava/lang/String;

    const-string v6, "/"

    invoke-static {v0, v6, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/16 v6, 0x3a

    invoke-static {v1, v3, v2, v6}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v5, v4, v0, v1}, Loh/b0;->p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ab
    check-cast v5, Lng/c;

    check-cast v4, Landroid/app/Activity;

    check-cast v3, Lpc/a;

    invoke-static {v5, v4, v3}, Loh/u;->a(Lng/c;Landroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_b7
    check-cast v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->b:Lstudio/scillarium/ottnavigator/c;

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-virtual {v5}, Landroid/view/View;->isInTouchMode()Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_ca

    sput-boolean v2, Lvh/m1;->e:Z

    :cond_ca
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->W()V

    iget-object v1, v3, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->e:Lpc/p;

    iget-object v2, v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a:Landroidx/fragment/app/FragmentActivity;

    invoke-interface {v1, v2, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_d8
    .packed-switch 0x0
        :pswitch_b7
        :pswitch_ab
        :pswitch_7d
        :pswitch_71
        :pswitch_44
    .end packed-switch
.end method
