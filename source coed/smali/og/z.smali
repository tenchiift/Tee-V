###### Class og.z (og.z)
.class public final synthetic Log/z;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Log/z;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lsh/a;)V
    .registers 2

    const/4 p1, 0x4

    iput p1, p0, Log/z;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Log/z;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_10a

    check-cast p1, Landroid/view/View;

    new-instance v0, Lth/c$a;

    invoke-direct {v0, p1}, Lth/c$a;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_10
    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1d

    goto :goto_1f

    :cond_1d
    const-string p1, "\ud83c\udf9e"

    :goto_1f
    return-object p1

    :pswitch_20
    check-cast p1, Lnh/u;

    new-instance p1, Lcc/o;

    new-instance v0, Lgg/a;

    const/16 v1, 0x5d

    invoke-direct {v0, v1}, Lgg/a;-><init>(I)V

    invoke-direct {p1, v0, v2, v2}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :pswitch_2f
    check-cast p1, Lah/d1$a;

    invoke-interface {p1}, Lah/d1$a;->o()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_37
    check-cast p1, Ljava/util/Map$Entry;

    const-wide v2, 0x6ed200000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/o;

    iget-object v0, v0, Log/o;->b:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_66
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304d5

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcc/j;

    const-string v1, "abc"

    invoke-direct {v0, v1, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f1304d6

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcc/j;

    const-string v2, "cba"

    invoke-direct {v1, v2, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f1304d7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcc/j;

    const-string v3, "upl"

    invoke-direct {v2, v3, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f13048a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lcc/j;

    const-string v4, "prov"

    invoke-direct {v3, v4, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f13045a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v4, Lcc/j;

    const-string v5, "year"

    invoke-direct {v4, v5, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f1302c4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v5, Lcc/j;

    const-string v6, "rate"

    invoke-direct {v5, v6, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x6

    new-array p1, p1, [Lcc/j;

    const/4 v6, 0x0

    aput-object v0, p1, v6

    const/4 v0, 0x1

    aput-object v1, p1, v0

    const/4 v0, 0x2

    aput-object v2, p1, v0

    const/4 v0, 0x3

    aput-object v3, p1, v0

    const/4 v0, 0x4

    aput-object v4, p1, v0

    const/4 v0, 0x5

    aput-object v5, p1, v0

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_f0
    check-cast p1, Lng/e;

    const-wide v2, 0x72be00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_ff
    check-cast p1, Log/a0$a;

    new-instance p1, Lvg/m0;

    const/16 v0, 0x3f

    invoke-direct {p1, v2, v2, v2, v0}, Lvg/m0;-><init>(Ljava/lang/String;Lkg/f2;Log/s;I)V

    return-object p1

    nop

    :pswitch_data_10a
    .packed-switch 0x0
        :pswitch_ff
        :pswitch_f0
        :pswitch_66
        :pswitch_37
        :pswitch_2f
        :pswitch_20
        :pswitch_10
    .end packed-switch
.end method
