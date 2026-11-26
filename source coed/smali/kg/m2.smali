###### Class kg.m2 (kg.m2)
.class public final synthetic Lkg/m2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/m2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lkg/m2;->a:I

    const/16 v1, 0x2f

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    packed-switch v0, :pswitch_data_2e6

    check-cast p1, Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_16

    move-object v5, p1

    :cond_16
    invoke-virtual {v5}, Log/i0;->q()Z

    move-result p1

    xor-int/2addr p1, v7

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_20
    check-cast p1, Lnh/u;

    new-instance v0, Lsh/q1;

    invoke-direct {v0, p1}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v0}, Lsh/q1;->q()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2d
    check-cast p1, Ljh/j;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_3a
    check-cast p1, Lng/e;

    const-wide v0, 0x727400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_4b
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5c0f00000000L    # 5.00090748056786E-310

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/r;

    invoke-direct {p1, v7}, Lvg/r;-><init>(Z)V

    return-object p1

    :pswitch_5d
    check-cast p1, Log/a0$a;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0x5bb600000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lvg/n;

    const-wide v1, 0x5bb900000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lvg/n;-><init>(Ljava/lang/String;)V

    return-object v0

    :pswitch_78
    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v1, 0x605b00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v2, v7, [Ljava/lang/Object;

    aput-object p1, v2, v6

    invoke-static {v2, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x606000000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_9d
    check-cast p1, Lah/d1$a;

    invoke-interface {p1}, Lah/d1$a;->a()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_a5
    check-cast p1, Lokhttp3/Response;

    const-wide v0, 0x68a700000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_b4
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x24

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_be
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130454

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkg/g3;->s:Lkg/d3;

    const-string v5, ""

    if-eqz v1, :cond_dc

    iget-object v1, v1, Lkg/d3;->d:Ljava/lang/String;

    if-nez v1, :cond_dd

    :cond_dc
    move-object v1, v5

    :cond_dd
    const-string v8, " [Solid, Glass, Transparent]\n"

    invoke-static {p1, v8, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcc/j;

    const-string v8, "rnd"

    invoke-direct {v1, v8, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget-object v8, Lkg/g3;->s:Lkg/d3;

    if-eqz v8, :cond_fa

    iget-object v8, v8, Lkg/d3;->d:Ljava/lang/String;

    if-nez v8, :cond_fb

    :cond_fa
    move-object v8, v5

    :cond_fb
    const-string v9, " [Solid]\n"

    invoke-static {p1, v9, v8}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v8, Lcc/j;

    const-string v9, "rnds"

    invoke-direct {v8, v9, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget-object v9, Lkg/g3;->s:Lkg/d3;

    if-eqz v9, :cond_118

    iget-object v9, v9, Lkg/d3;->d:Ljava/lang/String;

    if-nez v9, :cond_119

    :cond_118
    move-object v9, v5

    :cond_119
    const-string v10, " [Glass]\n"

    invoke-static {p1, v10, v9}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v9, Lcc/j;

    const-string v10, "rndg"

    invoke-direct {v9, v10, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lkg/g3;->s:Lkg/d3;

    if-eqz v0, :cond_138

    iget-object v0, v0, Lkg/d3;->d:Ljava/lang/String;

    if-nez v0, :cond_137

    goto :goto_138

    :cond_137
    move-object v5, v0

    :cond_138
    :goto_138
    const-string v0, " [Transparent]\n"

    invoke-static {p1, v0, v5}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcc/j;

    const-string v5, "rndt"

    invoke-direct {v0, v5, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array p1, v4, [Lcc/j;

    aput-object v1, p1, v6

    aput-object v8, p1, v7

    aput-object v9, p1, v3

    aput-object v0, p1, v2

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    sget-object v0, Lkg/d3;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_169

    const/16 v1, 0x10

    :cond_169
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_172
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_186

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkg/d3;

    iget-object v3, v1, Lkg/d3;->a:Ljava/lang/String;

    iget-object v1, v1, Lkg/d3;->d:Ljava/lang/String;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_172

    :cond_186
    invoke-static {p1, v2}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object p1

    return-object p1

    :pswitch_18b
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x46

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_195
    check-cast p1, Lkg/k;

    new-instance v0, Lsh/j0;

    const/16 v1, 0x1b

    invoke-direct {v0, v5, v5, v1}, Lsh/j0;-><init>(Lkg/g3;Lpc/a;I)V

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Lsh/j0;->m(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1a6
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1301ec

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcc/j;

    const-string v1, "Small"

    invoke-direct {v0, v1, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f1304f3

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcc/j;

    const-string v5, "Normal"

    invoke-direct {v1, v5, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f1301eb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v5, Lcc/j;

    const-string v8, "Large"

    invoke-direct {v5, v8, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f1301ea

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v8, Lcc/j;

    const-string v9, "Huge"

    invoke-direct {v8, v9, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f1301e9

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v9, Lcc/j;

    const-string v10, "Giant"

    invoke-direct {v9, v10, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x5

    new-array p1, p1, [Lcc/j;

    aput-object v0, p1, v6

    aput-object v1, p1, v7

    aput-object v5, p1, v3

    aput-object v8, p1, v2

    aput-object v9, p1, v4

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_216
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x30

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_220
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x31

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_22a
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x32

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_234
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304a0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_244
    check-cast p1, Lkg/k;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0xba3e00000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xba4100000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_25a
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13050e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_26a
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x28

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_274
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v1}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_27c
    check-cast p1, Lkg/k;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    xor-int/2addr p1, v7

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_28a
    check-cast p1, Lkg/k;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    xor-int/2addr p1, v7

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_298
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_29f
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_2a6
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v1}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_2ae
    check-cast p1, Lkg/k;

    const-string p1, "\ud83c\udd97 OK"

    return-object p1

    :pswitch_2b3
    check-cast p1, Lkg/k;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0x86d000000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130123

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x86d400000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :pswitch_2d5
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13042f

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_2e6
    .packed-switch 0x0
        :pswitch_2d5
        :pswitch_2b3
        :pswitch_2ae
        :pswitch_2a6
        :pswitch_29f
        :pswitch_298
        :pswitch_28a
        :pswitch_27c
        :pswitch_274
        :pswitch_26a
        :pswitch_25a
        :pswitch_244
        :pswitch_234
        :pswitch_22a
        :pswitch_220
        :pswitch_216
        :pswitch_1a6
        :pswitch_195
        :pswitch_18b
        :pswitch_be
        :pswitch_b4
        :pswitch_a5
        :pswitch_9d
        :pswitch_78
        :pswitch_5d
        :pswitch_4b
        :pswitch_3a
        :pswitch_2d
        :pswitch_20
    .end packed-switch
.end method
