###### Class ah.k4 (ah.k4)
.class public final synthetic Lah/k4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/k4;->a:I

    iput-object p1, p0, Lah/k4;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lah/k4;->a:I

    const/4 v1, 0x2

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_1da

    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/y;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v6, 0x3d9600000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v3, v0, Lkotlin/jvm/internal/y;->a:I

    if-lez v3, :cond_33

    const-wide v6, 0x3d9800000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_33

    iget p1, v0, Lkotlin/jvm/internal/y;->a:I

    add-int/2addr p1, v2

    iput p1, v0, Lkotlin/jvm/internal/y;->a:I

    const/4 v4, 0x1

    :cond_33
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_38
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Luh/g;

    check-cast p1, Lng/c;

    invoke-virtual {v0, p1, v3}, Luh/g;->h(Lng/c;Lng/e;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_44
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    check-cast p1, Lcc/j;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_51

    goto :goto_59

    :cond_51
    iget-object v2, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v4, v5, v1}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v4

    :goto_59
    iget-object p1, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v4

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6d

    goto :goto_71

    :cond_6d
    invoke-static {v5, p1}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_71
    return-object v3

    :pswitch_72
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Lpg/b;

    check-cast p1, Lxc/e;

    const-wide v2, 0x61d600000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {p1}, Lxc/e;->a()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1}, Lxc/e;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const-wide v3, 0x61dc00000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    iget-object v0, v0, Lpg/b;->f:Ljava/lang/String;

    const-string v1, " cenc:default_KID=\""

    const-string v3, "\""

    invoke-static {v2, v1, v0, v3, p1}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_ab
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Loh/d4;

    check-cast p1, Ljh/j;

    iget-object v1, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_b6

    goto :goto_b7

    :cond_b6
    move-object v1, v3

    :goto_b7
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_d1

    iget-object v1, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_c2

    goto :goto_c3

    :cond_c2
    move-object v1, v3

    :goto_c3
    new-instance v4, Lah/z3;

    const/16 v6, 0x9

    invoke-direct {v4, v6, v0, p1}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v6, 0x6

    invoke-static {v1, p1, v4, v6}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    invoke-virtual {v0, p1}, Loh/d4;->Y(Ljh/j;)V

    :cond_d1
    iget-object p1, v0, Loh/d4;->c0:Landroid/widget/TextView;

    if-eqz p1, :cond_106

    iget-object v1, v0, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_da

    move-object v1, v3

    :cond_da
    iget-object v1, v1, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_e2

    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result v2

    :cond_e2
    add-int/2addr v2, v5

    iget-object v0, v0, Loh/d4;->f0:Lmh/p;

    if-nez v0, :cond_e8

    goto :goto_e9

    :cond_e8
    move-object v3, v0

    :goto_e9
    iget-object v0, v3, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_106
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_109
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Loh/p1;

    check-cast p1, Lkg/k;

    iget-object p1, v0, Loh/p1;->b0:Ljava/util/List;

    new-instance v1, Ljh/c0;

    invoke-direct {v1}, Ljh/c0;-><init>()V

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    iget-object v2, v2, Lah/d5;->b:Ljh/j;

    invoke-virtual {v1, v2, p1}, Ljh/c0;->a(Ljh/j;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iget-object v0, v0, Loh/p1;->V:Loh/p1$c;

    if-nez v0, :cond_128

    goto :goto_129

    :cond_128
    move-object v3, v0

    :goto_129
    iget-object v0, v3, Loh/p1$c;->j:Lmh/p;

    invoke-virtual {v0, p1}, Lmh/p;->i(Ljava/util/List;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_131
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Lng/e;

    check-cast p1, Lsh/h$c;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v5

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_14a
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/w;

    check-cast p1, Lsh/h$c;

    iget-boolean v0, v0, Lkotlin/jvm/internal/w;->a:Z

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_158
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v5

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_166
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v1, :cond_177

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_183

    :cond_177
    sget-object v1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v1, v5}, Lkg/g3;->l(Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_183
    if-eqz v1, :cond_1a0

    new-instance v0, Lsh/e0;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300d9

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljg/t;

    invoke-direct {v2, p1, v4}, Ljg/t;-><init>(Landroid/app/Activity;I)V

    invoke-direct {v0, v1, v2}, Lsh/e0;-><init>(Ljava/lang/String;Lpc/l;)V

    invoke-virtual {v0, p1}, Lsh/e0;->m(Landroid/app/Activity;)V

    goto :goto_1af

    :cond_1a0
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->W()V

    invoke-virtual {p1}, Landroid/app/Activity;->finishAndRemoveTask()V

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, p1, v4}, Lstudio/scillarium/ottnavigator/b;->c(Landroid/content/Context;Z)V

    :goto_1af
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1b2
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Lah/d5;

    check-cast p1, Ljh/j;

    iget-object v0, v0, Lah/d5;->g:Ljava/util/Set;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1c7
    iget-object v0, p0, Lah/k4;->b:Ljava/lang/Object;

    check-cast v0, Log/a0$a;

    check-cast p1, Ljh/j;

    iget p1, p1, Ljh/j;->e:I

    iget v0, v0, Log/a0$a;->a:I

    if-ne p1, v0, :cond_1d4

    const/4 v4, 0x1

    :cond_1d4
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1da
    .packed-switch 0x0
        :pswitch_1c7
        :pswitch_1b2
        :pswitch_166
        :pswitch_158
        :pswitch_14a
        :pswitch_131
        :pswitch_109
        :pswitch_ab
        :pswitch_72
        :pswitch_44
        :pswitch_38
    .end packed-switch
.end method
