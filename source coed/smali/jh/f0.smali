###### Class jh.f0 (jh.f0)
.class public final Ljh/f0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Z


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/f0;->a:Ljava/util/Map;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ljh/f0;->b:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ljh/f0;->c:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ljh/f0;->d:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Ljh/f0;->e:Ljava/util/HashSet;

    invoke-static {}, Lvh/z;->c()Z

    move-result p1

    iput-boolean p1, p0, Ljh/f0;->f:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljh/j;)V
    .registers 8

    invoke-static {p1}, Lvh/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "()"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x2

    invoke-static {v0, p1}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    :cond_19
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x6

    if-le v0, v3, :cond_7c

    const/16 v0, 0x29

    invoke-static {p1, v0}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v0

    if-eqz v0, :cond_7c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x28

    if-ne v0, v4, :cond_7c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    invoke-static {v2, v0, p1}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7c

    const-string v4, "19"

    invoke-static {v0, v4, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_56

    const/16 v4, 0x32

    invoke-static {v0, v4}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v4

    if-eqz v4, :cond_7c

    :cond_56
    invoke-static {v1, v0}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v0

    const/16 v4, 0x76c

    if-gt v4, v0, :cond_7c

    sget-object v4, Lah/m;->a:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-gt v0, v4, :cond_7c

    iget-object v4, p2, Ljh/j;->c:Lfg/c;

    iput v0, v4, Lfg/c;->f:I

    invoke-static {v3, p1}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_7c
    iget-boolean v0, p0, Ljh/f0;->f:Z

    if-eqz v0, :cond_b5

    const-string v0, "\u0421\u0435\u0440\u0438\u044f \u2116"

    invoke-static {p1, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b5

    iget-object v0, p2, Ljh/j;->a:Ljh/j;

    if-eqz v0, :cond_ab

    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    if-eqz v0, :cond_ab

    const-string v3, "\u0421\u0435\u0437\u043e\u043d \u2116"

    invoke-static {v0, v3, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-ne v0, v2, :cond_ab

    iget-object v0, p2, Ljh/j;->a:Ljh/j;

    if-eqz v0, :cond_b5

    iget-object v0, v0, Ljh/j;->a:Ljh/j;

    if-eqz v0, :cond_b5

    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    if-nez v0, :cond_a9

    goto :goto_b5

    :cond_a9
    move-object p1, v0

    goto :goto_b5

    :cond_ab
    iget-object v0, p2, Ljh/j;->a:Ljh/j;

    if-eqz v0, :cond_b5

    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    if-nez v0, :cond_a9

    :cond_b5
    :goto_b5
    invoke-virtual {p2, p1}, Ljh/j;->k(Ljava/lang/String;)V

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .registers 8

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedQuery()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_b

    goto :goto_4f

    :cond_b
    iget-object v0, p0, Ljh/f0;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    sget-object v1, Ljh/g0;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x1

    new-array v2, v2, [C

    const/16 v3, 0x26

    const/4 v4, 0x0

    aput-char v3, v2, v4

    const/4 v3, 0x6

    invoke-static {p1, v2, v3}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2b
    :goto_2b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/16 v5, 0x3d

    invoke-static {v2, v5, v4, v3}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v5

    if-ltz v5, :cond_44

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    goto :goto_45

    :cond_44
    move-object v5, v2

    :goto_45
    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :cond_4f
    :goto_4f
    return-void
.end method

.method public final c(Lah/d5$a;Ljava/lang/String;Ljh/j;)Ljava/util/ArrayList;
    .registers 21

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move-object/from16 v2, p3

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v1, Ljh/f0;->e:Ljava/util/HashSet;

    invoke-virtual {v4, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14

    goto :goto_34

    :cond_14
    const/16 v5, 0x2f

    invoke-static {v5, v0, v0}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, ".m3u8"

    const/4 v8, 0x0

    invoke-static {v6, v7, v8}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_24

    goto :goto_34

    :cond_24
    invoke-virtual {v4, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :try_start_27
    sget-object v4, Lbg/f;->a:Lbg/f;

    iget-object v4, v1, Ljh/f0;->a:Ljava/util/Map;

    const/16 v6, 0xc

    const/4 v7, 0x0

    invoke-static {v0, v4, v7, v6}, Lbg/f;->o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;

    move-result-object v0
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_32} :catch_255

    if-nez v0, :cond_35

    :goto_34
    return-object v3

    :cond_35
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/16 v4, 0x100

    new-array v6, v4, [C

    invoke-virtual {v0, v4}, Ljava/io/BufferedReader;->mark(I)V

    invoke-virtual {v0, v6}, Ljava/io/Reader;->read([C)I

    move-result v4

    invoke-virtual {v0}, Ljava/io/BufferedReader;->reset()V

    const/16 v9, 0x3c

    invoke-static {v6, v9}, Ldc/k;->t([CC)Z

    move-result v6

    if-nez v6, :cond_53

    sget-object v0, Lag/g0;->c:Lcc/n;

    return-object v3

    :cond_53
    sget-object v6, Lvh/h1;->a:Lvh/h1;

    invoke-static {v6, v0}, Lvh/h1;->d(Lvh/h1;Ljava/io/BufferedReader;)Lkh/b;

    move-result-object v0

    iget-object v6, v0, Lkh/b;->a:Lorg/xmlpull/v1/XmlPullParser;

    move-object v9, v7

    move-object v10, v9

    :goto_5d
    :try_start_5d
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v11

    const/4 v12, 0x1

    if-eq v11, v12, :cond_240

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v11
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_68} :catch_b5

    const/4 v13, 0x2

    iget-boolean v14, v1, Ljh/f0;->f:Z

    const-string v15, "channel"

    if-eq v11, v13, :cond_cb

    const/4 v13, 0x3

    if-eq v11, v13, :cond_74

    goto/16 :goto_14e

    :cond_74
    :try_start_74
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_14e

    if-eqz v9, :cond_14e

    iget-object v11, v1, Ljh/f0;->c:Ljava/util/ArrayList;

    iget-object v13, v9, Ljh/j;->c:Lfg/c;

    iget-object v15, v13, Lfg/c;->a:Ljava/lang/String;

    if-eqz v14, :cond_a8

    const-string v14, "\u0421\u0435\u0437\u043e\u043d \u2116"

    invoke-static {v15, v14, v8}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_a8

    invoke-static {v15, v11}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v12, v11}, Lxc/o;->n0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v11

    iput v11, v13, Lfg/c;->j:I

    iget-object v11, v1, Ljh/f0;->b:Ljava/util/ArrayList;

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a8
    if-eqz v10, :cond_bf

    iget-object v11, v9, Ljh/j;->b:Lng/j;

    sget-object v12, Lng/j;->o:Lng/j;

    if-eq v11, v12, :cond_b9

    sget-object v11, Lng/j;->d:Lng/j;

    iput-object v11, v9, Ljh/j;->b:Lng/j;

    goto :goto_b9

    :catch_b5
    move-object/from16 p1, v0

    goto/16 :goto_243

    :cond_b9
    :goto_b9
    iput-object v10, v9, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c6

    :cond_bf
    iget-object v11, v9, Ljh/j;->j:Ljava/lang/String;

    if-eqz v11, :cond_c6

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c6
    :goto_c6
    move-object/from16 p1, v0

    move-object v9, v7

    goto/16 :goto_236

    :cond_cb
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v13

    const/4 v7, 0x4

    sparse-switch v13, :sswitch_data_278

    goto/16 :goto_14e

    :sswitch_d9
    const-string v7, "search_on"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e3

    goto/16 :goto_14e

    :cond_e3
    if-eqz v9, :cond_14e

    sget-object v7, Lng/j;->o:Lng/j;

    iput-object v7, v9, Ljh/j;->b:Lng/j;

    goto/16 :goto_14e

    :sswitch_eb
    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_f2

    goto :goto_14e

    :cond_f2
    new-instance v9, Ljh/j;

    sget-object v7, Lng/j;->f:Lng/j;

    invoke-direct {v9, v2, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    move-object/from16 p1, v0

    const/4 v10, 0x0

    goto/16 :goto_236

    :sswitch_fe
    const-string v12, "playlist_url"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_107

    goto :goto_14e

    :cond_107
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v11

    if-ne v11, v7, :cond_14e

    if-eqz v9, :cond_14e

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v7

    iget-object v10, v1, Ljh/f0;->d:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_11d

    move-object v10, v7

    goto :goto_14e

    :cond_11d
    const/16 v11, 0x3f

    invoke-static {v7, v11}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v11

    if-eqz v11, :cond_128

    const-string v11, "&"

    goto :goto_12a

    :cond_128
    const-string v11, "?"

    :goto_12a
    const-string v12, "&"

    const/4 v14, 0x0

    const/16 v15, 0x3e

    move-object v13, v11

    move-object v11, v12

    const/4 v12, 0x0

    move-object/from16 v16, v13

    const/4 v13, 0x0

    move-object/from16 v5, v16

    invoke-static/range {v10 .. v15}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v10, v5

    :cond_14e
    :goto_14e
    move-object/from16 p1, v0

    goto/16 :goto_236

    :sswitch_152
    const-string v5, "title"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15b

    goto :goto_14e

    :cond_15b
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    if-ne v5, v7, :cond_14e

    if-eqz v9, :cond_14e

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v9}, Ljh/f0;->a(Ljava/lang/String;Ljh/j;)V

    goto :goto_14e

    :sswitch_16b
    const-string v5, "adult"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_174

    goto :goto_14e

    :cond_174
    if-eqz v9, :cond_14e

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    if-ne v5, v7, :cond_14e

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    const-string v7, "1"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iput-object v5, v9, Ljh/j;->o:Ljava/lang/Boolean;

    goto :goto_14e

    :sswitch_18d
    const-string v5, "added"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_196

    goto :goto_14e

    :cond_196
    if-eqz v9, :cond_14e

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    if-ne v5, v7, :cond_14e

    iget-object v5, v9, Ljh/j;->c:Lfg/c;

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v7

    iput v7, v5, Lfg/c;->r:I

    goto :goto_14e

    :sswitch_1ab
    const-string v5, "logo_30x30"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1b4

    goto :goto_14e

    :cond_1b4
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    if-ne v5, v7, :cond_14e

    if-eqz v9, :cond_14e

    iget-object v5, v9, Ljh/j;->c:Lfg/c;

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v11

    const-string v13, "://"

    const/4 v14, 0x6

    invoke-static {v11, v13, v8, v8, v14}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v13

    if-gez v13, :cond_1ce

    const/16 v15, 0x2f

    goto :goto_1d8

    :cond_1ce
    add-int/lit8 v13, v13, 0x3

    const/16 v15, 0x2f

    invoke-static {v11, v15, v13, v7}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v14

    if-gez v14, :cond_1db

    :goto_1d8
    move-object/from16 p1, v0

    goto :goto_1f9

    :cond_1db
    invoke-virtual {v11, v13, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v15
    :try_end_1df
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_1df} :catch_b5

    move-object/from16 p1, v0

    :try_start_1e1
    invoke-virtual {v11, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v15, v12, v8, v7}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v0

    if-gez v0, :cond_1ec

    goto :goto_1f9

    :cond_1ec
    invoke-virtual {v11, v8, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    add-int/2addr v14, v0

    invoke-virtual {v11, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :goto_1f9
    iput-object v11, v5, Lfg/c;->p:Ljava/lang/String;

    goto :goto_236

    :sswitch_1fc
    move-object/from16 p1, v0

    const-string v0, "stream_url"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_207

    goto :goto_236

    :cond_207
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-ne v0, v7, :cond_236

    if-eqz v9, :cond_236

    sget-object v0, Lng/j;->g:Lng/j;

    iput-object v0, v9, Ljh/j;->b:Lng/j;

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Ljh/j;->j:Ljava/lang/String;

    goto :goto_236

    :sswitch_21a
    move-object/from16 p1, v0

    const-string v0, "description"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_225

    goto :goto_236

    :cond_225
    if-eqz v9, :cond_236

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-ne v0, v7, :cond_236

    iget-object v0, v9, Ljh/j;->c:Lfg/c;

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5, v2, v14}, Ljh/f0$a;->a(Lfg/c;Ljava/lang/String;Ljh/j;Z)V

    :cond_236
    :goto_236
    invoke-virtual/range {p1 .. p1}, Lkh/b;->next()I
    :try_end_239
    .catch Ljava/lang/Exception; {:try_start_1e1 .. :try_end_239} :catch_243

    move-object/from16 v0, p1

    const/16 v5, 0x2f

    const/4 v7, 0x0

    goto/16 :goto_5d

    :cond_240
    move-object/from16 p1, v0

    goto :goto_245

    :catch_243
    :goto_243
    sget-object v0, Lag/g0;->c:Lcc/n;

    :goto_245
    :try_start_245
    invoke-virtual/range {p1 .. p1}, Lkh/b;->close()V
    :try_end_248
    .catch Ljava/lang/Exception; {:try_start_245 .. :try_end_248} :catch_249

    goto :goto_24a

    :catch_249
    nop

    :goto_24a
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_254

    if-lez v4, :cond_254

    sget-object v0, Lag/g0;->c:Lcc/n;

    :cond_254
    return-object v3

    :catch_255
    move-exception v0

    move-object/from16 v2, p1

    iget-object v2, v2, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "error ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    return-object v3

    :sswitch_data_278
    .sparse-switch
        -0x66ca7c04 -> :sswitch_21a
        -0x47317bd0 -> :sswitch_1fc
        -0x46e8ba3c -> :sswitch_1ab
        0x585e100 -> :sswitch_18d
        0x58621ba -> :sswitch_16b
        0x6942258 -> :sswitch_152
        0x229a3d82 -> :sswitch_fe
        0x2c0b7d03 -> :sswitch_eb
        0x69fd4bd6 -> :sswitch_d9
    .end sparse-switch
.end method

.method public final d(Lah/d5$a;Ljava/lang/String;Ljh/j;)Ljava/util/List;
    .registers 4

    if-nez p2, :cond_9

    iget-object p2, p3, Ljh/j;->l:Ljava/lang/String;

    if-nez p2, :cond_9

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1

    :cond_9
    invoke-virtual {p0, p2}, Ljh/f0;->b(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2, p3}, Ljh/f0;->c(Lah/d5$a;Ljava/lang/String;Ljh/j;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

.method public final e(Ljava/lang/String;Lah/d5$a;)Ljava/util/ArrayList;
    .registers 4

    invoke-virtual {p0, p1}, Ljh/f0;->b(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0}, Ljh/f0;->c(Lah/d5$a;Ljava/lang/String;Ljh/j;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1
.end method

###### Class jh.f0.a (jh.f0$a)
.class public final Ljh/f0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Lfg/c;Ljava/lang/String;Ljh/j;Z)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    if-eqz v1, :cond_9

    iget-object v2, v1, Ljh/j;->c:Lfg/c;

    goto :goto_a

    :cond_9
    const/4 v2, 0x0

    :goto_a
    if-eqz v2, :cond_76

    iget-object v2, v1, Ljh/j;->c:Lfg/c;

    iget v3, v2, Lfg/c;->f:I

    if-eqz v3, :cond_14

    iput v3, v0, Lfg/c;->f:I

    :cond_14
    iget-wide v3, v2, Lfg/c;->h:J

    iput-wide v3, v0, Lfg/c;->h:J

    invoke-virtual {v2}, Lfg/c;->g()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_25

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    goto :goto_2a

    :cond_25
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_2a
    iput-object v2, v0, Lfg/c;->c:Ljava/util/List;

    iget-object v2, v1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2}, Lfg/c;->h()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_3b

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    goto :goto_40

    :cond_3b
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_40
    iput-object v2, v0, Lfg/c;->n:Ljava/util/List;

    iget-object v2, v1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2}, Lfg/c;->j()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_51

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    goto :goto_56

    :cond_51
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_56
    iput-object v2, v0, Lfg/c;->e:Ljava/util/List;

    iget-object v2, v1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2}, Lfg/c;->f()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_67

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    goto :goto_6c

    :cond_67
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_6c
    iput-object v2, v0, Lfg/c;->d:Ljava/util/List;

    iget-object v1, v1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->b:Ljava/lang/String;

    :cond_76
    if-eqz p3, :cond_384

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_384

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static/range {p1 .. p1}, Lvh/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [C

    const/4 v5, 0x0

    const/16 v6, 0xa

    aput-char v6, v4, v5

    const/4 v7, 0x6

    invoke-static {v2, v4, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_9f
    :goto_9f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_9f

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9f

    :cond_b5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_bf
    if-ge v9, v8, :cond_37e

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-nez v9, :cond_144

    invoke-static {v10, v1}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_13a

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v12, 0x0

    :goto_d7
    if-ge v12, v11, :cond_13a

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    move-result v14

    const v15, 0x3debe9a2

    if-eq v14, v15, :cond_10d

    const v15, 0x3dec0ac3

    if-eq v14, v15, :cond_ee

    goto :goto_137

    :cond_ee
    const-string v14, "\u0441\u0435\u0440\u0438\u044f"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_f7

    goto :goto_137

    :cond_f7
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v13

    sub-int/2addr v13, v3

    if-ge v12, v13, :cond_137

    add-int/lit8 v13, v12, 0x1

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v5, v13}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v13

    iput v13, v0, Lfg/c;->k:I

    goto :goto_137

    :cond_10d
    const-string v14, "\u0441\u0435\u0437\u043e\u043d"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_116

    goto :goto_137

    :cond_116
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v13

    sub-int/2addr v13, v3

    if-ge v12, v13, :cond_137

    add-int/lit8 v13, v12, 0x1

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_137

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v5, v13}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v13

    iput v13, v0, Lfg/c;->j:I

    :cond_137
    :goto_137
    add-int/lit8 v12, v12, 0x1

    goto :goto_d7

    :cond_13a
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\n"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_37a

    :cond_144
    const/16 v11, 0x3a

    invoke-static {v10, v11}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v12

    if-eqz v12, :cond_374

    invoke-static {v10, v11}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v10, v10}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_16b

    goto :goto_173

    :cond_16b
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    :goto_173
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v13

    const/16 v14, 0x20

    sparse-switch v13, :sswitch_data_386

    goto/16 :goto_360

    :sswitch_17e
    const-string v13, "\u0440\u0435\u0436\u0438\u0441\u0441\u0435\u0440"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1ae

    goto/16 :goto_360

    :sswitch_188
    const-string v11, "\u0441\u0435\u0437\u043e\u043d\u043e\u0432"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_37a

    goto/16 :goto_360

    :sswitch_192
    const-string v13, "\u0432 \u0440\u043e\u043b\u044f\u0445"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_19c

    goto/16 :goto_360

    :cond_19c
    invoke-static {v11}, Ljh/f0$a;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v10

    iput-object v10, v0, Lfg/c;->d:Ljava/util/List;

    goto/16 :goto_37a

    :sswitch_1a4
    const-string v13, "\u0440\u0435\u0436\u0438\u0441\u0441\u0435\u0440\u044b"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1ae

    goto/16 :goto_360

    :cond_1ae
    invoke-static {v11}, Ljh/f0$a;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v10

    iput-object v10, v0, Lfg/c;->e:Ljava/util/List;

    goto/16 :goto_37a

    :sswitch_1b6
    const-string v13, "\u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1c0

    goto/16 :goto_360

    :cond_1c0
    const-string v10, " \u043c\u0438\u043d"

    invoke-static {v11, v10, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    if-eqz v12, :cond_37a

    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10, v5, v7}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v5, v10}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v10

    int-to-long v10, v10

    const-wide/32 v12, 0xea60

    mul-long v10, v10, v12

    iput-wide v10, v0, Lfg/c;->h:J

    goto/16 :goto_37a

    :sswitch_1e4
    const-string v13, "\u0432\u044b\u0445\u043e\u0434"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1ee

    goto/16 :goto_360

    :cond_1ee
    const-string v10, ","

    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10, v5, v7}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_1fc
    :goto_1fc
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_37a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_20f

    goto :goto_1fc

    :cond_20f
    invoke-static {v11}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_227

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v13, 0x4

    if-ne v12, v13, :cond_1fc

    iget v12, v0, Lfg/c;->f:I

    if-nez v12, :cond_1fc

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    iput v11, v0, Lfg/c;->f:I

    goto :goto_1fc

    :cond_227
    invoke-virtual {v0}, Lfg/c;->h()Ljava/util/List;

    move-result-object v12

    if-nez v12, :cond_234

    invoke-static {v11}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    iput-object v11, v0, Lfg/c;->n:Ljava/util/List;

    goto :goto_1fc

    :cond_234
    invoke-virtual {v0}, Lfg/c;->h()Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/util/Collection;

    invoke-static {v12, v11}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v11

    iput-object v11, v0, Lfg/c;->n:Ljava/util/List;

    goto :goto_1fc

    :sswitch_241
    const-string v13, "\u0432\u0440\u0435\u043c\u044f"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_24b

    goto/16 :goto_360

    :cond_24b
    const-string v10, ":"

    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10, v5, v7}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x3

    const-wide/16 v13, 0x3e8

    const/4 v15, 0x2

    if-ne v11, v12, :cond_298

    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    invoke-interface {v10, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/String;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v16

    add-long v16, v16, v11

    invoke-interface {v10, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    int-to-long v10, v10

    mul-long v10, v10, v13

    add-long v10, v10, v16

    iput-wide v10, v0, Lfg/c;->h:J

    goto/16 :goto_37a

    :cond_298
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v11

    if-ne v11, v15, :cond_37a

    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v11

    invoke-interface {v10, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    move-wide/from16 p1, v13

    int-to-long v13, v10

    mul-long v13, v13, p1

    add-long/2addr v13, v11

    iput-wide v13, v0, Lfg/c;->h:J

    goto/16 :goto_37a

    :sswitch_2c4
    const-string v13, "\u0436\u0430\u043d\u0440"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2ce

    goto/16 :goto_360

    :cond_2ce
    sget-object v10, Lhh/b;->a:Lcc/n;

    new-array v10, v3, [C

    aput-char v14, v10, v5

    invoke-static {v11, v10, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v10

    invoke-static {v10}, Lhh/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    iput-object v10, v0, Lfg/c;->c:Ljava/util/List;

    goto/16 :goto_37a

    :sswitch_2e0
    const-string v13, "imdb"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2ea

    goto/16 :goto_360

    :cond_2ea
    invoke-static {v11, v14}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x2c

    const/16 v12, 0x2e

    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v10

    iget-wide v11, v0, Lfg/c;->q:D

    if-nez v10, :cond_2fb

    goto :goto_2ff

    :cond_2fb
    :try_start_2fb
    invoke-static {v10}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11
    :try_end_2ff
    .catch Ljava/lang/NumberFormatException; {:try_start_2fb .. :try_end_2ff} :catch_2ff

    :catch_2ff
    :goto_2ff
    iput-wide v11, v0, Lfg/c;->q:D

    goto/16 :goto_37a

    :sswitch_303
    const-string v13, "\u0433\u043e\u0434"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_30c

    goto :goto_360

    :cond_30c
    iget v10, v0, Lfg/c;->f:I

    invoke-static {v10, v11}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v10

    iput v10, v0, Lfg/c;->f:I

    goto/16 :goto_37a

    :sswitch_316
    const-string v13, "\u043e\u043f\u0438\u0441\u0430\u043d\u0438\u0435"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_31f

    goto :goto_360

    :cond_31f
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_37a

    :sswitch_326
    const-string v13, "\u0440\u0435\u0439\u0442\u0438\u043d\u0433 \u043a\u0438\u043d\u043e\u043f\u043e\u0438\u0441\u043a\u0430"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_32f

    goto :goto_360

    :cond_32f
    invoke-static {v11, v14}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v10

    iget-wide v11, v0, Lfg/c;->q:D

    if-nez v10, :cond_338

    goto :goto_33c

    :cond_338
    :try_start_338
    invoke-static {v10}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11
    :try_end_33c
    .catch Ljava/lang/NumberFormatException; {:try_start_338 .. :try_end_33c} :catch_33c

    :catch_33c
    :goto_33c
    iput-wide v11, v0, Lfg/c;->q:D

    goto :goto_37a

    :sswitch_33f
    const-string v13, "\u043a\u0438\u043d\u043e\u043f\u043e\u0438\u0441\u043a"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_348

    goto :goto_360

    :cond_348
    invoke-static {v11, v14}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v10

    iget-wide v11, v0, Lfg/c;->q:D

    if-nez v10, :cond_351

    goto :goto_355

    :cond_351
    :try_start_351
    invoke-static {v10}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11
    :try_end_355
    .catch Ljava/lang/NumberFormatException; {:try_start_351 .. :try_end_355} :catch_355

    :catch_355
    :goto_355
    iput-wide v11, v0, Lfg/c;->q:D

    goto :goto_37a

    :sswitch_358
    const-string v13, "\u0441\u0442\u0440\u0430\u043d\u0430"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_369

    :goto_360
    sget-object v11, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_37a

    :cond_369
    new-array v10, v3, [C

    aput-char v14, v10, v5

    invoke-static {v11, v10, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v10

    iput-object v10, v0, Lfg/c;->n:Ljava/util/List;

    goto :goto_37a

    :cond_374
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_37a
    :goto_37a
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_bf

    :cond_37e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->b:Ljava/lang/String;

    :cond_384
    return-void

    nop

    :sswitch_data_386
    .sparse-switch
        -0x7fb39cdc -> :sswitch_358
        -0x6a019ded -> :sswitch_33f
        -0x49d4e493 -> :sswitch_326
        -0x445274ac -> :sswitch_316
        0x104b29 -> :sswitch_303
        0x3160a2 -> :sswitch_2e0
        0x1fa47dd -> :sswitch_2c4
        0x3d1d817a -> :sswitch_241
        0x3d22bdc2 -> :sswitch_1e4
        0x51e89650 -> :sswitch_1b6
        0x5b8a43c9 -> :sswitch_1a4
        0x6261a525 -> :sswitch_192
        0x729890d6 -> :sswitch_188
        0x7690d8c2 -> :sswitch_17e
    .end sparse-switch
.end method

.method public static b(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 5

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x1

    new-array v1, v1, [C

    const/16 v2, 0x2c

    const/4 v3, 0x0

    aput-char v2, v1, v3

    const/4 v2, 0x6

    invoke-static {p0, v1, v2}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_2f
    return-object v0
.end method
