###### Class jh.m (jh.m)
.class public final Ljh/m;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/io/BufferedReader;)Ljava/util/ArrayList;
    .registers 10

    new-instance v3, Ljh/j;

    sget-object v0, Lng/j;->f:Lng/j;

    const/4 v1, 0x0

    invoke-direct {v3, v1, v0}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-static {}, Ljh/b0;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 v2, 0x22f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, v3, Ljh/j;->g:Ljava/lang/Integer;

    const-string v2, "root_vod"

    const-string v4, "_bt"

    invoke-virtual {v3, v4, v2}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v4

    new-instance v4, Ljh/j;

    invoke-direct {v4, v1, v0}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-static {}, Ljh/b0;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 v0, 0x331

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v4, Ljh/j;->g:Ljava/lang/Integer;

    const-string v0, "root_series"

    invoke-virtual {v4, v2, v0}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lfh/g;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/util/EnumMap;

    const-class v0, Lfh/g$b;

    invoke-direct {v2, v0}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    new-instance v8, Lfh/j;

    invoke-direct {v8}, Lfh/j;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Ljh/l;

    invoke-direct/range {v0 .. v8}, Ljh/l;-><init>(Lfh/g;Ljava/util/EnumMap;Ljh/j;Ljh/j;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/ArrayList;Lfh/j;)V

    invoke-static {p0, v0}, Lnc/f;->a(Ljava/io/Reader;Lpc/l;)V

    const/4 p0, 0x2

    new-array p0, p0, [Ljh/j;

    const/4 v0, 0x0

    aput-object v3, p0, v0

    const/4 v1, 0x1

    aput-object v4, p0, v1

    invoke-static {p0}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_76
    :goto_76
    if-ge v0, v2, :cond_8d

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    move-object v4, v3

    check-cast v4, Ljh/j;

    iget-object v4, v4, Ljh/j;->d:Lag/y;

    invoke-virtual {v4}, Lag/y;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_76

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_76

    :cond_8d
    return-object v1
.end method

###### Class jh.l (jh.l)
.class public final synthetic Ljh/l;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljava/util/EnumMap;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Ljh/j;

.field public final synthetic d:Ljava/util/HashMap;

.field public final synthetic e:Ljava/util/HashMap;

.field public final synthetic f:Ljava/util/ArrayList;

.field public final synthetic g:Lfh/j;


# direct methods
.method public synthetic constructor <init>(Lfh/g;Ljava/util/EnumMap;Ljh/j;Ljh/j;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/ArrayList;Lfh/j;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ljh/l;->a:Ljava/util/EnumMap;

    iput-object p3, p0, Ljh/l;->b:Ljh/j;

    iput-object p4, p0, Ljh/l;->c:Ljh/j;

    iput-object p5, p0, Ljh/l;->d:Ljava/util/HashMap;

    iput-object p6, p0, Ljh/l;->e:Ljava/util/HashMap;

    iput-object p7, p0, Ljh/l;->f:Ljava/util/ArrayList;

    iput-object p8, p0, Ljh/l;->g:Lfh/j;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :cond_f
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x23

    iget-object v5, v0, Ljh/l;->a:Ljava/util/EnumMap;

    if-ne v3, v4, :cond_1f

    invoke-static {v1, v5}, Lfh/g;->a(Ljava/lang/String;Ljava/util/EnumMap;)V

    goto/16 :goto_3a8

    :cond_1f
    sget-object v3, Lvg/z;->a:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_32

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_32

    goto/16 :goto_3a8

    :cond_32
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_36
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3a8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v1, v4, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_36

    sget-object v3, Lfh/g$b;->e:Lfh/g$b;

    invoke-virtual {v5, v3}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_3a8

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5a

    goto/16 :goto_3a8

    :cond_5a
    const-string v4, "/movie/"

    invoke-static {v1, v4, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_6d

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_121

    :cond_6d
    const-string v4, "/movies/"

    invoke-static {v1, v4, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_80

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_121

    :cond_80
    const-string v4, "/series/"

    invoke-static {v1, v4, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_93

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_121

    :cond_93
    sget-object v4, Lfh/g$b;->w:Lfh/g$b;

    invoke-virtual {v5, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "movie"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ac

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_121

    :cond_ac
    invoke-virtual {v5, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "series"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c2

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_121

    :cond_c2
    invoke-virtual {v5, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d6

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_121

    :cond_d6
    sget-object v4, Lvg/z;->d:Ljava/util/Set;

    const-wide v7, 0xb6900000000L

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_111

    const/16 v8, 0x2e

    invoke-static {v8, v7, v7}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_111

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_f8

    goto :goto_112

    :cond_f8
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    const-wide v10, 0xb6b00000000L

    invoke-static {v10, v11, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-wide v10, 0xb7b00000000L

    invoke-static {v10, v11, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_112

    :cond_111
    const/4 v7, 0x0

    :goto_112
    invoke-static {v4, v7}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_121
    iget-object v4, v8, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    iget-object v7, v8, Lcc/j;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-nez v4, :cond_13b

    if-nez v7, :cond_13b

    invoke-virtual {v5}, Ljava/util/EnumMap;->clear()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :cond_13b
    sget-object v8, Lfh/g$b;->i:Lfh/g$b;

    invoke-virtual {v5, v8}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_145

    const/4 v8, 0x1

    goto :goto_146

    :cond_145
    const/4 v8, 0x0

    :goto_146
    sget-object v10, Lfh/g$b;->g:Lfh/g$b;

    invoke-virtual {v5, v10}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    sget-object v11, Lfh/g$b;->m:Lfh/g$b;

    invoke-virtual {v5, v11}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v3}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v12, 0x7c

    invoke-static {v3, v12}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v13

    const/4 v14, 0x5

    if-eqz v13, :cond_18f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v13

    if-le v13, v14, :cond_18f

    const/4 v13, 0x3

    invoke-virtual {v3, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-ne v13, v12, :cond_18f

    const/4 v12, 0x4

    invoke-virtual {v3, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_18f
    iget-object v12, v0, Ljh/l;->b:Ljh/j;

    iget-object v13, v0, Ljh/l;->c:Ljh/j;

    if-nez v10, :cond_19a

    if-eqz v4, :cond_198

    goto :goto_1e1

    :cond_198
    :goto_198
    move-object v12, v13

    goto :goto_1e1

    :cond_19a
    if-eqz v4, :cond_1bf

    iget-object v4, v0, Ljh/l;->d:Ljava/util/HashMap;

    invoke-virtual {v4, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljh/j;

    if-nez v13, :cond_198

    new-instance v13, Ljh/j;

    sget-object v15, Lng/j;->f:Lng/j;

    invoke-direct {v13, v12, v15}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v13, v10}, Ljh/j;->k(Ljava/lang/String;)V

    if-eqz v8, :cond_1b6

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v15, v13, Ljh/j;->o:Ljava/lang/Boolean;

    :cond_1b6
    iget-object v12, v12, Ljh/j;->d:Lag/y;

    invoke-virtual {v12, v13}, Lag/y;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, v10, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_198

    :cond_1bf
    iget-object v4, v0, Ljh/l;->e:Ljava/util/HashMap;

    invoke-virtual {v4, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljh/j;

    if-nez v12, :cond_1e1

    new-instance v12, Ljh/j;

    sget-object v15, Lng/j;->f:Lng/j;

    invoke-direct {v12, v13, v15}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v12, v10}, Ljh/j;->k(Ljava/lang/String;)V

    if-eqz v8, :cond_1d9

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v15, v12, Ljh/j;->o:Ljava/lang/Boolean;

    :cond_1d9
    iget-object v13, v13, Ljh/j;->d:Lag/y;

    invoke-virtual {v13, v12}, Lag/y;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, v10, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1e1
    :goto_1e1
    iget-object v4, v12, Ljh/j;->d:Lag/y;

    if-eqz v7, :cond_332

    sget-object v7, Lfh/g$b;->Q:Lfh/g$b;

    invoke-virtual {v5, v7}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const/16 v10, 0xa

    if-eqz v7, :cond_1fc

    invoke-static {v10, v7}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    if-eqz v7, :cond_1fc

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    goto :goto_1fd

    :cond_1fc
    const/4 v7, 0x0

    :goto_1fd
    sget-object v13, Lfh/g$b;->R:Lfh/g$b;

    invoke-virtual {v5, v13}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-eqz v13, :cond_212

    invoke-static {v10, v13}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_212

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    goto :goto_213

    :cond_212
    const/4 v10, 0x0

    :goto_213
    if-nez v7, :cond_296

    if-nez v10, :cond_296

    iget-object v13, v0, Ljh/l;->f:Ljava/util/ArrayList;

    invoke-static {v3, v13}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v15

    const/4 v6, 0x0

    :goto_221
    if-ge v6, v15, :cond_296

    invoke-virtual {v13, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, v16

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    move-object/from16 v17, v1

    const/4 v1, 0x2

    if-gt v1, v9, :cond_290

    if-ge v9, v14, :cond_290

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_290

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v1, 0x45

    const-string v14, ""

    if-eq v9, v1, :cond_25d

    const/16 v1, 0x53

    if-eq v9, v1, :cond_25b

    const/16 v1, 0x65

    if-eq v9, v1, :cond_25d

    const/16 v1, 0x73

    if-eq v9, v1, :cond_25b

    goto :goto_290

    :cond_25b
    const/4 v1, 0x1

    goto :goto_260

    :cond_25d
    const/4 v1, 0x1

    const/4 v9, 0x0

    goto :goto_279

    :goto_260
    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_291

    const/4 v9, 0x0

    invoke-static {v3, v2, v14, v9}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_277
    move-object v3, v2

    goto :goto_291

    :goto_279
    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    if-lez v10, :cond_291

    invoke-static {v3, v2, v14, v9}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_277

    :cond_290
    :goto_290
    const/4 v1, 0x1

    :cond_291
    :goto_291
    move-object/from16 v1, v17

    const/4 v2, 0x0

    const/4 v14, 0x5

    goto :goto_221

    :cond_296
    move-object/from16 v17, v1

    sget-object v1, Lfh/g$b;->O:Lfh/g$b;

    invoke-virtual {v5, v1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v2, Lfh/g$b;->P:Lfh/g$b;

    invoke-virtual {v5, v2}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_2ab

    move-object v2, v3

    :cond_2ab
    if-eqz v1, :cond_2e5

    invoke-virtual {v4}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2b1
    move-object v9, v6

    check-cast v9, Lag/y$a;

    invoke-virtual {v9}, Lag/y$a;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2cb

    invoke-virtual {v9}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v13, v9

    check-cast v13, Ljh/j;

    iget-object v13, v13, Ljh/j;->m:Ljava/lang/String;

    invoke-static {v13, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2b1

    move-object v6, v9

    goto :goto_2cc

    :cond_2cb
    const/4 v6, 0x0

    :goto_2cc
    check-cast v6, Ljh/j;

    if-nez v6, :cond_2e3

    new-instance v6, Ljh/j;

    sget-object v9, Lng/j;->f:Lng/j;

    invoke-direct {v6, v12, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v6, v2}, Ljh/j;->k(Ljava/lang/String;)V

    iput-object v1, v6, Ljh/j;->m:Ljava/lang/String;

    iget-object v1, v6, Ljh/j;->c:Lfg/c;

    iput-object v11, v1, Lfg/c;->p:Ljava/lang/String;

    invoke-virtual {v4, v6}, Lag/y;->add(Ljava/lang/Object;)Z

    :cond_2e3
    move-object v12, v6

    goto :goto_31b

    :cond_2e5
    invoke-virtual {v4}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2e9
    move-object v6, v1

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_304

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Ljh/j;

    iget-object v9, v9, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v9, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2e9

    goto :goto_305

    :cond_304
    const/4 v6, 0x0

    :goto_305
    check-cast v6, Ljh/j;

    if-nez v6, :cond_2e3

    new-instance v1, Ljh/j;

    sget-object v6, Lng/j;->f:Lng/j;

    invoke-direct {v1, v12, v6}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v1, v3}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v6, v1, Ljh/j;->c:Lfg/c;

    iput-object v11, v6, Lfg/c;->p:Ljava/lang/String;

    invoke-virtual {v4, v1}, Lag/y;->add(Ljava/lang/Object;)Z

    move-object v12, v1

    :goto_31b
    sget-object v1, Lfh/g$b;->P:Lfh/g$b;

    invoke-virtual {v5, v1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_330

    iget-object v1, v12, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_330

    invoke-virtual {v12, v2}, Ljh/j;->k(Ljava/lang/String;)V

    :cond_330
    move v1, v7

    goto :goto_336

    :cond_332
    move-object/from16 v17, v1

    const/4 v1, 0x0

    const/4 v10, 0x0

    :goto_336
    new-instance v2, Ljh/j;

    sget-object v4, Lng/j;->g:Lng/j;

    invoke-direct {v2, v12, v4}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v2, v3}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v3, v2, Ljh/j;->c:Lfg/c;

    iget-object v4, v0, Ljh/l;->g:Lfh/j;

    const/4 v9, 0x0

    invoke-virtual {v4, v3, v9}, Lfh/j;->c(Lfg/c;I)V

    iget-object v3, v2, Ljh/j;->c:Lfg/c;

    iput v1, v3, Lfg/c;->j:I

    iput v10, v3, Lfg/c;->k:I

    iput-object v11, v3, Lfg/c;->p:Ljava/lang/String;

    invoke-static/range {v17 .. v17}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Ljh/j;->j:Ljava/lang/String;

    if-eqz v8, :cond_360

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v1, v2, Ljh/j;->o:Ljava/lang/Boolean;

    :cond_360
    sget-object v1, Lfh/g$b;->W:Ljc/a;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_366
    :goto_366
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_384

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfh/g$b;

    iget-object v4, v3, Lfh/g$b;->c:Ljava/lang/String;

    if-eqz v4, :cond_366

    invoke-virtual {v5, v3}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_366

    iget-object v3, v3, Lfh/g$b;->c:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_366

    :cond_384
    sget-object v1, Lfh/g$b;->S:Lfh/g$b;

    invoke-virtual {v5, v1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_392

    iget-object v3, v2, Ljh/j;->c:Lfg/c;

    iput-object v1, v3, Lfg/c;->s:Ljava/lang/String;

    :cond_392
    sget-object v1, Lfh/g$b;->T:Lfh/g$b;

    invoke-virtual {v5, v1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_3a0

    iget-object v3, v2, Ljh/j;->c:Lfg/c;

    iput-object v1, v3, Lfg/c;->t:Ljava/lang/String;

    :cond_3a0
    iget-object v1, v12, Ljh/j;->d:Lag/y;

    invoke-virtual {v1, v2}, Lag/y;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5}, Ljava/util/EnumMap;->clear()V

    :cond_3a8
    :goto_3a8
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method
