###### Class z6.a (z6.a)
.class public final Lz6/a;
.super Lr6/b;


# instance fields
.field public final b:Ld7/x;

.field public final c:Z

.field public final d:I

.field public final e:I

.field public final f:Ljava/lang/String;

.field public final g:F

.field public final h:I


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    const-string v0, "Tx3gDecoder"

    invoke-direct {p0, v0}, Lr6/b;-><init>(Ljava/lang/String;)V

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Lz6/a;->b:Ld7/x;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const v1, 0x3f59999a    # 0.85f

    const-string v2, "sans-serif"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_aa

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    array-length v0, v0

    const/16 v5, 0x30

    if-eq v0, v5, :cond_2f

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    array-length v0, v0

    const/16 v5, 0x35

    if-ne v0, v5, :cond_aa

    :cond_2f
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    const/16 v0, 0x18

    aget-byte v5, p1, v0

    iput v5, p0, Lz6/a;->d:I

    const/16 v5, 0x1a

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v0, v5, 0x18

    const/16 v5, 0x1b

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v0, v5

    const/16 v5, 0x1c

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v0, v5

    const/16 v5, 0x1d

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v0, v5

    iput v0, p0, Lz6/a;->e:I

    array-length v0, p1

    const/16 v5, 0x2b

    sub-int/2addr v0, v5

    sget v6, Ld7/j0;->a:I

    new-instance v6, Ljava/lang/String;

    sget-object v7, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-direct {v6, p1, v5, v0, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v0, "Serif"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_75

    const-string v2, "serif"

    :cond_75
    iput-object v2, p0, Lz6/a;->f:Ljava/lang/String;

    const/16 v0, 0x19

    aget-byte v0, p1, v0

    mul-int/lit8 v0, v0, 0x14

    iput v0, p0, Lz6/a;->h:I

    aget-byte v2, p1, v3

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_86

    const/4 v3, 0x1

    :cond_86
    iput-boolean v3, p0, Lz6/a;->c:Z

    if-eqz v3, :cond_a7

    const/16 v1, 0xa

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    const/16 v2, 0xb

    aget-byte p1, p1, v2

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p1, v1

    int-to-float p1, p1

    int-to-float v0, v0

    div-float/2addr p1, v0

    const/4 v0, 0x0

    const v1, 0x3f733333    # 0.95f

    invoke-static {p1, v0, v1}, Ld7/j0;->j(FFF)F

    move-result p1

    iput p1, p0, Lz6/a;->g:F

    return-void

    :cond_a7
    iput v1, p0, Lz6/a;->g:F

    return-void

    :cond_aa
    iput v3, p0, Lz6/a;->d:I

    const/4 p1, -0x1

    iput p1, p0, Lz6/a;->e:I

    iput-object v2, p0, Lz6/a;->f:Ljava/lang/String;

    iput-boolean v3, p0, Lz6/a;->c:Z

    iput v1, p0, Lz6/a;->g:F

    iput p1, p0, Lz6/a;->h:I

    return-void
.end method

.method public static c(Landroid/text/SpannableStringBuilder;IIIII)V
    .registers 6

    if-eq p1, p2, :cond_13

    and-int/lit16 p2, p1, 0xff

    shl-int/lit8 p2, p2, 0x18

    ushr-int/lit8 p1, p1, 0x8

    or-int/2addr p1, p2

    new-instance p2, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p2, p1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    or-int/lit8 p1, p5, 0x21

    invoke-virtual {p0, p2, p3, p4, p1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_13
    return-void
.end method

.method public static d(Landroid/text/SpannableStringBuilder;IIIII)V
    .registers 11

    if-eq p1, p2, :cond_54

    or-int/lit8 p2, p5, 0x21

    and-int/lit8 p5, p1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p5, :cond_c

    const/4 p5, 0x1

    goto :goto_d

    :cond_c
    const/4 p5, 0x0

    :goto_d
    and-int/lit8 v2, p1, 0x2

    if-eqz v2, :cond_13

    const/4 v2, 0x1

    goto :goto_14

    :cond_13
    const/4 v2, 0x0

    :goto_14
    if-eqz p5, :cond_2b

    if-eqz v2, :cond_22

    new-instance v3, Landroid/text/style/StyleSpan;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0, v3, p3, p4, p2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_36

    :cond_22
    new-instance v3, Landroid/text/style/StyleSpan;

    invoke-direct {v3, v1}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0, v3, p3, p4, p2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_36

    :cond_2b
    if-eqz v2, :cond_36

    new-instance v3, Landroid/text/style/StyleSpan;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0, v3, p3, p4, p2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_36
    :goto_36
    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_3b

    goto :goto_3c

    :cond_3b
    const/4 v1, 0x0

    :goto_3c
    if-eqz v1, :cond_46

    new-instance p1, Landroid/text/style/UnderlineSpan;

    invoke-direct {p1}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {p0, p1, p3, p4, p2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_46
    if-nez v1, :cond_54

    if-nez p5, :cond_54

    if-nez v2, :cond_54

    new-instance p1, Landroid/text/style/StyleSpan;

    invoke-direct {p1, v0}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0, p1, p3, p4, p2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_54
    return-void
.end method


# virtual methods
.method public final b(IZ[B)Lr6/d;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lz6/a;->b:Ld7/x;

    move/from16 v2, p1

    move-object/from16 v3, p3

    invoke-virtual {v1, v2, v3}, Ld7/x;->y(I[B)V

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    const-string v3, "Unexpected subtitle format."

    const/4 v4, 0x2

    if-lt v2, v4, :cond_171

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v2

    const/16 v5, 0x8

    const/4 v6, 0x1

    if-nez v2, :cond_20

    const-string v2, ""

    goto :goto_4d

    :cond_20
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v7

    if-lt v7, v4, :cond_47

    iget-object v7, v1, Ld7/x;->a:[B

    iget v8, v1, Ld7/x;->b:I

    aget-byte v9, v7, v8

    and-int/lit16 v9, v9, 0xff

    shl-int/2addr v9, v5

    add-int/2addr v8, v6

    aget-byte v7, v7, v8

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v7, v9

    int-to-char v7, v7

    const v8, 0xfeff

    if-eq v7, v8, :cond_40

    const v8, 0xfffe

    if-ne v7, v8, :cond_47

    :cond_40
    sget-object v7, Lp9/c;->e:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2, v7}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v2

    goto :goto_4d

    :cond_47
    sget-object v7, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2, v7}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v2

    :goto_4d
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_56

    sget-object v1, Lz6/b;->b:Lz6/b;

    return-object v1

    :cond_56
    new-instance v7, Landroid/text/SpannableStringBuilder;

    invoke-direct {v7, v2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v7}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v11

    const/high16 v12, 0xff0000

    iget v8, v0, Lz6/a;->d:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lz6/a;->d(Landroid/text/SpannableStringBuilder;IIIII)V

    invoke-virtual {v7}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v11

    iget v8, v0, Lz6/a;->e:I

    const/4 v9, -0x1

    invoke-static/range {v7 .. v12}, Lz6/a;->c(Landroid/text/SpannableStringBuilder;IIIII)V

    invoke-virtual {v7}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const-string v8, "sans-serif"

    const/4 v13, 0x0

    iget-object v9, v0, Lz6/a;->f:Ljava/lang/String;

    if-eq v9, v8, :cond_88

    new-instance v8, Landroid/text/style/TypefaceSpan;

    invoke-direct {v8, v9}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    const v9, 0xff0021

    invoke-virtual {v7, v8, v13, v2, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_88
    iget v2, v0, Lz6/a;->g:F

    :goto_8a
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v8

    if-lt v8, v5, :cond_159

    iget v14, v1, Ld7/x;->b:I

    invoke-virtual {v1}, Ld7/x;->d()I

    move-result v15

    invoke-virtual {v1}, Ld7/x;->d()I

    move-result v8

    const v9, 0x7374796c

    if-ne v8, v9, :cond_126

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v8

    if-lt v8, v4, :cond_120

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v8

    const/4 v9, 0x0

    :goto_aa
    if-ge v9, v8, :cond_14f

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v10

    const/16 v11, 0xc

    if-lt v10, v11, :cond_11a

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v10

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v11

    invoke-virtual {v1, v4}, Ld7/x;->B(I)V

    move v12, v8

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v8

    invoke-virtual {v1, v6}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->d()I

    move-result v16

    invoke-virtual {v7}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    const-string v6, ")."

    const-string v13, "Tx3gDecoder"

    if-le v11, v5, :cond_f2

    const-string v5, "Truncating styl end ("

    const-string v4, ") to cueText.length() ("

    invoke-static {v11, v5, v4}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v7}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v11

    :cond_f2
    if-lt v10, v11, :cond_102

    const-string v4, "Ignoring styl with start ("

    const-string v5, ") >= end ("

    invoke-static {v4, v10, v5, v11, v6}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    move v13, v9

    move v4, v12

    goto :goto_111

    :cond_102
    move v13, v9

    iget v9, v0, Lz6/a;->d:I

    move v4, v12

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lz6/a;->d(Landroid/text/SpannableStringBuilder;IIIII)V

    iget v9, v0, Lz6/a;->e:I

    move/from16 v8, v16

    invoke-static/range {v7 .. v12}, Lz6/a;->c(Landroid/text/SpannableStringBuilder;IIIII)V

    :goto_111
    add-int/lit8 v9, v13, 0x1

    move v8, v4

    const/4 v4, 0x2

    const/16 v5, 0x8

    const/4 v6, 0x1

    const/4 v13, 0x0

    goto :goto_aa

    :cond_11a
    new-instance v1, Lr6/f;

    invoke-direct {v1, v3}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_120
    new-instance v1, Lr6/f;

    invoke-direct {v1, v3}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_126
    const v4, 0x74626f78

    if-ne v8, v4, :cond_14e

    iget-boolean v4, v0, Lz6/a;->c:Z

    if-eqz v4, :cond_14e

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    const/4 v4, 0x2

    if-lt v2, v4, :cond_148

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v2

    int-to-float v2, v2

    iget v5, v0, Lz6/a;->h:I

    int-to-float v5, v5

    div-float/2addr v2, v5

    const/4 v5, 0x0

    const v6, 0x3f733333    # 0.95f

    invoke-static {v2, v5, v6}, Ld7/j0;->j(FFF)F

    move-result v2

    goto :goto_14f

    :cond_148
    new-instance v1, Lr6/f;

    invoke-direct {v1, v3}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_14e
    const/4 v4, 0x2

    :cond_14f
    :goto_14f
    add-int/2addr v14, v15

    invoke-virtual {v1, v14}, Ld7/x;->A(I)V

    const/16 v5, 0x8

    const/4 v6, 0x1

    const/4 v13, 0x0

    goto/16 :goto_8a

    :cond_159
    new-instance v1, Lz6/b;

    new-instance v3, Lr6/a$a;

    invoke-direct {v3}, Lr6/a$a;-><init>()V

    iput-object v7, v3, Lr6/a$a;->a:Ljava/lang/CharSequence;

    iput v2, v3, Lr6/a$a;->e:F

    const/4 v2, 0x0

    iput v2, v3, Lr6/a$a;->f:I

    iput v2, v3, Lr6/a$a;->g:I

    invoke-virtual {v3}, Lr6/a$a;->a()Lr6/a;

    move-result-object v2

    invoke-direct {v1, v2}, Lz6/b;-><init>(Lr6/a;)V

    return-object v1

    :cond_171
    new-instance v1, Lr6/f;

    invoke-direct {v1, v3}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw v1
.end method
