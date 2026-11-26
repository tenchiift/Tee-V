###### Class y6.d (y6.d)
.class public final Ly6/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Z

.field public final d:J

.field public final e:J

.field public final f:Ly6/f;

.field public final g:[Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ly6/d;

.field public final k:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public m:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JJLy6/f;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ly6/d;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly6/d;->a:Ljava/lang/String;

    iput-object p2, p0, Ly6/d;->b:Ljava/lang/String;

    iput-object p10, p0, Ly6/d;->i:Ljava/lang/String;

    iput-object p7, p0, Ly6/d;->f:Ly6/f;

    iput-object p8, p0, Ly6/d;->g:[Ljava/lang/String;

    if-eqz p2, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    iput-boolean p1, p0, Ly6/d;->c:Z

    iput-wide p3, p0, Ly6/d;->d:J

    iput-wide p5, p0, Ly6/d;->e:J

    invoke-virtual {p9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p9, p0, Ly6/d;->h:Ljava/lang/String;

    iput-object p11, p0, Ly6/d;->j:Ly6/d;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ly6/d;->k:Ljava/util/HashMap;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ly6/d;->l:Ljava/util/HashMap;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ly6/d;
    .registers 13

    new-instance v0, Ly6/d;

    const-string v1, "\r\n"

    const-string v2, "\n"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, " *\n *"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "[ \t\\x0B\u000c\r]+"

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v1, 0x0

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, ""

    invoke-direct/range {v0 .. v11}, Ly6/d;-><init>(Ljava/lang/String;Ljava/lang/String;JJLy6/f;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ly6/d;)V

    return-object v0
.end method

.method public static e(Ljava/lang/String;Ljava/util/TreeMap;)Landroid/text/SpannableStringBuilder;
    .registers 4

    invoke-virtual {p1, p0}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    new-instance v0, Lr6/a$a;

    invoke-direct {v0}, Lr6/a$a;-><init>()V

    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v1, v0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    invoke-virtual {p1, p0, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    invoke-virtual {p1, p0}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lr6/a$a;

    iget-object p0, p0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Landroid/text/SpannableStringBuilder;

    return-object p0
.end method


# virtual methods
.method public final b(I)Ly6/d;
    .registers 3

    iget-object v0, p0, Ly6/d;->m:Ljava/util/ArrayList;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ly6/d;

    return-object p1

    :cond_b
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final c()I
    .registers 2

    iget-object v0, p0, Ly6/d;->m:Ljava/util/ArrayList;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final d(Ljava/util/TreeSet;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeSet<",
            "Ljava/lang/Long;",
            ">;Z)V"
        }
    .end annotation

    const-string v0, "p"

    iget-object v1, p0, Ly6/d;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "div"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez p2, :cond_18

    if-nez v0, :cond_18

    if-eqz v1, :cond_37

    iget-object v1, p0, Ly6/d;->i:Ljava/lang/String;

    if-eqz v1, :cond_37

    :cond_18
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v3, p0, Ly6/d;->d:J

    cmp-long v5, v3, v1

    if-eqz v5, :cond_2a

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_2a
    iget-wide v3, p0, Ly6/d;->e:J

    cmp-long v5, v3, v1

    if-eqz v5, :cond_37

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_37
    iget-object v1, p0, Ly6/d;->m:Ljava/util/ArrayList;

    if-nez v1, :cond_3c

    goto :goto_5c

    :cond_3c
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3e
    iget-object v3, p0, Ly6/d;->m:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5c

    iget-object v3, p0, Ly6/d;->m:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ly6/d;

    if-nez p2, :cond_55

    if-eqz v0, :cond_53

    goto :goto_55

    :cond_53
    const/4 v4, 0x0

    goto :goto_56

    :cond_55
    :goto_55
    const/4 v4, 0x1

    :goto_56
    invoke-virtual {v3, p1, v4}, Ly6/d;->d(Ljava/util/TreeSet;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3e

    :cond_5c
    :goto_5c
    return-void
.end method

.method public final f(J)Z
    .registers 10

    iget-wide v0, p0, Ly6/d;->e:J

    iget-wide v2, p0, Ly6/d;->d:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v2, v4

    if-nez v6, :cond_11

    cmp-long v6, v0, v4

    if-eqz v6, :cond_29

    :cond_11
    cmp-long v6, v2, p1

    if-gtz v6, :cond_19

    cmp-long v6, v0, v4

    if-eqz v6, :cond_29

    :cond_19
    cmp-long v6, v2, v4

    if-nez v6, :cond_21

    cmp-long v4, p1, v0

    if-ltz v4, :cond_29

    :cond_21
    cmp-long v4, v2, p1

    if-gtz v4, :cond_2b

    cmp-long v2, p1, v0

    if-gez v2, :cond_2b

    :cond_29
    const/4 p1, 0x1

    return p1

    :cond_2b
    const/4 p1, 0x0

    return p1
.end method

.method public final g(JLjava/lang/String;Ljava/util/ArrayList;)V
    .registers 7

    const-string v0, ""

    iget-object v1, p0, Ly6/d;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_c

    :cond_b
    move-object p3, v1

    :goto_c
    invoke-virtual {p0, p1, p2}, Ly6/d;->f(J)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "div"

    iget-object v1, p0, Ly6/d;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Ly6/d;->i:Ljava/lang/String;

    if-eqz v0, :cond_29

    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, p3, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    invoke-virtual {p0}, Ly6/d;->c()I

    move-result v1

    if-ge v0, v1, :cond_3a

    invoke-virtual {p0, v0}, Ly6/d;->b(I)Ly6/d;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3, p4}, Ly6/d;->g(JLjava/lang/String;Ljava/util/ArrayList;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    :cond_3a
    return-void
.end method

.method public final h(JLjava/util/Map;Ljava/util/HashMap;Ljava/lang/String;Ljava/util/TreeMap;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v4, p3

    invoke-virtual/range {p0 .. p2}, Ly6/d;->f(J)Z

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_28c

    :cond_c
    const-string v1, ""

    iget-object v2, v0, Ly6/d;->h:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    move-object/from16 v6, p5

    goto :goto_1a

    :cond_19
    move-object v6, v2

    :goto_1a
    iget-object v1, v0, Ly6/d;->l:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_24
    :goto_24
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_271

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v7, v0, Ly6/d;->k:Ljava/util/HashMap;

    invoke-virtual {v7, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_49

    invoke-virtual {v7, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_4a

    :cond_49
    const/4 v7, 0x0

    :goto_4a
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v7, v2, :cond_26b

    move-object/from16 v8, p6

    invoke-virtual {v8, v5}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr6/a$a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v9, p4

    invoke-virtual {v9, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ly6/e;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v10, v10, Ly6/e;->j:I

    iget-object v11, v0, Ly6/d;->f:Ly6/f;

    iget-object v12, v0, Ly6/d;->g:[Ljava/lang/String;

    invoke-static {v11, v12, v4}, La8/d;->o(Ly6/f;[Ljava/lang/String;Ljava/util/Map;)Ly6/f;

    move-result-object v11

    iget-object v12, v5, Lr6/a$a;->a:Ljava/lang/CharSequence;

    check-cast v12, Landroid/text/SpannableStringBuilder;

    if-nez v12, :cond_83

    new-instance v12, Landroid/text/SpannableStringBuilder;

    invoke-direct {v12}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v12, v5, Lr6/a$a;->a:Ljava/lang/CharSequence;

    :cond_83
    if-eqz v11, :cond_24

    iget v13, v11, Ly6/f;->h:I

    const/4 v14, -0x1

    const/4 v3, 0x1

    if-ne v13, v14, :cond_91

    iget v15, v11, Ly6/f;->i:I

    if-ne v15, v14, :cond_91

    const/4 v13, -0x1

    goto :goto_9e

    :cond_91
    if-ne v13, v3, :cond_95

    const/4 v13, 0x1

    goto :goto_96

    :cond_95
    const/4 v13, 0x0

    :goto_96
    iget v15, v11, Ly6/f;->i:I

    if-ne v15, v3, :cond_9c

    const/4 v15, 0x2

    goto :goto_9d

    :cond_9c
    const/4 v15, 0x0

    :goto_9d
    or-int/2addr v13, v15

    :goto_9e
    if-eq v13, v14, :cond_c7

    new-instance v13, Landroid/text/style/StyleSpan;

    iget v15, v11, Ly6/f;->h:I

    if-ne v15, v14, :cond_ae

    iget v3, v11, Ly6/f;->i:I

    if-ne v3, v14, :cond_ad

    const/4 v3, 0x1

    const/4 v15, -0x1

    goto :goto_be

    :cond_ad
    const/4 v3, 0x1

    :cond_ae
    if-ne v15, v3, :cond_b3

    const/16 v16, 0x1

    goto :goto_b5

    :cond_b3
    const/16 v16, 0x0

    :goto_b5
    iget v15, v11, Ly6/f;->i:I

    if-ne v15, v3, :cond_bb

    const/4 v15, 0x2

    goto :goto_bc

    :cond_bb
    const/4 v15, 0x0

    :goto_bc
    or-int v15, v16, v15

    :goto_be
    invoke-direct {v13, v15}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/16 v15, 0x21

    invoke-interface {v12, v13, v7, v2, v15}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_c9

    :cond_c7
    const/16 v15, 0x21

    :goto_c9
    iget v13, v11, Ly6/f;->f:I

    if-ne v13, v3, :cond_d5

    new-instance v13, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v13}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-interface {v12, v13, v7, v2, v15}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_d5
    iget v13, v11, Ly6/f;->g:I

    if-ne v13, v3, :cond_e1

    new-instance v3, Landroid/text/style/UnderlineSpan;

    invoke-direct {v3}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-interface {v12, v3, v7, v2, v15}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    :cond_e1
    iget-boolean v3, v11, Ly6/f;->c:Z

    if-eqz v3, :cond_fc

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    iget-boolean v13, v11, Ly6/f;->c:Z

    if-eqz v13, :cond_f4

    iget v13, v11, Ly6/f;->b:I

    invoke-direct {v3, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-static {v12, v3, v7, v2}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    goto :goto_fc

    :cond_f4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Font color has not been defined."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_fc
    :goto_fc
    iget-boolean v3, v11, Ly6/f;->e:Z

    if-eqz v3, :cond_117

    new-instance v3, Landroid/text/style/BackgroundColorSpan;

    iget-boolean v13, v11, Ly6/f;->e:Z

    if-eqz v13, :cond_10f

    iget v13, v11, Ly6/f;->d:I

    invoke-direct {v3, v13}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-static {v12, v3, v7, v2}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    goto :goto_117

    :cond_10f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Background color has not been defined."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_117
    :goto_117
    iget-object v3, v11, Ly6/f;->a:Ljava/lang/String;

    if-eqz v3, :cond_125

    new-instance v3, Landroid/text/style/TypefaceSpan;

    iget-object v13, v11, Ly6/f;->a:Ljava/lang/String;

    invoke-direct {v3, v13}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-static {v12, v3, v7, v2}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    :cond_125
    iget-object v3, v11, Ly6/f;->r:Ly6/b;

    const/4 v13, 0x3

    if-eqz v3, :cond_14b

    iget v15, v3, Ly6/b;->a:I

    if-ne v15, v14, :cond_13b

    const/4 v14, 0x2

    if-eq v10, v14, :cond_137

    const/4 v14, 0x1

    if-ne v10, v14, :cond_135

    goto :goto_137

    :cond_135
    const/4 v10, 0x1

    goto :goto_138

    :cond_137
    :goto_137
    const/4 v10, 0x3

    :goto_138
    move v15, v10

    const/4 v10, 0x1

    goto :goto_13d

    :cond_13b
    iget v10, v3, Ly6/b;->b:I

    :goto_13d
    iget v3, v3, Ly6/b;->c:I

    const/4 v14, -0x2

    if-ne v3, v14, :cond_143

    const/4 v3, 0x1

    :cond_143
    new-instance v14, Lv6/d;

    invoke-direct {v14, v15, v10, v3}, Lv6/d;-><init>(III)V

    invoke-static {v12, v14, v7, v2}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    :cond_14b
    iget v3, v11, Ly6/f;->m:I

    const/4 v14, 0x2

    if-eq v3, v14, :cond_163

    if-eq v3, v13, :cond_157

    const/4 v10, 0x4

    if-eq v3, v10, :cond_157

    goto/16 :goto_206

    :cond_157
    new-instance v3, Ly6/a;

    invoke-direct {v3}, Ly6/a;-><init>()V

    const/16 v15, 0x21

    invoke-interface {v12, v3, v7, v2, v15}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_206

    :cond_163
    iget-object v3, v0, Ly6/d;->j:Ly6/d;

    :goto_165
    if-eqz v3, :cond_17a

    iget-object v14, v3, Ly6/d;->f:Ly6/f;

    iget-object v15, v3, Ly6/d;->g:[Ljava/lang/String;

    invoke-static {v14, v15, v4}, La8/d;->o(Ly6/f;[Ljava/lang/String;Ljava/util/Map;)Ly6/f;

    move-result-object v14

    if-eqz v14, :cond_177

    iget v14, v14, Ly6/f;->m:I

    const/4 v15, 0x1

    if-ne v14, v15, :cond_177

    goto :goto_17b

    :cond_177
    iget-object v3, v3, Ly6/d;->j:Ly6/d;

    goto :goto_165

    :cond_17a
    const/4 v3, 0x0

    :goto_17b
    if-nez v3, :cond_17f

    goto/16 :goto_206

    :cond_17f
    new-instance v14, Ljava/util/ArrayDeque;

    invoke-direct {v14}, Ljava/util/ArrayDeque;-><init>()V

    invoke-virtual {v14, v3}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    :goto_187
    invoke-virtual {v14}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_1ba

    invoke-virtual {v14}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ly6/d;

    iget-object v10, v15, Ly6/d;->f:Ly6/f;

    iget-object v13, v15, Ly6/d;->g:[Ljava/lang/String;

    invoke-static {v10, v13, v4}, La8/d;->o(Ly6/f;[Ljava/lang/String;Ljava/util/Map;)Ly6/f;

    move-result-object v10

    if-eqz v10, :cond_1a4

    iget v10, v10, Ly6/f;->m:I

    const/4 v13, 0x3

    if-ne v10, v13, :cond_1a4

    move-object v10, v15

    goto :goto_1bb

    :cond_1a4
    invoke-virtual {v15}, Ly6/d;->c()I

    move-result v10

    const/16 v16, 0x1

    add-int/lit8 v10, v10, -0x1

    :goto_1ac
    if-ltz v10, :cond_1b8

    invoke-virtual {v15, v10}, Ly6/d;->b(I)Ly6/d;

    move-result-object v13

    invoke-virtual {v14, v13}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    add-int/lit8 v10, v10, -0x1

    goto :goto_1ac

    :cond_1b8
    const/4 v13, 0x3

    goto :goto_187

    :cond_1ba
    const/4 v10, 0x0

    :goto_1bb
    if-nez v10, :cond_1be

    goto :goto_206

    :cond_1be
    invoke-virtual {v10}, Ly6/d;->c()I

    move-result v13

    const/4 v14, 0x1

    if-ne v13, v14, :cond_1ff

    const/4 v13, 0x0

    invoke-virtual {v10, v13}, Ly6/d;->b(I)Ly6/d;

    move-result-object v14

    iget-object v14, v14, Ly6/d;->b:Ljava/lang/String;

    if-eqz v14, :cond_1ff

    invoke-virtual {v10, v13}, Ly6/d;->b(I)Ly6/d;

    move-result-object v13

    iget-object v13, v13, Ly6/d;->b:Ljava/lang/String;

    sget v14, Ld7/j0;->a:I

    iget-object v14, v10, Ly6/d;->f:Ly6/f;

    iget-object v10, v10, Ly6/d;->g:[Ljava/lang/String;

    invoke-static {v14, v10, v4}, La8/d;->o(Ly6/f;[Ljava/lang/String;Ljava/util/Map;)Ly6/f;

    move-result-object v10

    if-eqz v10, :cond_1e4

    iget v10, v10, Ly6/f;->n:I

    :goto_1e2
    const/4 v14, -0x1

    goto :goto_1e6

    :cond_1e4
    const/4 v10, -0x1

    goto :goto_1e2

    :goto_1e6
    if-ne v10, v14, :cond_1f4

    iget-object v14, v3, Ly6/d;->f:Ly6/f;

    iget-object v3, v3, Ly6/d;->g:[Ljava/lang/String;

    invoke-static {v14, v3, v4}, La8/d;->o(Ly6/f;[Ljava/lang/String;Ljava/util/Map;)Ly6/f;

    move-result-object v3

    if-eqz v3, :cond_1f4

    iget v10, v3, Ly6/f;->n:I

    :cond_1f4
    new-instance v3, Lv6/c;

    invoke-direct {v3, v13, v10}, Lv6/c;-><init>(Ljava/lang/String;I)V

    const/16 v15, 0x21

    invoke-interface {v12, v3, v7, v2, v15}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_206

    :cond_1ff
    const-string v3, "TtmlRenderUtil"

    const-string v10, "Skipping rubyText node without exactly one text child."

    invoke-static {v3, v10}, Ld7/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_206
    iget v3, v11, Ly6/f;->q:I

    const/4 v14, 0x1

    if-ne v3, v14, :cond_213

    new-instance v3, Lv6/a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static {v12, v3, v7, v2}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    :cond_213
    iget v3, v11, Ly6/f;->j:I

    const/high16 v10, 0x42c80000    # 100.0f

    if-eq v3, v14, :cond_237

    const/4 v14, 0x2

    if-eq v3, v14, :cond_22c

    const/4 v13, 0x3

    if-eq v3, v13, :cond_220

    goto :goto_243

    :cond_220
    new-instance v3, Landroid/text/style/RelativeSizeSpan;

    iget v13, v11, Ly6/f;->k:F

    div-float/2addr v13, v10

    invoke-direct {v3, v13}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-static {v12, v3, v7, v2}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    goto :goto_243

    :cond_22c
    new-instance v3, Landroid/text/style/RelativeSizeSpan;

    iget v13, v11, Ly6/f;->k:F

    invoke-direct {v3, v13}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-static {v12, v3, v7, v2}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    goto :goto_243

    :cond_237
    new-instance v3, Landroid/text/style/AbsoluteSizeSpan;

    iget v13, v11, Ly6/f;->k:F

    float-to-int v13, v13

    const/4 v14, 0x1

    invoke-direct {v3, v13, v14}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    invoke-static {v12, v3, v7, v2}, Lcc/f;->a(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;II)V

    :goto_243
    const-string v2, "p"

    iget-object v3, v0, Ly6/d;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    iget v2, v11, Ly6/f;->s:F

    const v3, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v3, v2, v3

    if-eqz v3, :cond_25d

    const/high16 v3, -0x3d4c0000    # -90.0f

    mul-float v2, v2, v3

    div-float/2addr v2, v10

    iput v2, v5, Lr6/a$a;->q:F

    :cond_25d
    iget-object v2, v11, Ly6/f;->o:Landroid/text/Layout$Alignment;

    if-eqz v2, :cond_263

    iput-object v2, v5, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    :cond_263
    iget-object v2, v11, Ly6/f;->p:Landroid/text/Layout$Alignment;

    if-eqz v2, :cond_24

    iput-object v2, v5, Lr6/a$a;->d:Landroid/text/Layout$Alignment;

    goto/16 :goto_24

    :cond_26b
    move-object/from16 v9, p4

    move-object/from16 v8, p6

    goto/16 :goto_24

    :cond_271
    const/4 v13, 0x0

    :goto_272
    move-object/from16 v9, p4

    move-object/from16 v8, p6

    invoke-virtual {v0}, Ly6/d;->c()I

    move-result v1

    if-ge v13, v1, :cond_28c

    invoke-virtual {v0, v13}, Ly6/d;->b(I)Ly6/d;

    move-result-object v1

    move-wide/from16 v2, p1

    move-object v7, v8

    move-object v5, v9

    invoke-virtual/range {v1 .. v7}, Ly6/d;->h(JLjava/util/Map;Ljava/util/HashMap;Ljava/lang/String;Ljava/util/TreeMap;)V

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v4, p3

    goto :goto_272

    :cond_28c
    :goto_28c
    return-void
.end method

.method public final i(JZLjava/lang/String;Ljava/util/TreeMap;)V
    .registers 16

    iget-object v0, p0, Ly6/d;->k:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v6, p0, Ly6/d;->l:Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/HashMap;->clear()V

    const-string v1, "metadata"

    iget-object v2, p0, Ly6/d;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto/16 :goto_f9

    :cond_16
    const-string v1, ""

    iget-object v3, p0, Ly6/d;->h:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    move-object v4, p4

    goto :goto_23

    :cond_22
    move-object v4, v3

    :goto_23
    iget-boolean p4, p0, Ly6/d;->c:Z

    if-eqz p4, :cond_36

    if-eqz p3, :cond_36

    invoke-static {v4, p5}, Ly6/d;->e(Ljava/lang/String;Ljava/util/TreeMap;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    iget-object p2, p0, Ly6/d;->b:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    return-void

    :cond_36
    const-string p4, "br"

    invoke-virtual {p4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const/16 v7, 0xa

    if-eqz p4, :cond_4a

    if-eqz p3, :cond_4a

    invoke-static {v4, p5}, Ly6/d;->e(Ljava/lang/String;Ljava/util/TreeMap;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    return-void

    :cond_4a
    invoke-virtual/range {p0 .. p2}, Ly6/d;->f(J)Z

    move-result p4

    if-eqz p4, :cond_f9

    invoke-virtual {p5}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_58
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_81

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr6/a$a;

    iget-object v1, v1, Lr6/a$a;->a:Ljava/lang/CharSequence;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_58

    :cond_81
    const-string p4, "p"

    invoke-virtual {p4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_89
    invoke-virtual {p0}, Ly6/d;->c()I

    move-result v0

    const/4 v1, 0x1

    if-ge v9, v0, :cond_a5

    invoke-virtual {p0, v9}, Ly6/d;->b(I)Ly6/d;

    move-result-object v0

    if-nez p3, :cond_9d

    if-eqz p4, :cond_99

    goto :goto_9d

    :cond_99
    const/4 v3, 0x0

    :goto_9a
    move-wide v1, p1

    move-object v5, p5

    goto :goto_9f

    :cond_9d
    :goto_9d
    const/4 v3, 0x1

    goto :goto_9a

    :goto_9f
    invoke-virtual/range {v0 .. v5}, Ly6/d;->i(JZLjava/lang/String;Ljava/util/TreeMap;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_89

    :cond_a5
    if-eqz p4, :cond_c8

    invoke-static {v4, p5}, Ly6/d;->e(Ljava/lang/String;Ljava/util/TreeMap;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p2

    sub-int/2addr p2, v1

    :goto_b0
    if-ltz p2, :cond_bd

    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result p3

    const/16 p4, 0x20

    if-ne p3, p4, :cond_bd

    add-int/lit8 p2, p2, -0x1

    goto :goto_b0

    :cond_bd
    if-ltz p2, :cond_c8

    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result p2

    if-eq p2, v7, :cond_c8

    invoke-virtual {p1, v7}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :cond_c8
    invoke-virtual {p5}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_f9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lr6/a$a;

    iget-object p2, p2, Lr6/a$a;->a:Ljava/lang/CharSequence;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v6, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d0

    :cond_f9
    :goto_f9
    return-void
.end method
