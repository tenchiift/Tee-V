###### Class a7.g (a7.g)
.class public final La7/g;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/regex/Pattern;

.field public static final b:Ljava/util/regex/Pattern;

.field public static final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const-string v0, "^(\\S+)\\s+-->\\s+(\\S+)(.*)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, La7/g;->a:Ljava/util/regex/Pattern;

    const-string v0, "(\\S+?):(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, La7/g;->b:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/16 v1, 0xff

    invoke-static {v1, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "white"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {v2, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "lime"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "cyan"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "red"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "yellow"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "magenta"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "blue"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "black"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, La7/g;->c:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v1, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "bg_white"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "bg_lime"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "bg_cyan"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "bg_red"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "bg_yellow"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "bg_magenta"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "bg_blue"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "bg_black"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, La7/g;->d:Ljava/util/Map;

    return-void
.end method

.method public static a(Ljava/lang/String;La7/g$b;Ljava/util/List;Landroid/text/SpannableStringBuilder;Ljava/util/List;)V
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "La7/g$b;",
            "Ljava/util/List<",
            "La7/g$a;",
            ">;",
            "Landroid/text/SpannableStringBuilder;",
            "Ljava/util/List<",
            "La7/d;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    iget v4, v1, La7/g$b;->b:I

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    iget-object v6, v1, La7/g$b;->a:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/4 v9, 0x2

    const/4 v10, -0x1

    sparse-switch v7, :sswitch_data_248

    :goto_1c
    const/4 v6, -0x1

    goto/16 :goto_76

    :sswitch_1f
    const-string v7, "ruby"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_28

    goto :goto_1c

    :cond_28
    const/4 v6, 0x7

    goto :goto_76

    :sswitch_2a
    const-string v7, "lang"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_33

    goto :goto_1c

    :cond_33
    const/4 v6, 0x6

    goto :goto_76

    :sswitch_35
    const-string v7, "v"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3e

    goto :goto_1c

    :cond_3e
    const/4 v6, 0x5

    goto :goto_76

    :sswitch_40
    const-string v7, "u"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_49

    goto :goto_1c

    :cond_49
    const/4 v6, 0x4

    goto :goto_76

    :sswitch_4b
    const-string v7, "i"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_54

    goto :goto_1c

    :cond_54
    const/4 v6, 0x3

    goto :goto_76

    :sswitch_56
    const-string v7, "c"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5f

    goto :goto_1c

    :cond_5f
    const/4 v6, 0x2

    goto :goto_76

    :sswitch_61
    const-string v7, "b"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6a

    goto :goto_1c

    :cond_6a
    const/4 v6, 0x1

    goto :goto_76

    :sswitch_6c
    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_75

    goto :goto_1c

    :cond_75
    const/4 v6, 0x0

    :goto_76
    const/16 v7, 0x21

    packed-switch v6, :pswitch_data_26a

    goto/16 :goto_246

    :pswitch_7d
    invoke-static {v3, v0, v1}, La7/g;->c(Ljava/util/List;Ljava/lang/String;La7/g$b;)I

    move-result v6

    new-instance v13, Ljava/util/ArrayList;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    move-object/from16 v14, p2

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v14, La7/g$a;->c:La7/f;

    invoke-static {v13, v14}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget v14, v1, La7/g$b;->b:I

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_99
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v15, v11, :cond_151

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, La7/g$a;

    iget-object v11, v11, La7/g$a;->a:La7/g$b;

    iget-object v11, v11, La7/g$b;->a:Ljava/lang/String;

    const-string v8, "rt"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b2

    goto :goto_ea

    :cond_b2
    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La7/g$a;

    iget-object v11, v8, La7/g$a;->a:La7/g$b;

    invoke-static {v3, v0, v11}, La7/g;->c(Ljava/util/List;Ljava/lang/String;La7/g$b;)I

    move-result v11

    if-eq v11, v10, :cond_c1

    goto :goto_c6

    :cond_c1
    if-eq v6, v10, :cond_c5

    move v11, v6

    goto :goto_c6

    :cond_c5
    const/4 v11, 0x1

    :goto_c6
    iget-object v10, v8, La7/g$a;->a:La7/g$b;

    iget v10, v10, La7/g$b;->b:I

    sub-int v10, v10, v16

    iget v8, v8, La7/g$a;->b:I

    sub-int v8, v8, v16

    invoke-virtual {v2, v10, v8}, Landroid/text/SpannableStringBuilder;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v17

    invoke-virtual {v2, v10, v8}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    new-instance v8, Lv6/c;

    invoke-interface/range {v17 .. v17}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v8, v12, v11}, Lv6/c;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v2, v8, v14, v10, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    invoke-interface/range {v17 .. v17}, Ljava/lang/CharSequence;->length()I

    move-result v8

    add-int v16, v8, v16

    move v14, v10

    :goto_ea
    add-int/lit8 v15, v15, 0x1

    const/4 v10, -0x1

    goto :goto_99

    :pswitch_ee
    new-instance v6, Landroid/text/style/UnderlineSpan;

    invoke-direct {v6}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {v2, v6, v4, v5, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_151

    :pswitch_f7
    new-instance v6, Landroid/text/style/StyleSpan;

    invoke-direct {v6, v9}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v2, v6, v4, v5, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_151

    :pswitch_100
    iget-object v6, v1, La7/g$b;->d:Ljava/util/Set;

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_106
    :goto_106
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_151

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    sget-object v10, La7/g;->c:Ljava/util/Map;

    invoke-interface {v10, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_12d

    invoke-interface {v10, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    new-instance v10, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v10, v8}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v2, v10, v4, v5, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_106

    :cond_12d
    sget-object v10, La7/g;->d:Ljava/util/Map;

    invoke-interface {v10, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_106

    invoke-interface {v10, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    new-instance v10, Landroid/text/style/BackgroundColorSpan;

    invoke-direct {v10, v8}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-virtual {v2, v10, v4, v5, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_106

    :pswitch_148
    new-instance v6, Landroid/text/style/StyleSpan;

    const/4 v8, 0x1

    invoke-direct {v6, v8}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v2, v6, v4, v5, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_151
    :goto_151
    :pswitch_151
    invoke-static {v3, v0, v1}, La7/g;->b(Ljava/util/List;Ljava/lang/String;La7/g$b;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    :goto_156
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_246

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La7/g$c;

    iget-object v3, v3, La7/g$c;->b:La7/d;

    iget v6, v3, La7/d;->l:I

    const/4 v8, -0x1

    if-ne v6, v8, :cond_170

    iget v10, v3, La7/d;->m:I

    if-ne v10, v8, :cond_170

    const/4 v8, -0x1

    :goto_16e
    const/4 v6, -0x1

    goto :goto_17f

    :cond_170
    const/4 v8, 0x1

    if-ne v6, v8, :cond_175

    const/4 v6, 0x1

    goto :goto_176

    :cond_175
    const/4 v6, 0x0

    :goto_176
    iget v10, v3, La7/d;->m:I

    if-ne v10, v8, :cond_17c

    const/4 v8, 0x2

    goto :goto_17d

    :cond_17c
    const/4 v8, 0x0

    :goto_17d
    or-int/2addr v8, v6

    goto :goto_16e

    :goto_17f
    if-eq v8, v6, :cond_1a6

    new-instance v8, Landroid/text/style/StyleSpan;

    iget v10, v3, La7/d;->l:I

    if-ne v10, v6, :cond_18e

    iget v11, v3, La7/d;->m:I

    if-ne v11, v6, :cond_18e

    const/4 v10, -0x1

    const/4 v11, 0x1

    goto :goto_19f

    :cond_18e
    const/4 v11, 0x1

    if-ne v10, v11, :cond_194

    const/16 v18, 0x1

    goto :goto_196

    :cond_194
    const/16 v18, 0x0

    :goto_196
    iget v10, v3, La7/d;->m:I

    if-ne v10, v11, :cond_19c

    const/4 v10, 0x2

    goto :goto_19d

    :cond_19c
    const/4 v10, 0x0

    :goto_19d
    or-int v10, v18, v10

    :goto_19f
    invoke-direct {v8, v10}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-static {v2, v8, v4, v5}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    goto :goto_1a7

    :cond_1a6
    const/4 v11, 0x1

    :goto_1a7
    iget v8, v3, La7/d;->j:I

    if-ne v8, v11, :cond_1b3

    new-instance v8, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v8}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-virtual {v2, v8, v4, v5, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_1b3
    iget v8, v3, La7/d;->k:I

    if-ne v8, v11, :cond_1bf

    new-instance v8, Landroid/text/style/UnderlineSpan;

    invoke-direct {v8}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {v2, v8, v4, v5, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_1bf
    iget-boolean v8, v3, La7/d;->g:Z

    if-eqz v8, :cond_1da

    new-instance v8, Landroid/text/style/ForegroundColorSpan;

    iget-boolean v10, v3, La7/d;->g:Z

    if-eqz v10, :cond_1d2

    iget v10, v3, La7/d;->f:I

    invoke-direct {v8, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-static {v2, v8, v4, v5}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    goto :goto_1da

    :cond_1d2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Font color not defined"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1da
    :goto_1da
    iget-boolean v8, v3, La7/d;->i:Z

    if-eqz v8, :cond_1f5

    new-instance v8, Landroid/text/style/BackgroundColorSpan;

    iget-boolean v10, v3, La7/d;->i:Z

    if-eqz v10, :cond_1ed

    iget v10, v3, La7/d;->h:I

    invoke-direct {v8, v10}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-static {v2, v8, v4, v5}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    goto :goto_1f5

    :cond_1ed
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Background color not defined."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f5
    :goto_1f5
    iget-object v8, v3, La7/d;->e:Ljava/lang/String;

    if-eqz v8, :cond_203

    new-instance v8, Landroid/text/style/TypefaceSpan;

    iget-object v10, v3, La7/d;->e:Ljava/lang/String;

    invoke-direct {v8, v10}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v8, v4, v5}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    :cond_203
    iget v8, v3, La7/d;->n:I

    const/4 v11, 0x1

    if-eq v8, v11, :cond_229

    if-eq v8, v9, :cond_21d

    const/4 v10, 0x3

    if-eq v8, v10, :cond_20f

    :goto_20d
    const/4 v12, 0x1

    goto :goto_236

    :cond_20f
    new-instance v8, Landroid/text/style/RelativeSizeSpan;

    iget v11, v3, La7/d;->o:F

    const/high16 v12, 0x42c80000    # 100.0f

    div-float/2addr v11, v12

    invoke-direct {v8, v11}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-static {v2, v8, v4, v5}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    goto :goto_20d

    :cond_21d
    const/4 v10, 0x3

    new-instance v8, Landroid/text/style/RelativeSizeSpan;

    iget v11, v3, La7/d;->o:F

    invoke-direct {v8, v11}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-static {v2, v8, v4, v5}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    goto :goto_20d

    :cond_229
    const/4 v10, 0x3

    new-instance v8, Landroid/text/style/AbsoluteSizeSpan;

    iget v11, v3, La7/d;->o:F

    float-to-int v11, v11

    const/4 v12, 0x1

    invoke-direct {v8, v11, v12}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    invoke-static {v2, v8, v4, v5}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    :goto_236
    iget-boolean v3, v3, La7/d;->q:Z

    if-eqz v3, :cond_242

    new-instance v3, Lv6/a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v2, v3, v4, v5, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_242
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_156

    :cond_246
    :goto_246
    return-void

    nop

    :sswitch_data_248
    .sparse-switch
        0x0 -> :sswitch_6c
        0x62 -> :sswitch_61
        0x63 -> :sswitch_56
        0x69 -> :sswitch_4b
        0x75 -> :sswitch_40
        0x76 -> :sswitch_35
        0x3291ee -> :sswitch_2a
        0x3595da -> :sswitch_1f
    .end sparse-switch

    :pswitch_data_26a
    .packed-switch 0x0
        :pswitch_151
        :pswitch_148
        :pswitch_100
        :pswitch_f7
        :pswitch_ee
        :pswitch_151
        :pswitch_151
        :pswitch_7d
    .end packed-switch
.end method

.method public static b(Ljava/util/List;Ljava/lang/String;La7/g$b;)Ljava/util/ArrayList;
    .registers 13

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_78

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La7/d;

    iget-object v4, p2, La7/g$b;->a:Ljava/lang/String;

    iget-object v5, p2, La7/g$b;->d:Ljava/util/Set;

    iget-object v6, p2, La7/g$b;->c:Ljava/lang/String;

    iget-object v7, v3, La7/d;->a:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3e

    iget-object v7, v3, La7/d;->b:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3e

    iget-object v7, v3, La7/d;->c:Ljava/util/Set;

    invoke-interface {v7}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3e

    iget-object v7, v3, La7/d;->d:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3e

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    goto :goto_6b

    :cond_3e
    iget-object v7, v3, La7/d;->a:Ljava/lang/String;

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v1, v7, v8, p1}, La7/d;->a(ILjava/lang/String;ILjava/lang/String;)I

    move-result v7

    iget-object v8, v3, La7/d;->b:Ljava/lang/String;

    const/4 v9, 0x2

    invoke-static {v7, v8, v9, v4}, La7/d;->a(ILjava/lang/String;ILjava/lang/String;)I

    move-result v4

    iget-object v7, v3, La7/d;->d:Ljava/lang/String;

    const/4 v8, 0x4

    invoke-static {v4, v7, v8, v6}, La7/d;->a(ILjava/lang/String;ILjava/lang/String;)I

    move-result v4

    const/4 v6, -0x1

    if-eq v4, v6, :cond_6a

    iget-object v6, v3, La7/d;->c:Ljava/util/Set;

    invoke-interface {v5, v6}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_60

    goto :goto_6a

    :cond_60
    iget-object v5, v3, La7/d;->c:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x4

    add-int/2addr v4, v5

    goto :goto_6b

    :cond_6a
    :goto_6a
    const/4 v4, 0x0

    :goto_6b
    if-lez v4, :cond_75

    new-instance v5, La7/g$c;

    invoke-direct {v5, v4, v3}, La7/g$c;-><init>(ILa7/d;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_75
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_78
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object v0
.end method

.method public static c(Ljava/util/List;Ljava/lang/String;La7/g$b;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "La7/d;",
            ">;",
            "Ljava/lang/String;",
            "La7/g$b;",
            ")I"
        }
    .end annotation

    invoke-static {p0, p1, p2}, La7/g;->b(Ljava/util/List;Ljava/lang/String;La7/g$b;)Ljava/util/ArrayList;

    move-result-object p0

    const/4 p1, 0x0

    :goto_5
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, -0x1

    if-ge p1, p2, :cond_1c

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, La7/g$c;

    iget-object p2, p2, La7/g$c;->b:La7/d;

    iget p2, p2, La7/d;->p:I

    if-eq p2, v0, :cond_19

    return p2

    :cond_19
    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    :cond_1c
    return v0
.end method

.method public static d(Ljava/lang/String;Ljava/util/regex/Matcher;Ld7/x;Ljava/util/ArrayList;)La7/e;
    .registers 11

    new-instance v0, La7/g$d;

    invoke-direct {v0}, La7/g$d;-><init>()V

    const/4 v1, 0x1

    :try_start_6
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, La7/i;->b(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, La7/g$d;->a:J

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, La7/i;->b(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, La7/g$d;->b:J
    :try_end_21
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_21} :catch_6e

    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0}, La7/g;->e(Ljava/lang/String;La7/g$d;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v1

    :goto_35
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_52

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_46

    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_46
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v1

    goto :goto_35

    :cond_52
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p3}, La7/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Landroid/text/SpannedString;

    move-result-object p0

    iput-object p0, v0, La7/g$d;->c:Ljava/lang/CharSequence;

    new-instance v1, La7/e;

    invoke-virtual {v0}, La7/g$d;->a()Lr6/a$a;

    move-result-object p0

    invoke-virtual {p0}, Lr6/a$a;->a()Lr6/a;

    move-result-object v2

    iget-wide v3, v0, La7/g$d;->a:J

    iget-wide v5, v0, La7/g$d;->b:J

    invoke-direct/range {v1 .. v6}, La7/e;-><init>(Lr6/a;JJ)V

    return-object v1

    :catch_6e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Skipping cue with bad header: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WebvttCueParser"

    invoke-static {p1, p0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static e(Ljava/lang/String;La7/g$d;)V
    .registers 20

    move-object/from16 v0, p1

    const-string v1, "WebvttCueParser"

    sget-object v2, La7/g;->b:Ljava/util/regex/Pattern;

    move-object/from16 v3, p0

    invoke-virtual {v2, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    :goto_c
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_18a

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_22
    const-string v7, "line"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2e

    invoke-static {v6, v0}, La7/g;->g(Ljava/lang/String;La7/g$d;)V

    goto :goto_c

    :cond_2e
    const-string v7, "align"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_34
    .catch Ljava/lang/NumberFormatException; {:try_start_22 .. :try_end_34} :catch_173

    const-string v8, "start"

    const-string v9, "end"

    const-string v10, "middle"

    const-string v11, "center"

    const/4 v12, 0x5

    const/4 v13, 0x4

    const/4 v14, 0x3

    const/4 v15, 0x0

    const/4 v3, -0x1

    if-eqz v7, :cond_9d

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_18c

    :goto_4a
    const/4 v15, -0x1

    goto :goto_84

    :sswitch_4c
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_53

    goto :goto_4a

    :cond_53
    const/4 v15, 0x5

    goto :goto_84

    :sswitch_55
    const-string v4, "right"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5e

    goto :goto_4a

    :cond_5e
    const/4 v15, 0x4

    goto :goto_84

    :sswitch_60
    const-string v4, "left"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_69

    goto :goto_4a

    :cond_69
    const/4 v15, 0x3

    goto :goto_84

    :sswitch_6b
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_72

    goto :goto_4a

    :cond_72
    const/4 v15, 0x2

    goto :goto_84

    :sswitch_74
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7b

    goto :goto_4a

    :cond_7b
    const/4 v15, 0x1

    goto :goto_84

    :sswitch_7d
    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_84

    goto :goto_4a

    :cond_84
    :goto_84
    packed-switch v15, :pswitch_data_1a6

    :try_start_87
    const-string v3, "Invalid alignment value: "

    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :pswitch_90
    const/4 v3, 0x2

    goto :goto_99

    :pswitch_92
    const/4 v3, 0x1

    goto :goto_99

    :pswitch_94
    const/4 v3, 0x5

    goto :goto_99

    :pswitch_96
    const/4 v3, 0x4

    goto :goto_99

    :pswitch_98
    const/4 v3, 0x3

    :goto_99
    iput v3, v0, La7/g$d;->d:I

    goto/16 :goto_c

    :cond_9d
    const-string v7, "position"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/high16 v16, -0x80000000

    if-eqz v7, :cond_11a

    const/16 v4, 0x2c

    invoke-virtual {v6, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-eq v4, v3, :cond_112

    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_b8
    .catch Ljava/lang/NumberFormatException; {:try_start_87 .. :try_end_b8} :catch_173

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v17

    sparse-switch v17, :sswitch_data_1b6

    :goto_bf
    const/4 v12, -0x1

    goto :goto_f8

    :sswitch_c1
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f8

    goto :goto_bf

    :sswitch_c8
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_cf

    goto :goto_bf

    :cond_cf
    const/4 v12, 0x4

    goto :goto_f8

    :sswitch_d1
    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d8

    goto :goto_bf

    :cond_d8
    const/4 v12, 0x3

    goto :goto_f8

    :sswitch_da
    const-string v8, "line-right"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_e3

    goto :goto_bf

    :cond_e3
    const/4 v12, 0x2

    goto :goto_f8

    :sswitch_e5
    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_ec

    goto :goto_bf

    :cond_ec
    const/4 v12, 0x1

    goto :goto_f8

    :sswitch_ee
    const-string v8, "line-left"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f7

    goto :goto_bf

    :cond_f7
    const/4 v12, 0x0

    :cond_f8
    :goto_f8
    packed-switch v12, :pswitch_data_1d0

    :try_start_fb
    const-string v3, "Invalid anchor value: "

    invoke-virtual {v3, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v3, -0x80000000

    goto :goto_10c

    :pswitch_107
    const/4 v3, 0x2

    goto :goto_10c

    :pswitch_109
    const/4 v3, 0x1

    goto :goto_10c

    :pswitch_10b
    const/4 v3, 0x0

    :goto_10c
    iput v3, v0, La7/g$d;->i:I

    invoke-virtual {v6, v15, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    :cond_112
    invoke-static {v6}, La7/i;->a(Ljava/lang/String;)F

    move-result v3

    iput v3, v0, La7/g$d;->h:F

    goto/16 :goto_c

    :cond_11a
    const-string v3, "size"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12a

    invoke-static {v6}, La7/i;->a(Ljava/lang/String;)F

    move-result v3

    iput v3, v0, La7/g$d;->j:F

    goto/16 :goto_c

    :cond_12a
    const-string v3, "vertical"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_130
    .catch Ljava/lang/NumberFormatException; {:try_start_fb .. :try_end_130} :catch_173

    if-eqz v3, :cond_155

    const-string v3, "lr"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_150

    const-string v3, "rl"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14e

    :try_start_142
    const-string v3, "Invalid \'vertical\' value: "

    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v3, -0x80000000

    goto :goto_151

    :cond_14e
    const/4 v3, 0x1

    goto :goto_151

    :cond_150
    const/4 v3, 0x2

    :goto_151
    iput v3, v0, La7/g$d;->k:I

    goto/16 :goto_c

    :cond_155
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown cue setting "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_171
    .catch Ljava/lang/NumberFormatException; {:try_start_142 .. :try_end_171} :catch_173

    goto/16 :goto_c

    :catch_173
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Skipping bad cue setting: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_c

    :cond_18a
    return-void

    nop

    :sswitch_data_18c
    .sparse-switch
        -0x514d33ab -> :sswitch_7d
        -0x4009266b -> :sswitch_74
        0x188db -> :sswitch_6b
        0x32a007 -> :sswitch_60
        0x677c21c -> :sswitch_55
        0x68ac462 -> :sswitch_4c
    .end sparse-switch

    :pswitch_data_1a6
    .packed-switch 0x0
        :pswitch_90
        :pswitch_90
        :pswitch_98
        :pswitch_96
        :pswitch_94
        :pswitch_92
    .end packed-switch

    :sswitch_data_1b6
    .sparse-switch
        -0x6dd215c0 -> :sswitch_ee
        -0x514d33ab -> :sswitch_e5
        -0x4c1a40fd -> :sswitch_da
        -0x4009266b -> :sswitch_d1
        0x188db -> :sswitch_c8
        0x68ac462 -> :sswitch_c1
    .end sparse-switch

    :pswitch_data_1d0
    .packed-switch 0x0
        :pswitch_10b
        :pswitch_109
        :pswitch_107
        :pswitch_109
        :pswitch_107
        :pswitch_10b
    .end packed-switch
.end method

.method public static f(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Landroid/text/SpannedString;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "La7/d;",
            ">;)",
            "Landroid/text/SpannedString;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Landroid/text/SpannableStringBuilder;

    invoke-direct {v3}, Landroid/text/SpannableStringBuilder;-><init>()V

    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    :goto_16
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    const-string v9, ""

    if-ge v7, v8, :cond_20d

    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const-string v11, " "

    const/16 v12, 0x3e

    const/16 v13, 0x3c

    const/16 v14, 0x26

    const/4 v15, 0x2

    const/4 v10, -0x1

    const/16 v16, 0x1

    if-eq v8, v14, :cond_17e

    if-eq v8, v13, :cond_38

    invoke-virtual {v3, v8}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_16

    :cond_38
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v13

    if-lt v8, v13, :cond_42

    goto/16 :goto_100

    :cond_42
    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v13

    const/16 v14, 0x2f

    if-ne v13, v14, :cond_4c

    const/4 v13, 0x1

    goto :goto_4d

    :cond_4c
    const/4 v13, 0x0

    :goto_4d
    invoke-virtual {v1, v12, v8}, Ljava/lang/String;->indexOf(II)I

    move-result v8

    if-ne v8, v10, :cond_58

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    goto :goto_5a

    :cond_58
    add-int/lit8 v8, v8, 0x1

    :goto_5a
    add-int/lit8 v12, v8, -0x2

    const/16 v17, 0x0

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v14, :cond_66

    const/4 v6, 0x1

    goto :goto_67

    :cond_66
    const/4 v6, 0x0

    :goto_67
    if-eqz v13, :cond_6b

    const/4 v14, 0x2

    goto :goto_6c

    :cond_6b
    const/4 v14, 0x1

    :goto_6c
    add-int/2addr v7, v14

    if-eqz v6, :cond_70

    goto :goto_72

    :cond_70
    add-int/lit8 v12, v8, -0x1

    :goto_72
    invoke-virtual {v1, v7, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_82

    goto/16 :goto_100

    :cond_82
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    xor-int/lit8 v14, v14, 0x1

    invoke-static {v14}, Ld7/a;->b(Z)V

    sget v14, Ld7/j0;->a:I

    const-string v14, "[ \\.]"

    invoke-virtual {v12, v14, v15}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v12

    aget-object v12, v12, v17

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v14

    sparse-switch v14, :sswitch_data_230

    :goto_a3
    const/4 v14, -0x1

    goto/16 :goto_fd

    :sswitch_a6
    const-string v14, "ruby"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_af

    goto :goto_a3

    :cond_af
    const/4 v14, 0x7

    goto :goto_fd

    :sswitch_b1
    const-string v14, "lang"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_ba

    goto :goto_a3

    :cond_ba
    const/4 v14, 0x6

    goto :goto_fd

    :sswitch_bc
    const-string v14, "rt"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_c5

    goto :goto_a3

    :cond_c5
    const/4 v14, 0x5

    goto :goto_fd

    :sswitch_c7
    const-string v14, "v"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_d0

    goto :goto_a3

    :cond_d0
    const/4 v14, 0x4

    goto :goto_fd

    :sswitch_d2
    const-string v14, "u"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_db

    goto :goto_a3

    :cond_db
    const/4 v14, 0x3

    goto :goto_fd

    :sswitch_dd
    const-string v14, "i"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_e6

    goto :goto_a3

    :cond_e6
    const/4 v14, 0x2

    goto :goto_fd

    :sswitch_e8
    const-string v14, "c"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_f1

    goto :goto_a3

    :cond_f1
    const/4 v14, 0x1

    goto :goto_fd

    :sswitch_f3
    const-string v14, "b"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_fc

    goto :goto_a3

    :cond_fc
    const/4 v14, 0x0

    :goto_fd
    packed-switch v14, :pswitch_data_252

    :cond_100
    :goto_100
    move v7, v8

    goto/16 :goto_16

    :pswitch_103
    if-eqz v13, :cond_134

    :cond_105
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_10c

    goto :goto_100

    :cond_10c
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La7/g$b;

    invoke-static {v0, v6, v5, v3, v2}, La7/g;->a(Ljava/lang/String;La7/g$b;Ljava/util/List;Landroid/text/SpannableStringBuilder;Ljava/util/List;)V

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_128

    new-instance v7, La7/g$a;

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v9

    invoke-direct {v7, v6, v9}, La7/g$a;-><init>(La7/g$b;I)V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12b

    :cond_128
    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    :goto_12b
    iget-object v6, v6, La7/g$b;->a:Ljava/lang/String;

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_105

    goto :goto_100

    :cond_134
    if-nez v6, :cond_100

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    xor-int/lit8 v12, v12, 0x1

    invoke-static {v12}, Ld7/a;->b(Z)V

    invoke-virtual {v7, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    if-ne v11, v10, :cond_14f

    const/4 v12, 0x0

    goto :goto_15c

    :cond_14f
    invoke-virtual {v7, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    const/4 v12, 0x0

    invoke-virtual {v7, v12, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    :goto_15c
    const-string v11, "\\."

    invoke-virtual {v7, v11, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v7

    aget-object v10, v7, v12

    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    const/4 v12, 0x1

    :goto_16a
    array-length v13, v7

    if-ge v12, v13, :cond_175

    aget-object v13, v7, v12

    invoke-virtual {v11, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_16a

    :cond_175
    new-instance v7, La7/g$b;

    invoke-direct {v7, v11, v6, v10, v9}, La7/g$b;-><init>(Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    goto :goto_100

    :cond_17e
    add-int/lit8 v7, v7, 0x1

    const/16 v6, 0x3b

    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    const/16 v9, 0x20

    invoke-virtual {v1, v9, v7}, Ljava/lang/String;->indexOf(II)I

    move-result v15

    if-ne v6, v10, :cond_190

    move v6, v15

    goto :goto_197

    :cond_190
    if-ne v15, v10, :cond_193

    goto :goto_197

    :cond_193
    invoke-static {v6, v15}, Ljava/lang/Math;->min(II)I

    move-result v6

    :goto_197
    if-eq v6, v10, :cond_208

    invoke-virtual {v1, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_266

    goto :goto_1d3

    :sswitch_1a8
    const-string v8, "nbsp"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1b1

    goto :goto_1d3

    :cond_1b1
    const/4 v10, 0x3

    goto :goto_1d3

    :sswitch_1b3
    const-string v8, "amp"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1bc

    goto :goto_1d3

    :cond_1bc
    const/4 v10, 0x2

    goto :goto_1d3

    :sswitch_1be
    const-string v8, "lt"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1c7

    goto :goto_1d3

    :cond_1c7
    const/4 v10, 0x1

    goto :goto_1d3

    :sswitch_1c9
    const-string v8, "gt"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1d2

    goto :goto_1d3

    :cond_1d2
    const/4 v10, 0x0

    :goto_1d3
    packed-switch v10, :pswitch_data_278

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "ignoring unsupported entity: \'&"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ";\'"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "WebvttCueParser"

    invoke-static {v8, v7}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1fe

    :pswitch_1ef
    invoke-virtual {v3, v9}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto :goto_1fe

    :pswitch_1f3
    invoke-virtual {v3, v14}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto :goto_1fe

    :pswitch_1f7
    invoke-virtual {v3, v13}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto :goto_1fe

    :pswitch_1fb
    invoke-virtual {v3, v12}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :goto_1fe
    if-ne v6, v15, :cond_203

    invoke-virtual {v3, v11}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_203
    add-int/lit8 v6, v6, 0x1

    move v7, v6

    goto/16 :goto_16

    :cond_208
    invoke-virtual {v3, v8}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto/16 :goto_16

    :cond_20d
    :goto_20d
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_21d

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La7/g$b;

    invoke-static {v0, v1, v5, v3, v2}, La7/g;->a(Ljava/lang/String;La7/g$b;Ljava/util/List;Landroid/text/SpannableStringBuilder;Ljava/util/List;)V

    goto :goto_20d

    :cond_21d
    new-instance v1, La7/g$b;

    sget-object v4, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    const/4 v12, 0x0

    invoke-direct {v1, v4, v12, v9, v9}, La7/g$b;-><init>(Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;)V

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {v0, v1, v4, v3, v2}, La7/g;->a(Ljava/lang/String;La7/g$b;Ljava/util/List;Landroid/text/SpannableStringBuilder;Ljava/util/List;)V

    invoke-static {v3}, Landroid/text/SpannedString;->valueOf(Ljava/lang/CharSequence;)Landroid/text/SpannedString;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_230
    .sparse-switch
        0x62 -> :sswitch_f3
        0x63 -> :sswitch_e8
        0x69 -> :sswitch_dd
        0x75 -> :sswitch_d2
        0x76 -> :sswitch_c7
        0xe42 -> :sswitch_bc
        0x3291ee -> :sswitch_b1
        0x3595da -> :sswitch_a6
    .end sparse-switch

    :pswitch_data_252
    .packed-switch 0x0
        :pswitch_103
        :pswitch_103
        :pswitch_103
        :pswitch_103
        :pswitch_103
        :pswitch_103
        :pswitch_103
        :pswitch_103
    .end packed-switch

    :sswitch_data_266
    .sparse-switch
        0xced -> :sswitch_1c9
        0xd88 -> :sswitch_1be
        0x179c4 -> :sswitch_1b3
        0x337f11 -> :sswitch_1a8
    .end sparse-switch

    :pswitch_data_278
    .packed-switch 0x0
        :pswitch_1fb
        :pswitch_1f7
        :pswitch_1f3
        :pswitch_1ef
    .end packed-switch
.end method

.method public static g(Ljava/lang/String;La7/g$d;)V
    .registers 9

    const/16 v0, 0x2c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eq v0, v3, :cond_62

    add-int/lit8 v4, v0, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x2

    sparse-switch v5, :sswitch_data_7e

    goto :goto_48

    :sswitch_1d
    const-string v5, "start"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_26

    goto :goto_48

    :cond_26
    const/4 v3, 0x3

    goto :goto_48

    :sswitch_28
    const-string v5, "end"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_31

    goto :goto_48

    :cond_31
    const/4 v3, 0x2

    goto :goto_48

    :sswitch_33
    const-string v5, "middle"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3c

    goto :goto_48

    :cond_3c
    const/4 v3, 0x1

    goto :goto_48

    :sswitch_3e
    const-string v5, "center"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_47

    goto :goto_48

    :cond_47
    const/4 v3, 0x0

    :goto_48
    packed-switch v3, :pswitch_data_90

    const-string v3, "Invalid anchor value: "

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "WebvttCueParser"

    invoke-static {v4, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v6, -0x80000000

    goto :goto_5c

    :pswitch_59
    const/4 v6, 0x0

    goto :goto_5c

    :pswitch_5b
    const/4 v6, 0x1

    :goto_5c
    :pswitch_5c
    iput v6, p1, La7/g$d;->g:I

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_62
    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-static {p0}, La7/i;->a(Ljava/lang/String;)F

    move-result p0

    iput p0, p1, La7/g$d;->e:F

    iput v1, p1, La7/g$d;->f:I

    return-void

    :cond_73
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    int-to-float p0, p0

    iput p0, p1, La7/g$d;->e:F

    iput v2, p1, La7/g$d;->f:I

    return-void

    nop

    :sswitch_data_7e
    .sparse-switch
        -0x514d33ab -> :sswitch_3e
        -0x4009266b -> :sswitch_33
        0x188db -> :sswitch_28
        0x68ac462 -> :sswitch_1d
    .end sparse-switch

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_5b
        :pswitch_5b
        :pswitch_5c
        :pswitch_59
    .end packed-switch
.end method

###### Class a7.g.a (a7.g$a)
.class public final La7/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final c:La7/f;


# instance fields
.field public final a:La7/g$b;

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, La7/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, La7/g$a;->c:La7/f;

    return-void
.end method

.method public constructor <init>(La7/g$b;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La7/g$a;->a:La7/g$b;

    iput p2, p0, La7/g$a;->b:I

    return-void
.end method

###### Class a7.g.b (a7.g$b)
.class public final La7/g$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, La7/g$b;->b:I

    iput-object p3, p0, La7/g$b;->a:Ljava/lang/String;

    iput-object p4, p0, La7/g$b;->c:Ljava/lang/String;

    iput-object p1, p0, La7/g$b;->d:Ljava/util/Set;

    return-void
.end method

###### Class a7.g.c (a7.g$c)
.class public final La7/g$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "La7/g$c;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:I

.field public final b:La7/d;


# direct methods
.method public constructor <init>(ILa7/d;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, La7/g$c;->a:I

    iput-object p2, p0, La7/g$c;->b:La7/d;

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, La7/g$c;

    iget v0, p0, La7/g$c;->a:I

    iget p1, p1, La7/g$c;->a:I

    invoke-static {v0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

###### Class a7.g.d (a7.g$d)
.class public final La7/g$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public a:J

.field public b:J

.field public c:Ljava/lang/CharSequence;

.field public d:I

.field public e:F

.field public f:I

.field public g:I

.field public h:F

.field public i:I

.field public j:F

.field public k:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, La7/g$d;->a:J

    iput-wide v0, p0, La7/g$d;->b:J

    const/4 v0, 0x2

    iput v0, p0, La7/g$d;->d:I

    const v0, -0x800001

    iput v0, p0, La7/g$d;->e:F

    const/4 v1, 0x1

    iput v1, p0, La7/g$d;->f:I

    const/4 v1, 0x0

    iput v1, p0, La7/g$d;->g:I

    iput v0, p0, La7/g$d;->h:F

    const/high16 v0, -0x80000000

    iput v0, p0, La7/g$d;->i:I

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, La7/g$d;->j:F

    iput v0, p0, La7/g$d;->k:I

    return-void
.end method


# virtual methods
.method public final a()Lr6/a$a;
    .registers 14

    iget v0, p0, La7/g$d;->h:F

    const/4 v1, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x5

    const/4 v5, 0x4

    const v6, -0x800001

    cmpl-float v7, v0, v6

    if-eqz v7, :cond_11

    goto :goto_1e

    :cond_11
    iget v0, p0, La7/g$d;->d:I

    if-eq v0, v5, :cond_1d

    if-eq v0, v4, :cond_1a

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_1e

    :cond_1a
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    :goto_1e
    iget v7, p0, La7/g$d;->i:I

    const/high16 v8, -0x80000000

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-eq v7, v8, :cond_28

    goto :goto_37

    :cond_28
    iget v7, p0, La7/g$d;->d:I

    if-eq v7, v11, :cond_36

    if-eq v7, v9, :cond_34

    if-eq v7, v5, :cond_36

    if-eq v7, v4, :cond_34

    const/4 v7, 0x1

    goto :goto_37

    :cond_34
    const/4 v7, 0x2

    goto :goto_37

    :cond_36
    const/4 v7, 0x0

    :goto_37
    new-instance v8, Lr6/a$a;

    invoke-direct {v8}, Lr6/a$a;-><init>()V

    iget v12, p0, La7/g$d;->d:I

    if-eq v12, v11, :cond_57

    if-eq v12, v10, :cond_54

    if-eq v12, v9, :cond_51

    if-eq v12, v5, :cond_57

    if-eq v12, v4, :cond_51

    const-string v4, "WebvttCueParser"

    const-string v5, "Unknown textAlignment: "

    invoke-static {v12, v5, v4}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x0

    goto :goto_59

    :cond_51
    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_59

    :cond_54
    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    goto :goto_59

    :cond_57
    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    :goto_59
    iput-object v4, v8, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    iget v4, p0, La7/g$d;->e:F

    iget v5, p0, La7/g$d;->f:I

    cmpl-float v9, v4, v6

    if-eqz v9, :cond_70

    if-nez v5, :cond_70

    cmpg-float v1, v4, v1

    if-ltz v1, :cond_6d

    cmpl-float v1, v4, v3

    if-lez v1, :cond_70

    :cond_6d
    :goto_6d
    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_77

    :cond_70
    if-eqz v9, :cond_74

    move v6, v4

    goto :goto_77

    :cond_74
    if-nez v5, :cond_77

    goto :goto_6d

    :cond_77
    :goto_77
    iput v6, v8, Lr6/a$a;->e:F

    iput v5, v8, Lr6/a$a;->f:I

    iget v1, p0, La7/g$d;->g:I

    iput v1, v8, Lr6/a$a;->g:I

    iput v0, v8, Lr6/a$a;->h:F

    iput v7, v8, Lr6/a$a;->i:I

    iget v1, p0, La7/g$d;->j:F

    if-eqz v7, :cond_a3

    if-eq v7, v11, :cond_96

    if-ne v7, v10, :cond_8c

    goto :goto_a5

    :cond_8c
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_96
    const/high16 v4, 0x40000000    # 2.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_9f

    mul-float v0, v0, v4

    goto :goto_a5

    :cond_9f
    sub-float/2addr v3, v0

    mul-float v0, v3, v4

    goto :goto_a5

    :cond_a3
    sub-float v0, v3, v0

    :goto_a5
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, v8, Lr6/a$a;->l:F

    iget v0, p0, La7/g$d;->k:I

    iput v0, v8, Lr6/a$a;->p:I

    iget-object v0, p0, La7/g$d;->c:Ljava/lang/CharSequence;

    if-eqz v0, :cond_b5

    iput-object v0, v8, Lr6/a$a;->a:Ljava/lang/CharSequence;

    :cond_b5
    return-object v8
.end method
