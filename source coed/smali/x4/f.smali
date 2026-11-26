###### Class x4.f (x4.f)
.class public final Lx4/f;
.super Ljava/lang/Object;

# interfaces
.implements Lu4/e;


# instance fields
.field public final a:Lx4/b;

.field public final b:[J

.field public final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lx4/e;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Lx4/b;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx4/f;->a:Lx4/b;

    iput-object p3, p0, Lx4/f;->d:Ljava/util/HashMap;

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    iput-object p2, p0, Lx4/f;->c:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ljava/util/TreeSet;

    invoke-direct {p2}, Ljava/util/TreeSet;-><init>()V

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lx4/b;->b(Ljava/util/TreeSet;Z)V

    invoke-virtual {p2}, Ljava/util/TreeSet;->size()I

    move-result p1

    new-array p1, p1, [J

    invoke-virtual {p2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_23
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    add-int/lit8 v2, p3, 0x1

    aput-wide v0, p1, p3

    move p3, v2

    goto :goto_23

    :cond_39
    iput-object p1, p0, Lx4/f;->b:[J

    return-void
.end method


# virtual methods
.method public final a(J)I
    .registers 5

    const/4 v0, 0x0

    iget-object v1, p0, Lx4/f;->b:[J

    invoke-static {v1, p1, p2, v0, v0}, Lb5/r;->b([JJZZ)I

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
            "Lu4/b;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lx4/f;->a:Lx4/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    const/4 v3, 0x0

    iget-object v4, v0, Lx4/b;->g:Ljava/lang/String;

    move-wide v1, p1

    invoke-virtual/range {v0 .. v5}, Lx4/b;->e(JZLjava/lang/String;Ljava/util/TreeMap;)V

    iget-object p1, p0, Lx4/f;->c:Ljava/util/Map;

    invoke-virtual {v0, p1, v5}, Lx4/b;->d(Ljava/util/Map;Ljava/util/TreeMap;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_23
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lx4/f;->d:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx4/d;

    new-instance v2, Lu4/b;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_4a
    const/16 v6, 0x20

    if-ge v5, v0, :cond_72

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v7

    if-ne v7, v6, :cond_6f

    add-int/lit8 v7, v5, 0x1

    move v8, v7

    :goto_57
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v9

    if-ge v8, v9, :cond_66

    invoke-virtual {v3, v8}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v9

    if-ne v9, v6, :cond_66

    add-int/lit8 v8, v8, 0x1

    goto :goto_57

    :cond_66
    sub-int/2addr v8, v7

    if-lez v8, :cond_6f

    add-int v6, v5, v8

    invoke-virtual {v3, v5, v6}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    sub-int/2addr v0, v8

    :cond_6f
    add-int/lit8 v5, v5, 0x1

    goto :goto_4a

    :cond_72
    if-lez v0, :cond_80

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v6, :cond_80

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v0, v0, -0x1

    :cond_80
    const/4 v5, 0x0

    :goto_81
    add-int/lit8 v7, v0, -0x1

    const/16 v8, 0xa

    if-ge v5, v7, :cond_9f

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v7

    if-ne v7, v8, :cond_9c

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v3, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v8

    if-ne v8, v6, :cond_9c

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {v3, v7, v8}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v0, v0, -0x1

    :cond_9c
    add-int/lit8 v5, v5, 0x1

    goto :goto_81

    :cond_9f
    if-lez v0, :cond_ac

    invoke-virtual {v3, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v6, :cond_ac

    invoke-virtual {v3, v7, v0}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v0, v0, -0x1

    :cond_ac
    :goto_ac
    add-int/lit8 v5, v0, -0x1

    if-ge v4, v5, :cond_c6

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v6, :cond_c3

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v7

    if-ne v7, v8, :cond_c3

    invoke-virtual {v3, v4, v5}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v0, v0, -0x1

    :cond_c3
    add-int/lit8 v4, v4, 0x1

    goto :goto_ac

    :cond_c6
    if-lez v0, :cond_d1

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v4

    if-ne v4, v8, :cond_d1

    invoke-virtual {v3, v5, v0}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    :cond_d1
    iget v5, v1, Lx4/d;->b:F

    iget v6, v1, Lx4/d;->c:I

    iget v8, v1, Lx4/d;->a:F

    const/high16 v9, -0x80000000

    iget v10, v1, Lx4/d;->d:F

    const/4 v4, 0x0

    const/high16 v7, -0x80000000

    invoke-direct/range {v2 .. v10}, Lu4/b;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIF)V

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_23

    :cond_e6
    return-object p1
.end method

.method public final d(I)J
    .registers 5

    iget-object v0, p0, Lx4/f;->b:[J

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public final e()I
    .registers 2

    iget-object v0, p0, Lx4/f;->b:[J

    array-length v0, v0

    return v0
.end method
