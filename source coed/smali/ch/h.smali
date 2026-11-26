###### Class ch.h (ch.h)
.class public final synthetic Lch/h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lch/h;->a:I

    iput-object p1, p0, Lch/h;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lch/h;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v2, p0, Lch/h;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_8e

    check-cast v2, Lsh/b0;

    check-cast p1, Lkg/k;

    sget-object p1, Lkg/f3;->h0:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->d()I

    move-result p1

    iput p1, v2, Lsh/b0;->c:I

    invoke-virtual {v2}, Lsh/b0;->a()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1b
    check-cast v2, Ljh/j;

    check-cast p1, Lsh/h$c;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0, v2}, Lah/d5;->z(Ljh/j;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_32
    check-cast v2, Ljava/util/ArrayList;

    check-cast p1, Lng/e;

    invoke-virtual {p1}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_47
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_4a
    check-cast v2, Lkg/k;

    check-cast p1, Ljava/lang/String;

    const-wide v3, 0xb90200000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v2, Lkg/k;->a:Landroid/app/Activity;

    iget-object v1, v2, Lkg/k;->j:Lpc/a;

    new-instance v2, Lmg/h;

    const/4 v3, 0x2

    invoke-direct {v2, v0, p1, v1, v3}, Lmg/h;-><init>(Landroid/app/Activity;Ljava/lang/String;Lpc/a;I)V

    const/4 p1, 0x0

    invoke-virtual {v2, p1}, Lmg/h;->f(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_67
    check-cast v2, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/app/Activity;

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/c;->a0()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_73
    check-cast v2, Lkg/j1;

    check-cast p1, Lch/o$a;

    const-wide v3, 0x844f00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Lch/o$a;->b:Ljava/lang/String;

    iget-boolean p1, p1, Lch/o$a;->a:Z

    if-eqz p1, :cond_86

    goto :goto_87

    :cond_86
    const/4 v0, 0x0

    :goto_87
    invoke-virtual {v2, v0}, Lkg/j1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_73
        :pswitch_67
        :pswitch_4a
        :pswitch_32
        :pswitch_1b
    .end packed-switch
.end method
