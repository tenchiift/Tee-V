###### Class jh.r (jh.r)
.class public final synthetic Ljh/r;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/lang/String;Ljh/j;)V
    .registers 4

    const/4 p2, 0x0

    iput p2, p0, Ljh/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/r;->b:Ljava/lang/Object;

    iput-object p3, p0, Ljh/r;->c:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lng/c;Ljava/lang/Object;I)V
    .registers 4

    iput p3, p0, Ljh/r;->a:I

    iput-object p1, p0, Ljh/r;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljh/r;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lvg/a1$e;Landroid/util/JsonReader;Ljava/lang/String;)V
    .registers 4

    const/4 p3, 0x4

    iput p3, p0, Ljh/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/r;->c:Ljava/lang/Object;

    iput-object p2, p0, Ljh/r;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lvg/u0$c;Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 p3, 0x3

    iput p3, p0, Ljh/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/r;->c:Ljava/lang/Object;

    iput-object p2, p0, Ljh/r;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 25

    move-object/from16 v0, p0

    iget v1, v0, Ljh/r;->a:I

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    iget-object v3, v0, Ljh/r;->b:Ljava/lang/Object;

    iget-object v4, v0, Ljh/r;->c:Ljava/lang/Object;

    const/4 v5, 0x0

    packed-switch v1, :pswitch_data_368

    check-cast v4, Lvg/a1$e;

    check-cast v3, Landroid/util/JsonReader;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-string v2, "direct_source"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lvg/a1$e;->j:Ljava/lang/String;

    goto :goto_2c

    :cond_29
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_2c
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2f
    check-cast v4, Lvg/u0$c;

    check-cast v3, Landroid/util/JsonReader;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-wide v5, 0x498100000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_374

    goto :goto_ad

    :sswitch_47
    const-wide v5, 0x498800000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_57

    goto :goto_ad

    :cond_57
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result v1

    iput v1, v4, Lvg/u0$c;->b:I

    goto :goto_ca

    :sswitch_5e
    const-wide v5, 0x499e00000000L    # 3.99911326765315E-310

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ad

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    const-wide v5, 0x49a300000000L    # 4.00017426554863E-310

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v5, 0x50a000000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v1, v4, Lvg/u0$c;->a:Ljava/lang/String;

    goto :goto_ca

    :sswitch_87
    const-wide v5, 0x499a00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_97

    goto :goto_ad

    :cond_97
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result v1

    iput v1, v4, Lvg/u0$c;->c:I

    goto :goto_ca

    :sswitch_9e
    const-wide v5, 0x498e00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b1

    :cond_ad
    :goto_ad
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_ca

    :cond_b1
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    const-wide v5, 0x49b300000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v5, 0x50a800000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v1, v4, Lvg/u0$c;->d:Ljava/lang/String;

    :goto_ca
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_cd
    check-cast v3, Lng/c;

    check-cast v4, Lpc/a;

    move-object/from16 v5, p1

    check-cast v5, Lsh/h;

    const-wide v6, 0x71d900000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v6, 0x7f130507

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x71dd00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v6, 0x7f130137

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x71ed00000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v2, " ("

    const-string v7, ")"

    invoke-static {v1, v2, v6, v7}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v3, Lng/c;->b:Ljava/lang/String;

    new-instance v11, Lgg/a;

    const/16 v1, 0x43

    invoke-direct {v11, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lah/z0;

    const/4 v2, 0x4

    invoke-direct {v1, v2, v3, v4}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v22, 0xffdc

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_138
    check-cast v3, Lng/c;

    check-cast v4, Lnh/l;

    iget-object v1, v4, Lnh/l;->b:Lnh/u;

    move-object/from16 v9, p1

    check-cast v9, Lng/e;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    const/16 v4, 0x36

    invoke-static {v2, v3, v5, v4}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_157

    goto :goto_158

    :cond_157
    move-object v3, v4

    :goto_158
    if-nez v3, :cond_164

    iget-object v2, v1, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    invoke-static {v9, v2}, Lstudio/scillarium/ottnavigator/ui/Bread$b;->a(Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;)Lstudio/scillarium/ottnavigator/ui/Bread;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v3

    :cond_164
    iget-object v6, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v10, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v3, :cond_16d

    iget-object v4, v3, Lng/c;->c:Ljava/lang/String;

    goto :goto_173

    :cond_16d
    iget-object v1, v9, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_173

    iget-object v4, v1, Lng/c;->c:Ljava/lang/String;

    :cond_173
    :goto_173
    iget-object v1, v9, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v10, v4, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v14, 0x0

    const/16 v15, 0x70

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    invoke-static/range {v6 .. v15}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_186
    check-cast v3, Landroid/util/JsonReader;

    check-cast v4, Ljh/j;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v6, 0x1

    const/4 v7, 0x6

    const/16 v8, 0x2c

    sparse-switch v2, :sswitch_data_386

    goto/16 :goto_34f

    :sswitch_19b
    const-string v2, "country"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a5

    goto/16 :goto_34f

    :cond_1a5
    iget-object v1, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [C

    aput-char v8, v3, v5

    invoke-static {v2, v3, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1be
    :goto_1be
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1d4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1be

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1be

    :cond_1d4
    iput-object v3, v1, Lfg/c;->n:Ljava/util/List;

    goto/16 :goto_365

    :sswitch_1d8
    const-string v2, "rating_imdb"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ec

    goto/16 :goto_34f

    :sswitch_1e2
    const-string v2, "rating_kp"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ec

    goto/16 :goto_34f

    :cond_1ec
    iget-object v1, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextDouble()D

    move-result-wide v2

    iput-wide v2, v1, Lfg/c;->q:D

    goto/16 :goto_365

    :sswitch_1f6
    const-string v2, "director"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_200

    goto/16 :goto_34f

    :cond_200
    iget-object v1, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [C

    aput-char v8, v3, v5

    invoke-static {v2, v3, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_219
    :goto_219
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_22f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_219

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_219

    :cond_22f
    iput-object v3, v1, Lfg/c;->e:Ljava/util/List;

    goto/16 :goto_365

    :sswitch_233
    const-string v2, "genre"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23d

    goto/16 :goto_34f

    :cond_23d
    iget-object v1, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [C

    aput-char v8, v3, v5

    invoke-static {v2, v3, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_256
    :goto_256
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_26c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_256

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_256

    :cond_26c
    iput-object v3, v1, Lfg/c;->c:Ljava/util/List;

    goto/16 :goto_365

    :sswitch_270
    const-string v2, "about"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27a

    goto/16 :goto_34f

    :cond_27a
    iget-object v1, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_28c

    iget-object v2, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v2

    :cond_28c
    iput-object v2, v1, Lfg/c;->b:Ljava/lang/String;

    goto/16 :goto_365

    :sswitch_290
    const-string v2, "name"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29a

    goto/16 :goto_34f

    :cond_29a
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lvh/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v5, v7}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2b7
    :goto_2b7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2cd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2b7

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b7

    :cond_2cd
    const/4 v9, 0x0

    const/16 v10, 0x3e

    const-string v6, " "

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_365

    iget-object v2, v4, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2e9

    goto :goto_2ea

    :cond_2e9
    move-object v1, v2

    :goto_2ea
    invoke-virtual {v4, v1}, Ljh/j;->k(Ljava/lang/String;)V

    goto/16 :goto_365

    :sswitch_2ef
    const-string v2, "cast"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f8

    goto :goto_34f

    :cond_2f8
    iget-object v1, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [C

    aput-char v8, v3, v5

    invoke-static {v2, v3, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_311
    :goto_311
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_327

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_311

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_311

    :cond_327
    iput-object v3, v1, Lfg/c;->d:Ljava/util/List;

    goto :goto_365

    :sswitch_32a
    const-string v2, "released"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_333

    goto :goto_34f

    :cond_333
    iget-object v1, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v4, Ljh/j;->c:Lfg/c;

    iget v3, v3, Lfg/c;->f:I

    invoke-static {v3}, La4/c;->e(I)V

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v1, Lfg/c;->f:I

    goto :goto_365

    :sswitch_347
    const-string v2, "poster"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_353

    :goto_34f
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_365

    :cond_353
    iget-object v1, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_363

    iget-object v2, v4, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->p:Ljava/lang/String;

    :cond_363
    iput-object v2, v1, Lfg/c;->p:Ljava/lang/String;

    :cond_365
    :goto_365
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_368
    .packed-switch 0x0
        :pswitch_186
        :pswitch_138
        :pswitch_cd
        :pswitch_2f
    .end packed-switch

    :sswitch_data_374
    .sparse-switch
        -0x66ca7c04 -> :sswitch_9e
        0x188db -> :sswitch_87
        0x36452d -> :sswitch_5e
        0x68ac462 -> :sswitch_47
    .end sparse-switch

    :sswitch_data_386
    .sparse-switch
        -0x3a8f02b3 -> :sswitch_347
        -0x20dc26c3 -> :sswitch_32a
        0x2e7b3f -> :sswitch_2ef
        0x337a8b -> :sswitch_290
        0x585238d -> :sswitch_270
        0x5db0983 -> :sswitch_233
        0xeaa538c -> :sswitch_1f6
        0x14897f47 -> :sswitch_1e2
        0x1825e204 -> :sswitch_1d8
        0x39175796 -> :sswitch_19b
    .end sparse-switch
.end method
