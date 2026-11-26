###### Class x4.b (x4.b)
.class public final Lx4/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Z

.field public final d:J

.field public final e:J

.field public final f:Lx4/e;

.field public final g:Ljava/lang/String;

.field public final h:[Ljava/lang/String;

.field public final i:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public k:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JJLx4/e;[Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx4/b;->a:Ljava/lang/String;

    iput-object p2, p0, Lx4/b;->b:Ljava/lang/String;

    iput-object p7, p0, Lx4/b;->f:Lx4/e;

    iput-object p8, p0, Lx4/b;->h:[Ljava/lang/String;

    if-eqz p2, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    iput-boolean p1, p0, Lx4/b;->c:Z

    iput-wide p3, p0, Lx4/b;->d:J

    iput-wide p5, p0, Lx4/b;->e:J

    invoke-virtual {p9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p9, p0, Lx4/b;->g:Ljava/lang/String;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lx4/b;->i:Ljava/util/HashMap;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lx4/b;->j:Ljava/util/HashMap;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lx4/b;
    .registers 11

    new-instance v0, Lx4/b;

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

    const/4 v8, 0x0

    const-string v9, ""

    const/4 v1, 0x0

    const-wide/16 v3, -0x1

    const-wide/16 v5, -0x1

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v9}, Lx4/b;-><init>(Ljava/lang/String;Ljava/lang/String;JJLx4/e;[Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static c(Ljava/lang/String;Ljava/util/TreeMap;)Landroid/text/SpannableStringBuilder;
    .registers 3

    invoke-virtual {p1, p0}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    invoke-virtual {p1, p0, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e
    invoke-virtual {p1, p0}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/text/SpannableStringBuilder;

    return-object p0
.end method


# virtual methods
.method public final b(Ljava/util/TreeSet;Z)V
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

    iget-object v1, p0, Lx4/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez p2, :cond_c

    if-eqz v0, :cond_28

    :cond_c
    const-wide/16 v1, -0x1

    iget-wide v3, p0, Lx4/b;->d:J

    cmp-long v5, v3, v1

    if-eqz v5, :cond_1b

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_1b
    iget-wide v3, p0, Lx4/b;->e:J

    cmp-long v5, v3, v1

    if-eqz v5, :cond_28

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_28
    iget-object v1, p0, Lx4/b;->k:Ljava/util/ArrayList;

    if-nez v1, :cond_2d

    goto :goto_4d

    :cond_2d
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_2f
    iget-object v3, p0, Lx4/b;->k:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_4d

    iget-object v3, p0, Lx4/b;->k:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx4/b;

    if-nez p2, :cond_46

    if-eqz v0, :cond_44

    goto :goto_46

    :cond_44
    const/4 v4, 0x0

    goto :goto_47

    :cond_46
    :goto_46
    const/4 v4, 0x1

    :goto_47
    invoke-virtual {v3, p1, v4}, Lx4/b;->b(Ljava/util/TreeSet;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2f

    :cond_4d
    :goto_4d
    return-void
.end method

.method public final d(Ljava/util/Map;Ljava/util/TreeMap;)V
    .registers 15

    iget-object v0, p0, Lx4/b;->j:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lx4/b;->i:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_30

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_31

    :cond_30
    const/4 v3, 0x0

    :goto_31
    invoke-virtual {p2, v2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/text/SpannableStringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v3, v1, :cond_178

    const/4 v4, 0x1

    iget-object v6, p0, Lx4/b;->f:Lx4/e;

    iget-object v7, p0, Lx4/b;->h:[Ljava/lang/String;

    if-nez v6, :cond_4e

    if-nez v7, :cond_4e

    const/4 v6, 0x0

    goto :goto_a4

    :cond_4e
    if-nez v6, :cond_5c

    array-length v8, v7

    if-ne v8, v4, :cond_5c

    aget-object v6, v7, v5

    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx4/e;

    goto :goto_a4

    :cond_5c
    if-nez v6, :cond_78

    array-length v8, v7

    if-le v8, v4, :cond_78

    new-instance v6, Lx4/e;

    invoke-direct {v6}, Lx4/e;-><init>()V

    array-length v8, v7

    const/4 v9, 0x0

    :goto_68
    if-ge v9, v8, :cond_a4

    aget-object v10, v7, v9

    invoke-interface {p1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lx4/e;

    invoke-virtual {v6, v10}, Lx4/e;->a(Lx4/e;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_68

    :cond_78
    if-eqz v6, :cond_8b

    if-eqz v7, :cond_8b

    array-length v8, v7

    if-ne v8, v4, :cond_8b

    aget-object v7, v7, v5

    invoke-interface {p1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lx4/e;

    invoke-virtual {v6, v7}, Lx4/e;->a(Lx4/e;)V

    goto :goto_a4

    :cond_8b
    if-eqz v6, :cond_a4

    if-eqz v7, :cond_a4

    array-length v8, v7

    if-le v8, v4, :cond_a4

    array-length v8, v7

    const/4 v9, 0x0

    :goto_94
    if-ge v9, v8, :cond_a4

    aget-object v10, v7, v9

    invoke-interface {p1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lx4/e;

    invoke-virtual {v6, v10}, Lx4/e;->a(Lx4/e;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_94

    :cond_a4
    :goto_a4
    if-eqz v6, :cond_178

    iget v7, v6, Lx4/e;->h:I

    const/4 v8, -0x1

    if-ne v7, v8, :cond_b1

    iget v9, v6, Lx4/e;->i:I

    if-ne v9, v8, :cond_b1

    const/4 v7, -0x1

    goto :goto_bc

    :cond_b1
    if-eq v7, v8, :cond_b4

    goto :goto_b5

    :cond_b4
    const/4 v7, 0x0

    :goto_b5
    iget v9, v6, Lx4/e;->i:I

    if-eq v9, v8, :cond_ba

    goto :goto_bb

    :cond_ba
    const/4 v9, 0x0

    :goto_bb
    or-int/2addr v7, v9

    :goto_bc
    const/16 v9, 0x21

    if-eq v7, v8, :cond_dd

    new-instance v7, Landroid/text/style/StyleSpan;

    iget v10, v6, Lx4/e;->h:I

    if-ne v10, v8, :cond_cc

    iget v11, v6, Lx4/e;->i:I

    if-ne v11, v8, :cond_cc

    const/4 v10, -0x1

    goto :goto_d7

    :cond_cc
    if-eq v10, v8, :cond_cf

    goto :goto_d0

    :cond_cf
    const/4 v10, 0x0

    :goto_d0
    iget v11, v6, Lx4/e;->i:I

    if-eq v11, v8, :cond_d5

    goto :goto_d6

    :cond_d5
    const/4 v11, 0x0

    :goto_d6
    or-int/2addr v10, v11

    :goto_d7
    invoke-direct {v7, v10}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v2, v7, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_dd
    iget v7, v6, Lx4/e;->f:I

    if-ne v7, v4, :cond_e9

    new-instance v7, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v7}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-virtual {v2, v7, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_e9
    iget v7, v6, Lx4/e;->g:I

    if-ne v7, v4, :cond_f5

    new-instance v7, Landroid/text/style/UnderlineSpan;

    invoke-direct {v7}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {v2, v7, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_f5
    iget-boolean v7, v6, Lx4/e;->c:Z

    if-eqz v7, :cond_110

    new-instance v7, Landroid/text/style/ForegroundColorSpan;

    iget-boolean v10, v6, Lx4/e;->c:Z

    if-eqz v10, :cond_108

    iget v10, v6, Lx4/e;->b:I

    invoke-direct {v7, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v2, v7, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_110

    :cond_108
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Font color has not been defined."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_110
    :goto_110
    iget-boolean v7, v6, Lx4/e;->e:Z

    if-eqz v7, :cond_12b

    new-instance v7, Landroid/text/style/BackgroundColorSpan;

    iget-boolean v10, v6, Lx4/e;->e:Z

    if-eqz v10, :cond_123

    iget v10, v6, Lx4/e;->d:I

    invoke-direct {v7, v10}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-virtual {v2, v7, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_12b

    :cond_123
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Background color has not been defined."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_12b
    :goto_12b
    iget-object v7, v6, Lx4/e;->a:Ljava/lang/String;

    if-eqz v7, :cond_139

    new-instance v7, Landroid/text/style/TypefaceSpan;

    iget-object v10, v6, Lx4/e;->a:Ljava/lang/String;

    invoke-direct {v7, v10}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_139
    iget-object v7, v6, Lx4/e;->m:Landroid/text/Layout$Alignment;

    if-eqz v7, :cond_147

    new-instance v7, Landroid/text/style/AlignmentSpan$Standard;

    iget-object v10, v6, Lx4/e;->m:Landroid/text/Layout$Alignment;

    invoke-direct {v7, v10}, Landroid/text/style/AlignmentSpan$Standard;-><init>(Landroid/text/Layout$Alignment;)V

    invoke-virtual {v2, v7, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_147
    iget v7, v6, Lx4/e;->j:I

    if-eq v7, v8, :cond_178

    if-eq v7, v4, :cond_16d

    const/4 v4, 0x2

    if-eq v7, v4, :cond_162

    const/4 v4, 0x3

    if-eq v7, v4, :cond_154

    goto :goto_178

    :cond_154
    new-instance v4, Landroid/text/style/RelativeSizeSpan;

    iget v6, v6, Lx4/e;->k:F

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v6, v7

    invoke-direct {v4, v6}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v2, v4, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_178

    :cond_162
    new-instance v4, Landroid/text/style/RelativeSizeSpan;

    iget v6, v6, Lx4/e;->k:F

    invoke-direct {v4, v6}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v2, v4, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_178

    :cond_16d
    new-instance v7, Landroid/text/style/AbsoluteSizeSpan;

    iget v6, v6, Lx4/e;->k:F

    float-to-int v6, v6

    invoke-direct {v7, v6, v4}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    invoke-virtual {v2, v7, v3, v1, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_178
    :goto_178
    const/4 v1, 0x0

    :goto_179
    iget-object v2, p0, Lx4/b;->k:Ljava/util/ArrayList;

    if-nez v2, :cond_17f

    const/4 v2, 0x0

    goto :goto_183

    :cond_17f
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_183
    if-ge v1, v2, :cond_a

    iget-object v2, p0, Lx4/b;->k:Ljava/util/ArrayList;

    if-eqz v2, :cond_195

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx4/b;

    invoke-virtual {v2, p1, p2}, Lx4/b;->d(Ljava/util/Map;Ljava/util/TreeMap;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_179

    :cond_195
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1

    :cond_19b
    return-void
.end method

.method public final e(JZLjava/lang/String;Ljava/util/TreeMap;)V
    .registers 20

    move-object/from16 v5, p5

    iget-object v0, p0, Lx4/b;->i:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v6, p0, Lx4/b;->j:Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/HashMap;->clear()V

    const-string v1, ""

    iget-object v2, p0, Lx4/b;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    move-object/from16 v4, p4

    goto :goto_1a

    :cond_19
    move-object v4, v2

    :goto_1a
    iget-boolean v1, p0, Lx4/b;->c:Z

    if-eqz v1, :cond_2a

    if-eqz p3, :cond_2a

    invoke-static {v4, v5}, Lx4/b;->c(Ljava/lang/String;Ljava/util/TreeMap;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    iget-object v1, p0, Lx4/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    return-void

    :cond_2a
    const-string v1, "br"

    iget-object v2, p0, Lx4/b;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v7, 0xa

    if-eqz v1, :cond_40

    if-eqz p3, :cond_40

    invoke-static {v4, v5}, Lx4/b;->c(Ljava/lang/String;Ljava/util/TreeMap;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    return-void

    :cond_40
    const-string v1, "metadata"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    goto/16 :goto_118

    :cond_4a
    iget-wide v8, p0, Lx4/b;->e:J

    iget-wide v10, p0, Lx4/b;->d:J

    const-wide/16 v12, -0x1

    cmp-long v1, v10, v12

    if-nez v1, :cond_58

    cmp-long v3, v8, v12

    if-eqz v3, :cond_6c

    :cond_58
    cmp-long v3, v10, p1

    if-gtz v3, :cond_60

    cmp-long v10, v8, v12

    if-eqz v10, :cond_6c

    :cond_60
    if-nez v1, :cond_66

    cmp-long v1, p1, v8

    if-ltz v1, :cond_6c

    :cond_66
    if-gtz v3, :cond_118

    cmp-long v1, p1, v8

    if-gez v1, :cond_118

    :cond_6c
    const-string v1, "p"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v5}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7a

    :cond_9c
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_9e
    iget-object v0, p0, Lx4/b;->k:Ljava/util/ArrayList;

    if-nez v0, :cond_a4

    const/4 v0, 0x0

    goto :goto_a8

    :cond_a4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_a8
    const/4 v1, 0x1

    if-ge v10, v0, :cond_cb

    iget-object v0, p0, Lx4/b;->k:Ljava/util/ArrayList;

    if-eqz v0, :cond_c5

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx4/b;

    if-nez p3, :cond_bd

    if-eqz v8, :cond_ba

    goto :goto_bd

    :cond_ba
    const/4 v3, 0x0

    :goto_bb
    move-wide v1, p1

    goto :goto_bf

    :cond_bd
    :goto_bd
    const/4 v3, 0x1

    goto :goto_bb

    :goto_bf
    invoke-virtual/range {v0 .. v5}, Lx4/b;->e(JZLjava/lang/String;Ljava/util/TreeMap;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_9e

    :cond_c5
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    :cond_cb
    if-eqz v8, :cond_ee

    invoke-static {v4, v5}, Lx4/b;->c(Ljava/lang/String;Ljava/util/TreeMap;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    sub-int/2addr v2, v1

    :goto_d6
    if-ltz v2, :cond_e3

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v1

    const/16 v3, 0x20

    if-ne v1, v3, :cond_e3

    add-int/lit8 v2, v2, -0x1

    goto :goto_d6

    :cond_e3
    if-ltz v2, :cond_ee

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v1

    if-eq v1, v7, :cond_ee

    invoke-virtual {v0, v7}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :cond_ee
    invoke-virtual {v5}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_118

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v6, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f6

    :cond_118
    :goto_118
    return-void
.end method
