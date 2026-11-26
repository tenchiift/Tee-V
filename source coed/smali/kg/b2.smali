###### Class kg.b2 (kg.b2)
.class public final synthetic Lkg/b2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/b2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Lkg/b2;->a:I

    const/16 v1, 0x2f

    const/4 v2, 0x2

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    const/4 v7, 0x1

    packed-switch v0, :pswitch_data_302

    check-cast p1, Lnh/u;

    new-instance p1, Lcc/o;

    const/16 v0, 0x1d7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130413

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1, v5}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :pswitch_29
    check-cast p1, Lkg/k;

    new-instance p1, Luc/f;

    const/16 v0, 0x78

    invoke-direct {p1, v3, v0, v7}, Luc/d;-><init>(III)V

    invoke-static {p1, v3}, Luc/j;->u(Luc/d;I)Luc/d;

    move-result-object p1

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-static {v0}, Ldc/a0;->c(I)I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_44

    const/16 v0, 0x10

    :cond_44
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {p1}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4d
    move-object v0, p1

    check-cast v0, Luc/e;

    iget-boolean v0, v0, Luc/e;->c:Z

    if-eqz v0, :cond_77

    move-object v0, p1

    check-cast v0, Luc/e;

    invoke-virtual {v0}, Luc/e;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lvh/n;->a:Lag/x;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    long-to-double v5, v5

    mul-double v3, v3, v5

    double-to-long v3, v3

    invoke-static {v3, v4}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4d

    :cond_77
    return-object v1

    :pswitch_78
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5aae00000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lvg/x;

    new-instance v1, Lah/m2;

    const/16 v2, 0x8

    invoke-direct {v1, p1, v2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const/4 p1, 0x7

    invoke-direct {v0, v5, v5, v1, p1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object v0

    :pswitch_90
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5b9300000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lvg/x;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lah/l5;

    const/16 v3, 0xa

    invoke-direct {v2, p1, v3}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    const/4 p1, 0x6

    invoke-direct {v0, v1, v5, v2, p1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object v0

    :pswitch_ac
    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget-object p1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {}, Lah/b3;->a()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_b9
    check-cast p1, Landroid/view/View;

    const-wide v0, 0x65f000000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_ca

    const/4 v4, 0x1

    :cond_ca
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_cf
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/f3;->D:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_da

    goto :goto_e6

    :cond_da
    sget-object p1, Llh/b0;->a:Luc/f;

    sget-object p1, Lkg/f3;->C:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->d()I

    move-result p1

    invoke-static {p1}, Llh/b0;->a(I)Ljava/lang/String;

    move-result-object p1

    :goto_e6
    return-object p1

    :pswitch_e7
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x1e

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_f1
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304f0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f13001e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ", "

    const-string v2, "\u2026"

    invoke-static {p1, v1, v0, v2}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_114
    check-cast p1, Lkg/k;

    new-instance v0, Lsh/j0;

    const/16 v1, 0x1d

    invoke-direct {v0, v5, v5, v1}, Lsh/j0;-><init>(Lkg/g3;Lpc/a;I)V

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Lsh/j0;->m(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_125
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130426

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_135
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_13c
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x32

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_146
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_14d
    check-cast p1, Lkg/k;

    const-wide v0, 0xba1200000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x894

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_15e
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130336

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_16e
    check-cast p1, Lkg/k;

    iget-boolean p1, p1, Lkg/k;->f:Z

    if-nez p1, :cond_17d

    sget-object p1, Lah/x3;->a:Lcc/n;

    invoke-static {}, Lah/x3;->b()Z

    move-result p1

    if-eqz p1, :cond_17d

    const/4 v4, 0x1

    :cond_17d
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_182
    check-cast p1, Lkg/k;

    const-string p1, "\ud83d\udd09 VOL-"

    return-object p1

    :pswitch_187
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v1}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_18f
    check-cast p1, Lkg/k;

    const-string p1, "F12"

    return-object p1

    :pswitch_194
    check-cast p1, Lkg/k;

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    xor-int/2addr p1, v7

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1a2
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130103

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1d7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v2

    if-eqz v2, :cond_1cf

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v1, v2}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1d3

    :cond_1cf
    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    :goto_1d3
    invoke-static {v0, v1, p1, v7}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    :cond_1d7
    const-string v0, "0-9: "

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1de
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v1}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1e6
    check-cast p1, Lkg/k;

    const-string p1, "\u25bd PgDown"

    return-object p1

    :pswitch_1eb
    check-cast p1, Lkg/k;

    const-wide v0, 0x868f00000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x454

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1fc
    check-cast p1, Lkg/k;

    const-wide v0, 0x856f00000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13011a

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x857300000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_21c
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304b3

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_22c
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lkg/g3;->p:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_24c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_282

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-nez v1, :cond_26f

    const-string v1, ""

    goto :goto_279

    :cond_26f
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_279
    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_24c

    :cond_282
    invoke-static {v0}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_287
    check-cast p1, Lkg/k;

    const/16 p1, 0x6c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_290
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13006f

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcc/j;

    const-string v1, "4"

    invoke-direct {v0, v1, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f130074

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcc/j;

    const-string v5, "0"

    invoke-direct {v1, v5, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f130070

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v5, Lcc/j;

    const-string v6, "1"

    invoke-direct {v5, v6, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f130071

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v6, Lcc/j;

    const-string v8, "2"

    invoke-direct {v6, v8, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x7f130072

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v8, Lcc/j;

    const-string v9, "3"

    invoke-direct {v8, v9, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array p1, v3, [Lcc/j;

    aput-object v0, p1, v4

    aput-object v1, p1, v7

    aput-object v5, p1, v2

    const/4 v0, 0x3

    aput-object v6, p1, v0

    const/4 v0, 0x4

    aput-object v8, p1, v0

    invoke-static {p1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_302
    .packed-switch 0x0
        :pswitch_290
        :pswitch_287
        :pswitch_22c
        :pswitch_21c
        :pswitch_1fc
        :pswitch_1eb
        :pswitch_1e6
        :pswitch_1de
        :pswitch_1a2
        :pswitch_194
        :pswitch_18f
        :pswitch_187
        :pswitch_182
        :pswitch_16e
        :pswitch_15e
        :pswitch_14d
        :pswitch_146
        :pswitch_13c
        :pswitch_135
        :pswitch_125
        :pswitch_114
        :pswitch_f1
        :pswitch_e7
        :pswitch_cf
        :pswitch_b9
        :pswitch_ac
        :pswitch_90
        :pswitch_78
        :pswitch_29
    .end packed-switch
.end method
