###### Class e1.i (e1.i)
.class public final Le1/i;
.super Le1/e;


# instance fields
.field public e:Landroid/text/TextPaint;


# virtual methods
.method public final draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .registers 28
    .param p2    # Ljava/lang/CharSequence;
        .annotation build Landroid/annotation/SuppressLint;
            value = {
                "UnknownNullness"
            }
        .end annotation
    .end param

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p9

    instance-of v3, v1, Landroid/text/Spanned;

    const/4 v4, 0x0

    if-eqz v3, :cond_4a

    check-cast v1, Landroid/text/Spanned;

    const-class v3, Landroid/text/style/CharacterStyle;

    move/from16 v5, p3

    move/from16 v6, p4

    invoke-interface {v1, v5, v6, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/CharacterStyle;

    array-length v3, v1

    if-eqz v3, :cond_42

    array-length v3, v1

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v3, v6, :cond_26

    aget-object v3, v1, v5

    if-ne v3, v0, :cond_26

    goto :goto_42

    :cond_26
    iget-object v3, v0, Le1/i;->e:Landroid/text/TextPaint;

    if-nez v3, :cond_31

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3}, Landroid/text/TextPaint;-><init>()V

    iput-object v3, v0, Le1/i;->e:Landroid/text/TextPaint;

    :cond_31
    move-object v4, v3

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    :goto_35
    array-length v3, v1

    if-ge v5, v3, :cond_40

    aget-object v3, v1, v5

    invoke-virtual {v3, v4}, Landroid/text/style/CharacterStyle;->updateDrawState(Landroid/text/TextPaint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_35

    :cond_40
    :goto_40
    move-object v10, v4

    goto :goto_52

    :cond_42
    :goto_42
    instance-of v1, v2, Landroid/text/TextPaint;

    if-eqz v1, :cond_40

    move-object v4, v2

    check-cast v4, Landroid/text/TextPaint;

    goto :goto_40

    :cond_4a
    instance-of v1, v2, Landroid/text/TextPaint;

    if-eqz v1, :cond_40

    move-object v4, v2

    check-cast v4, Landroid/text/TextPaint;

    goto :goto_40

    :goto_52
    if-eqz v10, :cond_82

    iget v1, v10, Landroid/text/TextPaint;->bgColor:I

    if-eqz v1, :cond_82

    iget-short v1, v0, Le1/e;->c:S

    int-to-float v1, v1

    add-float v8, p5, v1

    move/from16 v1, p6

    int-to-float v7, v1

    move/from16 v1, p8

    int-to-float v9, v1

    invoke-virtual {v10}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    invoke-virtual {v10}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v3

    iget v4, v10, Landroid/text/TextPaint;->bgColor:I

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move-object/from16 v5, p1

    move/from16 v6, p5

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v10, v1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_82
    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move/from16 v1, p7

    int-to-float v1, v1

    if-eqz v10, :cond_8f

    goto :goto_90

    :cond_8f
    move-object v10, v2

    :goto_90
    iget-object v2, v0, Le1/e;->b:Le1/h;

    iget-object v3, v2, Le1/h;->b:Landroidx/emoji2/text/h;

    iget-object v4, v3, Landroidx/emoji2/text/h;->d:Landroid/graphics/Typeface;

    invoke-virtual {v10}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v10, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v2, v2, Le1/h;->a:I

    mul-int/lit8 v13, v2, 0x2

    iget-object v12, v3, Landroidx/emoji2/text/h;->b:[C

    const/4 v14, 0x2

    move-object/from16 v11, p1

    move/from16 v15, p5

    move/from16 v16, v1

    move-object/from16 v17, v10

    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    invoke-virtual {v10, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method
