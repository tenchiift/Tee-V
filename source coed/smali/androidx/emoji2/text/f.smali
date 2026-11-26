###### Class androidx.emoji2.text.f (androidx.emoji2.text.f)
.class public final Landroidx/emoji2/text/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroidx/emoji2/text/d$j;

.field public final b:Landroidx/emoji2/text/h;

.field public final c:Landroidx/emoji2/text/d$e;


# direct methods
.method public constructor <init>(Landroidx/emoji2/text/h;Landroidx/emoji2/text/d$d;Landroidx/emoji2/text/b;Ljava/util/Set;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Landroidx/emoji2/text/f;->a:Landroidx/emoji2/text/d$j;

    iput-object p1, p0, Landroidx/emoji2/text/f;->b:Landroidx/emoji2/text/h;

    iput-object p3, p0, Landroidx/emoji2/text/f;->c:Landroidx/emoji2/text/d$e;

    invoke-interface {p4}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_10

    goto :goto_38

    :cond_10
    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_38

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [I

    new-instance v1, Ljava/lang/String;

    const/4 p3, 0x0

    array-length p4, p2

    invoke-direct {v1, p2, p3, p4}, Ljava/lang/String;-><init>([III)V

    new-instance v6, Landroidx/emoji2/text/f$c;

    invoke-direct {v6, v1}, Landroidx/emoji2/text/f$c;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v2, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroidx/emoji2/text/f;->c(Ljava/lang/CharSequence;IIIZLandroidx/emoji2/text/f$b;)Ljava/lang/Object;

    goto :goto_14

    :cond_38
    :goto_38
    return-void
.end method

.method public static a(Landroid/text/Editable;Landroid/view/KeyEvent;Z)Z
    .registers 9

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getMetaState()I

    move-result p1

    invoke-static {p1}, Landroid/view/KeyEvent;->metaStateHasNoModifiers(I)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_c

    goto :goto_4b

    :cond_c
    invoke-static {p0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p1

    invoke-static {p0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    const/4 v2, -0x1

    if-eq p1, v2, :cond_4b

    if-eq v1, v2, :cond_4b

    if-eq p1, v1, :cond_1c

    goto :goto_4b

    :cond_1c
    const-class v2, Le1/e;

    invoke-interface {p0, p1, v1, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Le1/e;

    if-eqz v1, :cond_4b

    array-length v2, v1

    if-lez v2, :cond_4b

    array-length v2, v1

    const/4 v3, 0x0

    :goto_2b
    if-ge v3, v2, :cond_4b

    aget-object v4, v1, v3

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v5

    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v4

    if-eqz p2, :cond_3b

    if-eq v5, p1, :cond_43

    :cond_3b
    if-nez p2, :cond_3f

    if-eq v4, p1, :cond_43

    :cond_3f
    if-le p1, v5, :cond_48

    if-ge p1, v4, :cond_48

    :cond_43
    invoke-interface {p0, v5, v4}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    const/4 p0, 0x1

    return p0

    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    :cond_4b
    :goto_4b
    return v0
.end method


# virtual methods
.method public final b(Ljava/lang/CharSequence;IILe1/h;)Z
    .registers 14

    iget v0, p4, Le1/h;->c:I

    and-int/lit8 v0, v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_10e

    iget-object v0, p0, Landroidx/emoji2/text/f;->c:Landroidx/emoji2/text/d$e;

    invoke-virtual {p4}, Le1/h;->b()Lf1/a;

    move-result-object v4

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lf1/c;->a(I)I

    move-result v5

    if-eqz v5, :cond_21

    iget-object v6, v4, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iget v4, v4, Lf1/c;->a:I

    add-int/2addr v5, v4

    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v4

    goto :goto_22

    :cond_21
    const/4 v4, 0x0

    :goto_22
    check-cast v0, Landroidx/emoji2/text/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-ge v5, v6, :cond_32

    if-le v4, v5, :cond_32

    :goto_2f
    const/4 p1, 0x0

    goto/16 :goto_101

    :cond_32
    sget-object v4, Landroidx/emoji2/text/b;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v4}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_42

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_42
    invoke-virtual {v4}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    :goto_4b
    if-ge p2, p3, :cond_57

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_4b

    :cond_57
    iget-object p1, v0, Landroidx/emoji2/text/b;->a:Landroid/text/TextPaint;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object p3, Ll0/c;->a:Ljava/lang/ThreadLocal;

    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p3, v6, :cond_69

    invoke-static {p1, p2}, Ll0/c$a;->a(Landroid/text/TextPaint;Ljava/lang/String;)Z

    move-result p1

    goto/16 :goto_101

    :cond_69
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-ne p3, v2, :cond_7a

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_7a

    goto :goto_c0

    :cond_7a
    const-string v0, "\udb3f\udffd"

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    const-string v5, "m"

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    const/4 v7, 0x0

    cmpl-float v8, v6, v7

    if-nez v8, :cond_90

    goto :goto_ba

    :cond_90
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {p2, v3, v8}, Ljava/lang/String;->codePointCount(II)I

    move-result v8

    if-le v8, v2, :cond_bc

    const/high16 v8, 0x40000000    # 2.0f

    mul-float v5, v5, v8

    cmpl-float v5, v6, v5

    if-lez v5, :cond_a3

    goto :goto_ba

    :cond_a3
    const/4 v5, 0x0

    :goto_a4
    if-ge v5, p3, :cond_b6

    invoke-virtual {p2, v5}, Ljava/lang/String;->codePointAt(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    add-int/2addr v8, v5

    invoke-virtual {p1, p2, v5, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v5

    add-float/2addr v7, v5

    move v5, v8

    goto :goto_a4

    :cond_b6
    cmpl-float v5, v6, v7

    if-ltz v5, :cond_bc

    :goto_ba
    goto/16 :goto_2f

    :cond_bc
    cmpl-float v4, v6, v4

    if-eqz v4, :cond_c2

    :goto_c0
    const/4 p1, 0x1

    goto :goto_101

    :cond_c2
    sget-object v4, Ll0/c;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v4}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ls0/c;

    if-nez v5, :cond_df

    new-instance v5, Ls0/c;

    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    invoke-direct {v5, v6, v7}, Ls0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_ed

    :cond_df
    iget-object v4, v5, Ls0/c;->a:Ljava/lang/Object;

    check-cast v4, Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->setEmpty()V

    iget-object v4, v5, Ls0/c;->b:Ljava/lang/Object;

    check-cast v4, Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->setEmpty()V

    :goto_ed
    iget-object v4, v5, Ls0/c;->b:Ljava/lang/Object;

    iget-object v5, v5, Ls0/c;->a:Ljava/lang/Object;

    check-cast v5, Landroid/graphics/Rect;

    invoke-virtual {p1, v0, v3, v1, v5}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    move-object v0, v4

    check-cast v0, Landroid/graphics/Rect;

    invoke-virtual {p1, p2, v3, p3, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {v5, v4}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v2

    :goto_101
    iget p2, p4, Le1/h;->c:I

    and-int/lit8 p2, p2, 0x4

    if-eqz p1, :cond_10a

    or-int/lit8 p1, p2, 0x2

    goto :goto_10c

    :cond_10a
    or-int/lit8 p1, p2, 0x1

    :goto_10c
    iput p1, p4, Le1/h;->c:I

    :cond_10e
    iget p1, p4, Le1/h;->c:I

    and-int/lit8 p1, p1, 0x3

    if-ne p1, v1, :cond_115

    return v2

    :cond_115
    return v3
.end method

.method public final c(Ljava/lang/CharSequence;IIIZLandroidx/emoji2/text/f$b;)Ljava/lang/Object;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/CharSequence;",
            "IIIZ",
            "Landroidx/emoji2/text/f$b<",
            "TT;>;)TT;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p6

    new-instance v5, Landroidx/emoji2/text/f$d;

    iget-object v6, v0, Landroidx/emoji2/text/f;->b:Landroidx/emoji2/text/h;

    iget-object v6, v6, Landroidx/emoji2/text/h;->c:Landroidx/emoji2/text/h$a;

    invoke-direct {v5, v6}, Landroidx/emoji2/text/f$d;-><init>(Landroidx/emoji2/text/h$a;)V

    invoke-static/range {p1 .. p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    move/from16 v7, p2

    move v9, v6

    const/4 v10, 0x0

    const/4 v11, 0x1

    move v6, v7

    :goto_1f
    const/4 v12, 0x2

    if-ge v6, v2, :cond_ca

    if-ge v10, v3, :cond_ca

    if-eqz v11, :cond_ca

    iget-object v13, v5, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    iget-object v13, v13, Landroidx/emoji2/text/h$a;->a:Landroid/util/SparseArray;

    if-nez v13, :cond_2e

    const/4 v13, 0x0

    goto :goto_34

    :cond_2e
    invoke-virtual {v13, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/emoji2/text/h$a;

    :goto_34
    iget v14, v5, Landroidx/emoji2/text/f$d;->a:I

    const/4 v15, 0x3

    if-eq v14, v12, :cond_48

    if-nez v13, :cond_40

    invoke-virtual {v5}, Landroidx/emoji2/text/f$d;->a()V

    :goto_3e
    const/4 v13, 0x1

    goto :goto_88

    :cond_40
    iput v12, v5, Landroidx/emoji2/text/f$d;->a:I

    iput-object v13, v5, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    iput v8, v5, Landroidx/emoji2/text/f$d;->f:I

    :goto_46
    const/4 v13, 0x2

    goto :goto_88

    :cond_48
    if-eqz v13, :cond_52

    iput-object v13, v5, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    iget v13, v5, Landroidx/emoji2/text/f$d;->f:I

    add-int/2addr v13, v8

    iput v13, v5, Landroidx/emoji2/text/f$d;->f:I

    goto :goto_46

    :cond_52
    const v13, 0xfe0e

    if-ne v9, v13, :cond_5b

    invoke-virtual {v5}, Landroidx/emoji2/text/f$d;->a()V

    goto :goto_3e

    :cond_5b
    const v13, 0xfe0f

    if-ne v9, v13, :cond_61

    goto :goto_46

    :cond_61
    iget-object v13, v5, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    iget-object v14, v13, Landroidx/emoji2/text/h$a;->b:Le1/h;

    if-eqz v14, :cond_84

    iget v14, v5, Landroidx/emoji2/text/f$d;->f:I

    if-ne v14, v8, :cond_7e

    invoke-virtual {v5}, Landroidx/emoji2/text/f$d;->b()Z

    move-result v13

    if-eqz v13, :cond_7a

    iget-object v13, v5, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    iput-object v13, v5, Landroidx/emoji2/text/f$d;->d:Landroidx/emoji2/text/h$a;

    invoke-virtual {v5}, Landroidx/emoji2/text/f$d;->a()V

    :goto_78
    const/4 v13, 0x3

    goto :goto_88

    :cond_7a
    invoke-virtual {v5}, Landroidx/emoji2/text/f$d;->a()V

    goto :goto_3e

    :cond_7e
    iput-object v13, v5, Landroidx/emoji2/text/f$d;->d:Landroidx/emoji2/text/h$a;

    invoke-virtual {v5}, Landroidx/emoji2/text/f$d;->a()V

    goto :goto_78

    :cond_84
    invoke-virtual {v5}, Landroidx/emoji2/text/f$d;->a()V

    goto :goto_3e

    :goto_88
    iput v9, v5, Landroidx/emoji2/text/f$d;->e:I

    if-eq v13, v8, :cond_b9

    if-eq v13, v12, :cond_aa

    if-eq v13, v15, :cond_91

    goto :goto_1f

    :cond_91
    if-nez p5, :cond_9d

    iget-object v12, v5, Landroidx/emoji2/text/f$d;->d:Landroidx/emoji2/text/h$a;

    iget-object v12, v12, Landroidx/emoji2/text/h$a;->b:Le1/h;

    invoke-virtual {v0, v1, v7, v6, v12}, Landroidx/emoji2/text/f;->b(Ljava/lang/CharSequence;IILe1/h;)Z

    move-result v12

    if-nez v12, :cond_a7

    :cond_9d
    iget-object v11, v5, Landroidx/emoji2/text/f$d;->d:Landroidx/emoji2/text/h$a;

    iget-object v11, v11, Landroidx/emoji2/text/h$a;->b:Le1/h;

    invoke-interface {v4, v1, v7, v6, v11}, Landroidx/emoji2/text/f$b;->a(Ljava/lang/CharSequence;IILe1/h;)Z

    move-result v11

    add-int/lit8 v10, v10, 0x1

    :cond_a7
    :goto_a7
    move v7, v6

    goto/16 :goto_1f

    :cond_aa
    invoke-static {v9}, Ljava/lang/Character;->charCount(I)I

    move-result v12

    add-int/2addr v12, v6

    if-ge v12, v2, :cond_b6

    invoke-static {v1, v12}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v6

    move v9, v6

    :cond_b6
    move v6, v12

    goto/16 :goto_1f

    :cond_b9
    invoke-static {v1, v7}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v6, v7

    if-ge v6, v2, :cond_a7

    invoke-static {v1, v6}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v7

    move v9, v7

    goto :goto_a7

    :cond_ca
    iget v2, v5, Landroidx/emoji2/text/f$d;->a:I

    if-ne v2, v12, :cond_f5

    iget-object v2, v5, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    iget-object v2, v2, Landroidx/emoji2/text/h$a;->b:Le1/h;

    if-eqz v2, :cond_f5

    iget v2, v5, Landroidx/emoji2/text/f$d;->f:I

    if-gt v2, v8, :cond_de

    invoke-virtual {v5}, Landroidx/emoji2/text/f$d;->b()Z

    move-result v2

    if-eqz v2, :cond_f5

    :cond_de
    if-ge v10, v3, :cond_f5

    if-eqz v11, :cond_f5

    if-nez p5, :cond_ee

    iget-object v2, v5, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    iget-object v2, v2, Landroidx/emoji2/text/h$a;->b:Le1/h;

    invoke-virtual {v0, v1, v7, v6, v2}, Landroidx/emoji2/text/f;->b(Ljava/lang/CharSequence;IILe1/h;)Z

    move-result v2

    if-nez v2, :cond_f5

    :cond_ee
    iget-object v2, v5, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    iget-object v2, v2, Landroidx/emoji2/text/h$a;->b:Le1/h;

    invoke-interface {v4, v1, v7, v6, v2}, Landroidx/emoji2/text/f$b;->a(Ljava/lang/CharSequence;IILe1/h;)Z

    :cond_f5
    invoke-interface {v4}, Landroidx/emoji2/text/f$b;->getResult()Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

###### Class androidx.emoji2.text.f.a (androidx.emoji2.text.f$a)
.class public final Landroidx/emoji2/text/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/emoji2/text/f$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/emoji2/text/f$b<",
        "Le1/j;",
        ">;"
    }
.end annotation


# instance fields
.field public a:Le1/j;

.field public final b:Landroidx/emoji2/text/d$j;


# direct methods
.method public constructor <init>(Le1/j;Landroidx/emoji2/text/d$j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/emoji2/text/f$a;->a:Le1/j;

    iput-object p2, p0, Landroidx/emoji2/text/f$a;->b:Landroidx/emoji2/text/d$j;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/CharSequence;IILe1/h;)Z
    .registers 8

    iget v0, p4, Le1/h;->c:I

    and-int/lit8 v0, v0, 0x4

    const/4 v1, 0x1

    if-lez v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Landroidx/emoji2/text/f$a;->a:Le1/j;

    if-nez v0, :cond_20

    new-instance v0, Le1/j;

    instance-of v2, p1, Landroid/text/Spannable;

    if-eqz v2, :cond_15

    check-cast p1, Landroid/text/Spannable;

    goto :goto_1b

    :cond_15
    new-instance v2, Landroid/text/SpannableString;

    invoke-direct {v2, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    move-object p1, v2

    :goto_1b
    invoke-direct {v0, p1}, Le1/j;-><init>(Landroid/text/Spannable;)V

    iput-object v0, p0, Landroidx/emoji2/text/f$a;->a:Le1/j;

    :cond_20
    iget-object p1, p0, Landroidx/emoji2/text/f$a;->b:Landroidx/emoji2/text/d$j;

    check-cast p1, Landroidx/emoji2/text/d$d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Le1/i;

    invoke-direct {p1, p4}, Le1/e;-><init>(Le1/h;)V

    iget-object p4, p0, Landroidx/emoji2/text/f$a;->a:Le1/j;

    const/16 v0, 0x21

    invoke-virtual {p4, p1, p2, p3, v0}, Le1/j;->setSpan(Ljava/lang/Object;III)V

    return v1
.end method

.method public final getResult()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Landroidx/emoji2/text/f$a;->a:Le1/j;

    return-object v0
.end method

###### Class androidx.emoji2.text.f.b (androidx.emoji2.text.f$b)
.class public interface abstract Landroidx/emoji2/text/f$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/CharSequence;IILe1/h;)Z
.end method

.method public abstract getResult()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

###### Class androidx.emoji2.text.f.c (androidx.emoji2.text.f$c)
.class public final Landroidx/emoji2/text/f$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/emoji2/text/f$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/emoji2/text/f$b<",
        "Landroidx/emoji2/text/f$c;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/emoji2/text/f$c;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/CharSequence;IILe1/h;)Z
    .registers 5

    invoke-interface {p1, p2, p3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    iget-object p2, p0, Landroidx/emoji2/text/f$c;->a:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_16

    iget p1, p4, Le1/h;->c:I

    and-int/lit8 p1, p1, 0x3

    or-int/lit8 p1, p1, 0x4

    iput p1, p4, Le1/h;->c:I

    const/4 p1, 0x0

    return p1

    :cond_16
    const/4 p1, 0x1

    return p1
.end method

.method public final getResult()Ljava/lang/Object;
    .registers 1

    return-object p0
.end method

###### Class androidx.emoji2.text.f.d (androidx.emoji2.text.f$d)
.class public final Landroidx/emoji2/text/f$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public a:I

.field public final b:Landroidx/emoji2/text/h$a;

.field public c:Landroidx/emoji2/text/h$a;

.field public d:Landroidx/emoji2/text/h$a;

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>(Landroidx/emoji2/text/h$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Landroidx/emoji2/text/f$d;->a:I

    iput-object p1, p0, Landroidx/emoji2/text/f$d;->b:Landroidx/emoji2/text/h$a;

    iput-object p1, p0, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    const/4 v0, 0x1

    iput v0, p0, Landroidx/emoji2/text/f$d;->a:I

    iget-object v0, p0, Landroidx/emoji2/text/f$d;->b:Landroidx/emoji2/text/h$a;

    iput-object v0, p0, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/emoji2/text/f$d;->f:I

    return-void
.end method

.method public final b()Z
    .registers 5

    iget-object v0, p0, Landroidx/emoji2/text/f$d;->c:Landroidx/emoji2/text/h$a;

    iget-object v0, v0, Landroidx/emoji2/text/h$a;->b:Le1/h;

    invoke-virtual {v0}, Le1/h;->b()Lf1/a;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lf1/c;->a(I)I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1c

    iget-object v3, v0, Lf1/c;->b:Ljava/nio/ByteBuffer;

    iget v0, v0, Lf1/c;->a:I

    add-int/2addr v1, v0

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-eqz v0, :cond_1c

    return v2

    :cond_1c
    iget v0, p0, Landroidx/emoji2/text/f$d;->e:I

    const v1, 0xfe0f

    if-ne v0, v1, :cond_24

    return v2

    :cond_24
    const/4 v0, 0x0

    return v0
.end method
