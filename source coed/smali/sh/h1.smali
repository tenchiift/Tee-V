###### Class sh.h1 (sh.h1)
.class public final synthetic Lsh/h1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lsh/h1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lsh/h1;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_e6

    check-cast p1, Lcc/j;

    iget-object v0, p1, Lcc/j;->a:Ljava/lang/Object;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_22
    check-cast p1, Lng/e;

    invoke-virtual {p1}, Lng/e;->u()Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_2e
    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_35
    check-cast p1, Lnh/u;

    sget-object p1, Lsh/q1$c;->l:Lsh/q1$c;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_3c
    check-cast p1, Lnh/u;

    sget-object p1, Lkg/g3;->h4:Lkg/g3;

    invoke-virtual {p1, v2}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_47

    goto :goto_7b

    :cond_47
    sget-object p1, Lkg/f3;->G:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7a

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_f6

    goto :goto_7a

    :sswitch_57
    const-string v0, "sbs_s"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7b

    goto :goto_7a

    :sswitch_60
    const-string v0, "sbs_l"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7b

    goto :goto_7a

    :sswitch_69
    const-string v0, "sbs_h"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    goto :goto_7b

    :sswitch_72
    const-string v0, "sbs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7b

    :cond_7a
    :goto_7a
    const/4 v1, 0x1

    :cond_7b
    :goto_7b
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_80
    check-cast p1, Lnh/u;

    const/16 v0, 0x55b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Llh/v;

    invoke-virtual {p1}, Llh/v;->c()Z

    move-result p1

    const-string v2, " - "

    const-string v3, "-"

    const v4, 0x7f130410

    if-eqz p1, :cond_be

    new-instance p1, Lcc/o;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3, v2, v1}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f130412

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v0, v1, v2}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_d2

    :cond_be
    new-instance p1, Lcc/o;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3, v2, v1}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p1, v0, v1, v2}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_d2
    return-object p1

    :pswitch_d3
    check-cast p1, Lsh/h$c;

    sget-object v0, Lkg/g3;->P3:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v0, v3

    if-lez v0, :cond_df

    const/4 v1, 0x1

    :cond_df
    invoke-virtual {p1, v1}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_e6
    .packed-switch 0x0
        :pswitch_d3
        :pswitch_80
        :pswitch_3c
        :pswitch_35
        :pswitch_2e
        :pswitch_22
    .end packed-switch

    :sswitch_data_f6
    .sparse-switch
        0x1bc04 -> :sswitch_72
        0x682d6ed -> :sswitch_69
        0x682d6f1 -> :sswitch_60
        0x682d6f8 -> :sswitch_57
    .end sparse-switch
.end method
