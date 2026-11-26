###### Class og.p (og.p)
.class public final synthetic Log/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Log/p;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget v0, p0, Log/p;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_11c

    check-cast p1, Lng/e;

    const-wide v0, 0x3e6200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1a
    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_21
    check-cast p1, Landroid/view/View;

    new-instance v0, Lsh/p3$l;

    invoke-direct {v0, p1}, Lsh/p3$l;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_29
    check-cast p1, Ljava/lang/String;

    const-string v0, "search"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_35

    sget-boolean v1, Lkg/v0$a;->q:Z

    :cond_35
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_3a
    check-cast p1, Lnh/u;

    sget-object p1, Lsh/q1$c;->l:Lsh/q1$c;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_41
    check-cast p1, Lnh/u;

    new-instance v0, Lcc/o;

    const/16 v1, 0x278

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p1, p1, Lnh/u;->t:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, v2, p1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :pswitch_59
    move-object v4, p1

    check-cast v4, Lnh/u;

    new-instance v3, Lsh/o0;

    const/4 v7, 0x0

    const/16 v8, 0x1e

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v8}, Lsh/o0;-><init>(Lnh/u;ILng/c;Lng/e;I)V

    iget-object p1, v4, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, p1}, Lsh/o0;->a(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_6e
    check-cast p1, Lsh/h$c;

    sget-object v0, Lkg/g3;->o0:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_7c
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130469

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_8c
    check-cast p1, Ljava/lang/Integer;

    sput-object p1, Lpg/p;->d:Ljava/lang/Integer;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_93
    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x6ec600000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_a2
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130336

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_b2
    check-cast p1, Lng/e;

    const-wide v0, 0x72eb00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_c3
    check-cast p1, Log/a0$a;

    new-instance p1, Lvg/y;

    const/16 v0, 0xf

    invoke-direct {p1, v2, v2, v2, v0}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object p1

    :pswitch_cd
    check-cast p1, Log/a0$a;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0x5c4200000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lvg/m0;

    const-wide v1, 0x5c4500000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lkg/f2;

    const/16 v2, 0x1c

    invoke-direct {v1, v2}, Lkg/f2;-><init>(I)V

    new-instance v2, Log/s;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/16 v3, 0x28

    invoke-direct {v0, p1, v1, v2, v3}, Lvg/m0;-><init>(Ljava/lang/String;Lkg/f2;Log/s;I)V

    return-object v0

    :pswitch_f6
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5a5c00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/r0;

    invoke-direct {p1, v2}, Lvg/r0;-><init>(Ljava/lang/String;)V

    return-object p1

    :pswitch_108
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5ad300000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/a;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lvg/a;-><init>(Z)V

    return-object p1

    nop

    :pswitch_data_11c
    .packed-switch 0x0
        :pswitch_108
        :pswitch_f6
        :pswitch_cd
        :pswitch_c3
        :pswitch_b2
        :pswitch_a2
        :pswitch_93
        :pswitch_8c
        :pswitch_7c
        :pswitch_6e
        :pswitch_59
        :pswitch_41
        :pswitch_3a
        :pswitch_29
        :pswitch_21
        :pswitch_1a
    .end packed-switch
.end method
