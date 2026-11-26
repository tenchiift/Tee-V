###### Class ah.l4 (ah.l4)
.class public final synthetic Lah/l4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lah/l4;->a:I

    iput-object p2, p0, Lah/l4;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/l4;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lah/l4;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_1ba

    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Lz2/p;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/w;

    invoke-static {v0, v1}, Lz2/p;->b(Lz2/p;Lkotlin/jvm/internal/w;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :pswitch_14
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Lxg/c$a;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Lxg/c;

    iget-object v0, v0, Lxg/c$a;->g:Ljava/lang/String;

    if-eqz v0, :cond_25

    iget-object v1, v1, Lxg/c;->c:Lpc/l;

    invoke-interface {v1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_28
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Lah/u1;

    new-instance v2, Lag/a;

    const/16 v3, 0xb

    invoke-direct {v2, v3, v0, v1}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lwh/a;->c(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3d
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v3, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v3, Landroid/app/Activity;

    const-string v4, "https://t.me/"

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sget-object v4, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v4

    if-eqz v4, :cond_64

    new-instance v4, Lsh/b2;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v2, v0, v1}, Lsh/b2;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v4, v3}, Lsh/b2;->m(Landroid/app/Activity;)V

    goto :goto_80

    :cond_64
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    :try_start_68
    const-string v4, "org.telegram.messenger"

    const/4 v5, 0x1

    invoke-virtual {v1, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-direct {v1, v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v3, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_78} :catch_79

    goto :goto_80

    :catch_79
    sget-boolean v0, Lvh/m1;->a:Z

    const-string v0, "Telegram not installed"

    invoke-static {v3, v0, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_80
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_83
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Lkg/k;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    new-instance v2, Lsh/x;

    iget-object v3, v0, Lkg/k;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v3, Loh/r;

    const/4 v4, 0x4

    invoke-direct {v3, v1, v2, v0, v4}, Loh/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_9e
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashSet;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Log/a0$a;

    iget v2, v1, Log/a0$a;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_bc

    iget v1, v1, Log/a0$a;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_c5

    :cond_bc
    iget v1, v1, Log/a0$a;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_c5
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_c8
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Lpc/a;

    const/16 v2, 0xc

    invoke-static {v2, v0, v1}, Lsh/f2;->b(ILandroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d8
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Lqh/a;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Lvh/g$a;

    sget-object v2, Lvh/g;->a:Ljava/lang/Object;

    iget-object v6, v0, Lqh/a;->a:Landroid/app/Activity;

    iget-object v4, v1, Lvh/g$a;->b:Ljava/lang/String;

    iget-object v7, v1, Lvh/g$a;->a:Ljava/lang/String;

    new-instance v8, Leg/a;

    const/16 v1, 0x9

    invoke-direct {v8, v0, v1}, Leg/a;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lvh/f;

    const/4 v5, 0x0

    invoke-direct/range {v3 .. v8}, Lvh/f;-><init>(Ljava/lang/String;ZLandroid/app/Activity;Ljava/lang/String;Lpc/a;)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_fb
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Loh/a3;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Loh/a3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_109
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Loh/b0;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1300ca

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    const/4 v4, 0x5

    invoke-static {v3, v4}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_135
    :goto_135
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_154

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lng/c;

    invoke-virtual {v6}, Lng/c;->p()Lah/r;

    move-result-object v6

    iget-object v6, v6, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_135

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_135

    :cond_154
    new-instance v3, Loh/e0;

    invoke-direct {v3, v0}, Loh/e0;-><init>(Loh/b0;)V

    invoke-static {v4, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Loh/b0;->p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_163
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Lng/c;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Lpc/a;

    invoke-virtual {v0}, Lng/c;->p()Lah/r;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x722f00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v2, v0, Lah/r;->g:Ljava/lang/String;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Lah/v1;->m()V

    if-eqz v1, :cond_18f

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_18f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_192
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    iget-object v1, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v1, Lkg/i3;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->b:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Lkg/i3;->b(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;)V

    invoke-virtual {v1}, Lkg/i3;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1a7
    iget-object v0, p0, Lah/l4;->b:Ljava/lang/Object;

    check-cast v0, Lah/d5;

    iget-object v2, p0, Lah/l4;->c:Ljava/lang/Object;

    check-cast v2, Log/a0$a;

    new-instance v3, Lah/r4;

    invoke-direct {v3, v2, v1}, Lah/r4;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v3}, Lah/d5;->H(Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_1ba
    .packed-switch 0x0
        :pswitch_1a7
        :pswitch_192
        :pswitch_163
        :pswitch_109
        :pswitch_fb
        :pswitch_d8
        :pswitch_c8
        :pswitch_9e
        :pswitch_83
        :pswitch_3d
        :pswitch_28
        :pswitch_14
    .end packed-switch
.end method
