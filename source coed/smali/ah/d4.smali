###### Class ah.d4 (ah.d4)
.class public final synthetic Lah/d4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/d4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget v0, p0, Lah/d4;->a:I

    const-wide/16 v1, 0x3e8

    const v3, 0x7f130491

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_3a6

    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130453

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1c
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130498

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2c
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_39
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_46
    check-cast p1, Lkg/k;

    const/16 p1, 0x4bb

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_4f
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_58
    check-cast p1, Lkg/k;

    new-instance p1, Luc/f;

    const/16 v0, -0x2d0

    const/16 v3, 0x2d0

    invoke-direct {p1, v0, v3, v5}, Luc/d;-><init>(III)V

    const/16 v0, 0x1e

    invoke-static {p1, v0}, Luc/j;->u(Luc/d;I)Luc/d;

    move-result-object p1

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-static {v0}, Ldc/a0;->c(I)I

    move-result v0

    const/16 v3, 0x10

    if-ge v0, v3, :cond_77

    const/16 v0, 0x10

    :cond_77
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {p1}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_80
    move-object v0, p1

    check-cast v0, Luc/e;

    iget-boolean v0, v0, Luc/e;->c:Z

    if-eqz v0, :cond_c6

    move-object v0, p1

    check-cast v0, Luc/e;

    invoke-virtual {v0}, Luc/e;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, -0x80000000

    if-gt v5, v0, :cond_a8

    if-gez v0, :cond_a8

    int-to-long v5, v0

    const-wide/16 v7, -0x3e8

    mul-long v5, v5, v7

    invoke-static {v5, v6}, Lvh/j1;->i(J)Ljava/lang/String;

    move-result-object v0

    const-string v5, "- "

    :goto_a3
    invoke-static {v5, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c2

    :cond_a8
    if-nez v0, :cond_b8

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v5, 0x7f13039e

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_c2

    :cond_b8
    int-to-long v5, v0

    mul-long v5, v5, v1

    invoke-static {v5, v6}, Lvh/j1;->i(J)Ljava/lang/String;

    move-result-object v0

    const-string v5, "+ "

    goto :goto_a3

    :goto_c2
    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_80

    :cond_c6
    return-object v3

    :pswitch_c7
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x21

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_d1
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->g1:Lkg/g3;

    invoke-virtual {p1, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_ed

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e2

    goto :goto_ed

    :cond_e2
    new-instance v0, Lah/c4;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Lah/c4;-><init>(I)V

    invoke-static {p1, v0}, Lvh/a0;->b(Ljava/lang/String;Lpc/l;)V

    goto :goto_137

    :cond_ed
    :goto_ed
    new-instance p1, Ljava/io/File;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "logopack"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_119

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_116

    array-length v1, v0

    const/4 v2, 0x0

    :goto_10c
    if-ge v2, v1, :cond_116

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_10c

    :cond_116
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_119
    sget-object p1, Lcg/l;->x:Lcg/l;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcg/k;->h(Lcg/l;Ljava/lang/String;)V

    sput-boolean v4, Lvh/a0;->a:Z

    const/16 p1, 0x1f4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/s;

    invoke-direct {v1, v4}, Lah/s;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    :goto_137
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_13a
    check-cast p1, Lkg/k;

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->c:Landroidx/lifecycle/x;

    invoke-virtual {v0}, Landroidx/lifecycle/w;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lhh/o;

    if-nez v1, :cond_14e

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    if-eqz p1, :cond_188

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    goto :goto_188

    :cond_14e
    invoke-virtual {v0}, Landroidx/lifecycle/w;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhh/o;

    if-nez v0, :cond_159

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_18a

    :cond_159
    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lkg/o;

    invoke-direct {v3, p1, v0}, Lkg/o;-><init>(Landroid/app/Activity;Lhh/o;)V

    const-wide/16 v4, 0x0

    cmp-long p1, v1, v4

    if-gtz p1, :cond_17d

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_188

    :cond_17d
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_188
    :goto_188
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_18a
    return-object p1

    :pswitch_18b
    check-cast p1, Lkg/k;

    sget-boolean v0, Lkg/v0$a;->o:Z

    if-eqz v0, :cond_196

    iget-boolean p1, p1, Lkg/k;->f:Z

    if-eqz p1, :cond_196

    const/4 v4, 0x1

    :cond_196
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_19b
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130445

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1ab
    check-cast p1, Lkg/k;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0x89f300000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f13004a

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x89f700000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :pswitch_1cd
    check-cast p1, Lkg/k;

    const-wide v0, 0x890000000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lgg/a;

    const/16 v0, 0x28

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1e1
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130490

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1f1
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130173

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_201
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x48

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_20b
    check-cast p1, Lkg/k;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->g()Ljava/util/Map;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_227
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25d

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

    if-nez v1, :cond_24a

    const-string v1, ""

    goto :goto_254

    :cond_24a
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_254
    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_227

    :cond_25d
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_266
    if-ge v4, v1, :cond_286

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v4, 0x1

    move-object v3, v2

    check-cast v3, Lcc/j;

    iget-object v3, v3, Lcc/j;->a:Ljava/lang/Object;

    const-string v5, "soft_vlc"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_282

    invoke-static {}, Lhg/b;->b()Z

    move-result v3

    if-nez v3, :cond_282

    goto :goto_266

    :cond_282
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_266

    :cond_286
    invoke-static {p1}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_28b
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130112

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_29b
    check-cast p1, Lkg/k;

    const-wide v0, 0xb8e900000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean p1, Lkg/a;->a:Z

    if-nez p1, :cond_2ac

    goto :goto_2bf

    :cond_2ac
    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result p1

    if-eqz p1, :cond_2be

    sget-object p1, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {p1, v5}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int p1, v0

    if-gtz p1, :cond_2be

    goto :goto_2bf

    :cond_2be
    const/4 v4, 0x1

    :goto_2bf
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_2c4
    check-cast p1, Lkg/k;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v0, 0xb7a100000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130060

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0xb7a500000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :pswitch_2e6
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130460

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2f6
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304c9

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_306
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13050f

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_316
    check-cast p1, Lkg/k;

    iget-boolean v0, p1, Lkg/k;->h:Z

    if-eqz v0, :cond_31d

    goto :goto_33c

    :cond_31d
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_33c

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    if-eqz v0, :cond_32c

    goto :goto_33c

    :cond_32c
    sget-object v0, Lnh/e;->a:Ljava/util/List;

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {p1}, Lnh/e;->b(Landroid/app/Activity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v5, :cond_33b

    goto :goto_33c

    :cond_33b
    const/4 v4, 0x1

    :cond_33c
    :goto_33c
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_341
    check-cast p1, Lfh/c$a;

    iget-boolean v0, p1, Lfh/c$a;->a:Z

    if-eqz v0, :cond_348

    goto :goto_34e

    :cond_348
    iget-boolean p1, p1, Lfh/c$a;->b:Z

    if-eqz p1, :cond_34d

    goto :goto_34e

    :cond_34d
    const/4 v4, 0x1

    :goto_34e
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_353
    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v1, 0x83e900000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v2, v5, [Ljava/lang/Object;

    aput-object p1, v2, v4

    invoke-static {v2, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x83ee00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1

    :pswitch_378
    check-cast p1, Lah/q5$a;

    iget-boolean p1, p1, Lah/q5$a;->b:Z

    xor-int/2addr p1, v5

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_382
    check-cast p1, Ljh/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget p1, p1, Lfg/c;->r:I

    int-to-long v6, p1

    mul-long v6, v6, v1

    const/16 p1, 0xe

    invoke-static {p1, v6, v7}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v2, v6

    cmp-long p1, v0, v2

    if-gez p1, :cond_39f

    const/4 v4, 0x1

    :cond_39f
    xor-int/lit8 p1, v4, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_3a6
    .packed-switch 0x0
        :pswitch_382
        :pswitch_378
        :pswitch_353
        :pswitch_341
        :pswitch_316
        :pswitch_306
        :pswitch_2f6
        :pswitch_2e6
        :pswitch_2c4
        :pswitch_29b
        :pswitch_28b
        :pswitch_20b
        :pswitch_201
        :pswitch_1f1
        :pswitch_1e1
        :pswitch_1cd
        :pswitch_1ab
        :pswitch_19b
        :pswitch_18b
        :pswitch_13a
        :pswitch_d1
        :pswitch_c7
        :pswitch_58
        :pswitch_4f
        :pswitch_46
        :pswitch_39
        :pswitch_2c
        :pswitch_1c
    .end packed-switch
.end method
