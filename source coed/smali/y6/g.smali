###### Class y6.g (y6.g)
.class public final Ly6/g;
.super Ljava/lang/Object;

# interfaces
.implements Lr6/d;


# instance fields
.field public final a:Ly6/d;

.field public final b:[J

.field public final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ly6/f;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/HashMap;

.field public final e:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Ly6/d;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly6/g;->a:Ly6/d;

    iput-object p3, p0, Ly6/g;->d:Ljava/util/HashMap;

    iput-object p4, p0, Ly6/g;->e:Ljava/util/HashMap;

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    iput-object p2, p0, Ly6/g;->c:Ljava/util/Map;

    new-instance p2, Ljava/util/TreeSet;

    invoke-direct {p2}, Ljava/util/TreeSet;-><init>()V

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Ly6/d;->d(Ljava/util/TreeSet;Z)V

    invoke-virtual {p2}, Ljava/util/TreeSet;->size()I

    move-result p1

    new-array p1, p1, [J

    invoke-virtual {p2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_22
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_38

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Long;

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    add-int/lit8 p4, p3, 0x1

    aput-wide v0, p1, p3

    move p3, p4

    goto :goto_22

    :cond_38
    iput-object p1, p0, Ly6/g;->b:[J

    return-void
.end method


# virtual methods
.method public final a(J)I
    .registers 5

    const/4 v0, 0x0

    iget-object v1, p0, Ly6/g;->b:[J

    invoke-static {v1, p1, p2, v0}, Ld7/j0;->b([JJZ)I

    move-result p1

    array-length p2, v1

    if-ge p1, p2, :cond_b

    return p1

    :cond_b
    const/4 p1, -0x1

    return p1
.end method

.method public final b(J)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lr6/a;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Ly6/g;->a:Ly6/d;

    iget-object v2, v1, Ly6/d;->h:Ljava/lang/String;

    invoke-virtual {v1, p1, p2, v2, v0}, Ly6/d;->g(JLjava/lang/String;Ljava/util/ArrayList;)V

    new-instance v6, Ljava/util/TreeMap;

    invoke-direct {v6}, Ljava/util/TreeMap;-><init>()V

    const/4 v4, 0x0

    iget-object v5, v1, Ly6/d;->h:Ljava/lang/String;

    move-wide v2, p1

    invoke-virtual/range {v1 .. v6}, Ly6/d;->i(JZLjava/lang/String;Ljava/util/TreeMap;)V

    iget-object p1, v1, Ly6/d;->h:Ljava/lang/String;

    iget-object v4, p0, Ly6/g;->c:Ljava/util/Map;

    iget-object v5, p0, Ly6/g;->d:Ljava/util/HashMap;

    move-object v7, v6

    move-object v6, p1

    invoke-virtual/range {v1 .. v7}, Ly6/d;->h(JLjava/util/Map;Ljava/util/HashMap;Ljava/lang/String;Ljava/util/TreeMap;)V

    move-object v6, v7

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_2f
    if-ge v2, p2, :cond_85

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/util/Pair;

    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    iget-object v7, p0, Ly6/g;->e:Ljava/util/HashMap;

    invoke-virtual {v7, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_46

    goto :goto_2f

    :cond_46
    invoke-static {v4, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    array-length v7, v4

    invoke-static {v4, v1, v7}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ly6/e;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Lr6/a$a;

    invoke-direct {v7}, Lr6/a$a;-><init>()V

    iput-object v4, v7, Lr6/a$a;->b:Landroid/graphics/Bitmap;

    iget v4, v3, Ly6/e;->b:F

    iput v4, v7, Lr6/a$a;->h:F

    iput v1, v7, Lr6/a$a;->i:I

    iget v4, v3, Ly6/e;->c:F

    iput v4, v7, Lr6/a$a;->e:F

    iput v1, v7, Lr6/a$a;->f:I

    iget v4, v3, Ly6/e;->e:I

    iput v4, v7, Lr6/a$a;->g:I

    iget v4, v3, Ly6/e;->f:F

    iput v4, v7, Lr6/a$a;->l:F

    iget v4, v3, Ly6/e;->g:F

    iput v4, v7, Lr6/a$a;->m:F

    iget v3, v3, Ly6/e;->j:I

    iput v3, v7, Lr6/a$a;->p:I

    invoke-virtual {v7}, Lr6/a$a;->a()Lr6/a;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2f

    :cond_85
    invoke-virtual {v6}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_8d
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1af

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ly6/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr6/a$a;

    iget-object v3, v0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v3, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    const-class v6, Ly6/a;

    invoke-virtual {v3, v1, v4, v6}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ly6/a;

    array-length v6, v4

    const/4 v7, 0x0

    :goto_c1
    if-ge v7, v6, :cond_d5

    aget-object v8, v4, v7

    invoke-virtual {v3, v8}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v9

    invoke-virtual {v3, v8}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    move-result v8

    const-string v10, ""

    invoke-virtual {v3, v9, v8, v10}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_c1

    :cond_d5
    const/4 v4, 0x0

    :goto_d6
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    const/16 v7, 0x20

    if-ge v4, v6, :cond_100

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v6

    if-ne v6, v7, :cond_fd

    add-int/lit8 v6, v4, 0x1

    move v8, v6

    :goto_e7
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v9

    if-ge v8, v9, :cond_f6

    invoke-virtual {v3, v8}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v9

    if-ne v9, v7, :cond_f6

    add-int/lit8 v8, v8, 0x1

    goto :goto_e7

    :cond_f6
    sub-int/2addr v8, v6

    if-lez v8, :cond_fd

    add-int/2addr v8, v4

    invoke-virtual {v3, v4, v8}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_fd
    add-int/lit8 v4, v4, 0x1

    goto :goto_d6

    :cond_100
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    const/4 v6, 0x1

    if-lez v4, :cond_110

    invoke-virtual {v3, v1}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v4

    if-ne v4, v7, :cond_110

    invoke-virtual {v3, v1, v6}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_110
    const/4 v4, 0x0

    :goto_111
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    sub-int/2addr v8, v6

    const/16 v9, 0xa

    if-ge v4, v8, :cond_130

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v8

    if-ne v8, v9, :cond_12d

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {v3, v8}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v9

    if-ne v9, v7, :cond_12d

    add-int/lit8 v9, v4, 0x2

    invoke-virtual {v3, v8, v9}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_12d
    add-int/lit8 v4, v4, 0x1

    goto :goto_111

    :cond_130
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_14d

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    sub-int/2addr v4, v6

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v4

    if-ne v4, v7, :cond_14d

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    sub-int/2addr v4, v6

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    invoke-virtual {v3, v4, v8}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_14d
    const/4 v4, 0x0

    :goto_14e
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    sub-int/2addr v8, v6

    if-ge v4, v8, :cond_169

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v8

    if-ne v8, v7, :cond_166

    add-int/lit8 v8, v4, 0x1

    invoke-virtual {v3, v8}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v10

    if-ne v10, v9, :cond_166

    invoke-virtual {v3, v4, v8}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_166
    add-int/lit8 v4, v4, 0x1

    goto :goto_14e

    :cond_169
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_186

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    sub-int/2addr v4, v6

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v4

    if-ne v4, v9, :cond_186

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    sub-int/2addr v4, v6

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    invoke-virtual {v3, v4, v6}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_186
    iget v3, v2, Ly6/e;->c:F

    iget v4, v2, Ly6/e;->d:I

    iput v3, v0, Lr6/a$a;->e:F

    iput v4, v0, Lr6/a$a;->f:I

    iget v3, v2, Ly6/e;->e:I

    iput v3, v0, Lr6/a$a;->g:I

    iget v3, v2, Ly6/e;->b:F

    iput v3, v0, Lr6/a$a;->h:F

    iget v3, v2, Ly6/e;->f:F

    iput v3, v0, Lr6/a$a;->l:F

    iget v3, v2, Ly6/e;->i:F

    iget v4, v2, Ly6/e;->h:I

    iput v3, v0, Lr6/a$a;->k:F

    iput v4, v0, Lr6/a$a;->j:I

    iget v2, v2, Ly6/e;->j:I

    iput v2, v0, Lr6/a$a;->p:I

    invoke-virtual {v0}, Lr6/a$a;->a()Lr6/a;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_8d

    :cond_1af
    return-object p1
.end method

.method public final d(I)J
    .registers 5

    iget-object v0, p0, Ly6/g;->b:[J

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public final e()I
    .registers 2

    iget-object v0, p0, Ly6/g;->b:[J

    array-length v0, v0

    return v0
.end method
