###### Class cg.p (cg.p)
.class public final synthetic Lcg/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lcg/p;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lcg/p;->a:I

    packed-switch v0, :pswitch_data_126

    check-cast p1, Lng/e;

    check-cast p2, Ljava/lang/String;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p2, v1, v2}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object p2

    if-nez p2, :cond_5a

    sget-object p2, Lkg/g3;->L1:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lkg/g3;->l(Z)Z

    move-result p2

    if-nez p2, :cond_51

    sget-object p2, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz p2, :cond_2a

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    goto :goto_36

    :cond_2a
    sget-object p2, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {p2, v0}, Lkg/g3;->l(Z)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_36
    if-eqz p2, :cond_39

    goto :goto_51

    :cond_39
    sget-object p2, Lah/e2;->i:Lah/v1;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lah/v1;->h(Lng/e;)Z

    move-result p2

    if-eqz p2, :cond_4e

    sget-object p1, Lng/b;->a:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Lng/c;

    goto :goto_5a

    :cond_4e
    iget-object p2, p1, Lng/e;->f:Lng/c;

    goto :goto_5a

    :cond_51
    :goto_51
    sget-object p1, Lng/b;->b:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Lng/c;

    :cond_5a
    :goto_5a
    return-object p2

    :pswitch_5b
    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v0, 0x6a1b00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x6a2800000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/c;->c0()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_77
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_87

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_88

    :cond_87
    const/4 p2, 0x0

    :goto_88
    iget p1, p1, Lfh/i0$b;->b:I

    add-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_90
    check-cast p1, Loe/m;

    check-cast p2, Ljava/lang/Byte;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Loe/m;->r()I

    move-result p2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_a2
    if-ge v2, p2, :cond_dd

    invoke-virtual {p1}, Loe/m;->x()I

    move-result v4

    invoke-virtual {p1}, Loe/m;->G()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Loe/m;->u()Z

    move-result v6

    invoke-virtual {p1}, Loe/m;->d()Loe/b;

    move-result-object v3

    sget-object v7, Loe/b;->f:Loe/b;

    const/4 v8, 0x0

    if-ne v3, v7, :cond_be

    invoke-virtual {p1}, Loe/m;->D()V

    move-object v3, v8

    goto :goto_c2

    :cond_be
    invoke-virtual {p1}, Loe/m;->G()Ljava/lang/String;

    move-result-object v3

    :goto_c2
    invoke-virtual {p1}, Loe/m;->d()Loe/b;

    move-result-object v9

    if-ne v9, v7, :cond_cd

    invoke-virtual {p1}, Loe/m;->D()V

    :goto_cb
    move-object v7, v3

    goto :goto_d2

    :cond_cd
    invoke-virtual {p1}, Loe/m;->G()Ljava/lang/String;

    move-result-object v8

    goto :goto_cb

    :goto_d2
    new-instance v3, Ldg/a;

    invoke-direct/range {v3 .. v8}, Ldg/a;-><init>(ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_a2

    :cond_dd
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e4

    goto :goto_f8

    :cond_e4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p2, 0x0

    :cond_e9
    if-ge p2, p1, :cond_f8

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 p2, p2, 0x1

    check-cast v2, Ldg/a;

    iget v2, v2, Ldg/a;->a:I

    if-nez v2, :cond_e9

    goto :goto_120

    :cond_f8
    :goto_f8
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_100

    goto :goto_114

    :cond_100
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v2, 0x0

    :cond_105
    if-ge v2, p1, :cond_114

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ldg/a;

    iget-boolean v3, v3, Ldg/a;->c:Z

    if-eqz v3, :cond_105

    const/4 p2, 0x0

    :cond_114
    :goto_114
    new-instance p1, Ldg/a;

    const-string v2, "default"

    const/16 v3, 0x18

    invoke-direct {p1, v2, v1, v3, p2}, Ldg/a;-><init>(Ljava/lang/String;IIZ)V

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_120
    new-instance p1, Lcg/u;

    invoke-direct {p1, v0}, Lcg/u;-><init>(Ljava/util/List;)V

    return-object p1

    :pswitch_data_126
    .packed-switch 0x0
        :pswitch_90
        :pswitch_77
        :pswitch_5b
    .end packed-switch
.end method
