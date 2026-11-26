###### Class e2.f (e2.f)
.class public final Le2/f;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/animation/AnimatorSet;I)Landroid/animation/Animator;
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p5

    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v8

    const/4 v0, 0x0

    const/4 v10, 0x0

    :goto_8
    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x3

    const/4 v11, 0x0

    if-ne v1, v2, :cond_1a

    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    if-le v3, v8, :cond_17

    goto :goto_1a

    :cond_17
    const/4 v1, 0x0

    goto/16 :goto_398

    :cond_1a
    :goto_1a
    const/4 v3, 0x1

    if-eq v1, v3, :cond_17

    const/4 v4, 0x2

    if-eq v1, v4, :cond_21

    goto :goto_8

    :cond_21
    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v5, "objectAnimator"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_44

    new-instance v4, Landroid/animation/ObjectAnimator;

    invoke-direct {v4}, Landroid/animation/ObjectAnimator;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v5, p3

    move-object/from16 v3, p4

    invoke-static/range {v0 .. v5}, Le2/f;->d(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Landroid/animation/ObjectAnimator;Lorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ValueAnimator;

    :goto_3f
    move-object v0, v4

    :goto_40
    move/from16 v20, v8

    goto/16 :goto_36e

    :cond_44
    const-string v5, "animator"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5f

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v5, p3

    move-object/from16 v3, p4

    invoke-static/range {v0 .. v5}, Le2/f;->d(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Landroid/animation/ObjectAnimator;Lorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ValueAnimator;

    move-result-object v4

    move-object v6, v2

    move-object v12, v5

    move-object v5, v1

    goto :goto_3f

    :cond_5f
    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object/from16 v12, p3

    const-string v13, "set"

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-string v14, "http://schemas.android.com/apk/res/android"

    if-eqz v13, :cond_a2

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    sget-object v1, Le2/a;->h:[I

    move-object/from16 v3, p4

    invoke-static {v5, v6, v3, v1}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v13

    const-string v1, "ordering"

    invoke-interface {v12, v14, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_91

    invoke-virtual {v13, v11, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    move-object v2, v6

    move v6, v1

    move-object v4, v3

    move-object v3, v12

    move-object v1, v5

    :goto_8d
    move-object v5, v0

    move-object/from16 v0, p0

    goto :goto_97

    :cond_91
    move-object v2, v6

    const/4 v6, 0x0

    move-object v4, v3

    move-object v1, v5

    move-object v3, v12

    goto :goto_8d

    :goto_97
    invoke-static/range {v0 .. v6}, Le2/f;->a(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/animation/AnimatorSet;I)Landroid/animation/Animator;

    move-object v6, v2

    move-object v12, v3

    move-object v0, v5

    move-object v5, v1

    invoke-virtual {v13}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_40

    :cond_a2
    const-string v13, "propertyValuesHolder"

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_380

    invoke-static {v12}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v1

    const/4 v15, 0x0

    :goto_af
    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v9

    if-eq v9, v2, :cond_346

    if-eq v9, v3, :cond_346

    if-eq v9, v4, :cond_bd

    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto :goto_af

    :cond_bd
    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_326

    sget-object v9, Le2/a;->i:[I

    invoke-static {v5, v6, v1, v9}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v9

    const-string v11, "propertyName"

    invoke-static {v9, v12, v11, v2}, Lk0/j;->c(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    const-string v3, "valueType"

    invoke-interface {v12, v14, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v2, 0x4

    if-eqz v3, :cond_e1

    invoke-virtual {v9, v4, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    goto :goto_e2

    :cond_e1
    const/4 v3, 0x4

    :goto_e2
    move-object/from16 v18, v1

    move v1, v3

    const/4 v4, 0x0

    const/16 v17, 0x2

    :goto_e8
    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    move/from16 v20, v8

    const/4 v8, 0x3

    if-eq v2, v8, :cond_1ed

    const/4 v8, 0x1

    if-eq v2, v8, :cond_1ed

    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v8, "keyframe"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1df

    const-string v2, "value"

    sget-object v8, Le2/a;->j:[I

    move-object/from16 v22, v13

    const/4 v13, 0x4

    if-ne v1, v13, :cond_131

    invoke-static {v12}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v1

    invoke-static {v5, v6, v1, v8}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    invoke-static {v12, v2}, Lk0/j;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_119

    const/4 v13, 0x0

    goto :goto_120

    :cond_119
    const/4 v13, 0x0

    invoke-virtual {v1, v13}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v23

    move-object/from16 v13, v23

    :goto_120
    if-eqz v13, :cond_12c

    iget v13, v13, Landroid/util/TypedValue;->type:I

    invoke-static {v13}, Le2/f;->c(I)Z

    move-result v13

    if-eqz v13, :cond_12c

    const/4 v13, 0x3

    goto :goto_12d

    :cond_12c
    const/4 v13, 0x0

    :goto_12d
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    move v1, v13

    :cond_131
    invoke-static {v12}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v13

    invoke-static {v5, v6, v13, v8}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v8

    const-string v13, "fraction"

    invoke-static {v12, v13}, Lk0/j;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v13

    const/high16 v5, -0x40800000    # -1.0f

    if-nez v13, :cond_144

    goto :goto_149

    :cond_144
    const/4 v13, 0x3

    invoke-virtual {v8, v13, v5}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    :goto_149
    invoke-static {v12, v2}, Lk0/j;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_151

    const/4 v13, 0x0

    goto :goto_158

    :cond_151
    const/4 v13, 0x0

    invoke-virtual {v8, v13}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v23

    move-object/from16 v13, v23

    :goto_158
    if-eqz v13, :cond_15e

    const/16 v19, 0x1

    :goto_15c
    const/4 v6, 0x4

    goto :goto_161

    :cond_15e
    const/16 v19, 0x0

    goto :goto_15c

    :goto_161
    if-ne v1, v6, :cond_171

    if-eqz v19, :cond_16f

    iget v13, v13, Landroid/util/TypedValue;->type:I

    invoke-static {v13}, Le2/f;->c(I)Z

    move-result v13

    if-eqz v13, :cond_16f

    const/4 v13, 0x3

    goto :goto_172

    :cond_16f
    const/4 v13, 0x0

    goto :goto_172

    :cond_171
    move v13, v1

    :goto_172
    if-eqz v19, :cond_1a6

    if-eqz v13, :cond_193

    const/4 v6, 0x1

    if-eq v13, v6, :cond_17e

    const/4 v6, 0x3

    if-eq v13, v6, :cond_17e

    const/4 v2, 0x0

    goto :goto_1b1

    :cond_17e
    invoke-interface {v12, v14, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_18c

    const/4 v13, 0x0

    invoke-virtual {v8, v13, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v16

    move/from16 v2, v16

    goto :goto_18e

    :cond_18c
    const/4 v13, 0x0

    const/4 v2, 0x0

    :goto_18e
    invoke-static {v5, v2}, Landroid/animation/Keyframe;->ofInt(FI)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_1b1

    :cond_193
    const/4 v13, 0x0

    invoke-interface {v12, v14, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1a0

    const/4 v2, 0x0

    invoke-virtual {v8, v13, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v2

    goto :goto_1a1

    :cond_1a0
    const/4 v2, 0x0

    :goto_1a1
    invoke-static {v5, v2}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_1b1

    :cond_1a6
    if-nez v13, :cond_1ad

    invoke-static {v5}, Landroid/animation/Keyframe;->ofFloat(F)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_1b1

    :cond_1ad
    invoke-static {v5}, Landroid/animation/Keyframe;->ofInt(F)Landroid/animation/Keyframe;

    move-result-object v2

    :goto_1b1
    const-string v5, "interpolator"

    invoke-interface {v12, v14, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1c0

    const/4 v6, 0x1

    const/4 v13, 0x0

    invoke-virtual {v8, v6, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    goto :goto_1c1

    :cond_1c0
    const/4 v5, 0x0

    :goto_1c1
    move-object/from16 v6, p0

    if-lez v5, :cond_1cc

    invoke-static {v6, v5}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/animation/Keyframe;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_1cc
    invoke-virtual {v8}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v2, :cond_1db

    if-nez v4, :cond_1d8

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :cond_1d8
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1db
    invoke-interface {v12}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto :goto_1e3

    :cond_1df
    move-object/from16 v6, p0

    move-object/from16 v22, v13

    :goto_1e3
    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move/from16 v8, v20

    move-object/from16 v13, v22

    goto/16 :goto_e8

    :cond_1ed
    move-object/from16 v6, p0

    move-object/from16 v22, v13

    if-eqz v4, :cond_30c

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_30c

    const/4 v13, 0x0

    invoke-virtual {v4, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/animation/Keyframe;

    add-int/lit8 v8, v2, -0x1

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/animation/Keyframe;

    invoke-virtual {v8}, Landroid/animation/Keyframe;->getFraction()F

    move-result v13

    move/from16 v19, v2

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/high16 v12, 0x3f800000    # 1.0f

    cmpg-float v23, v13, v12

    if-gez v23, :cond_221

    const/16 v21, 0x0

    cmpg-float v13, v13, v21

    if-gez v13, :cond_224

    invoke-virtual {v8, v12}, Landroid/animation/Keyframe;->setFraction(F)V

    :cond_221
    const/high16 v23, 0x3f800000    # 1.0f

    goto :goto_24b

    :cond_224
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/high16 v23, 0x3f800000    # 1.0f

    invoke-virtual {v8}, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;

    move-result-object v12

    if-ne v12, v6, :cond_235

    invoke-static/range {v23 .. v23}, Landroid/animation/Keyframe;->ofFloat(F)Landroid/animation/Keyframe;

    move-result-object v8

    goto :goto_244

    :cond_235
    invoke-virtual {v8}, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;

    move-result-object v8

    if-ne v8, v2, :cond_240

    invoke-static/range {v23 .. v23}, Landroid/animation/Keyframe;->ofInt(F)Landroid/animation/Keyframe;

    move-result-object v8

    goto :goto_244

    :cond_240
    invoke-static/range {v23 .. v23}, Landroid/animation/Keyframe;->ofObject(F)Landroid/animation/Keyframe;

    move-result-object v8

    :goto_244
    invoke-virtual {v4, v13, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v8, v19, 0x1

    move/from16 v19, v8

    :goto_24b
    invoke-virtual {v5}, Landroid/animation/Keyframe;->getFraction()F

    move-result v8

    const/4 v12, 0x0

    cmpl-float v13, v8, v12

    if-eqz v13, :cond_27d

    cmpg-float v8, v8, v12

    if-gez v8, :cond_25c

    invoke-virtual {v5, v12}, Landroid/animation/Keyframe;->setFraction(F)V

    goto :goto_27d

    :cond_25c
    invoke-virtual {v5}, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;

    move-result-object v8

    if-ne v8, v6, :cond_268

    invoke-static {v12}, Landroid/animation/Keyframe;->ofFloat(F)Landroid/animation/Keyframe;

    move-result-object v2

    :goto_266
    const/4 v13, 0x0

    goto :goto_278

    :cond_268
    invoke-virtual {v5}, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;

    move-result-object v5

    if-ne v5, v2, :cond_273

    invoke-static {v12}, Landroid/animation/Keyframe;->ofInt(F)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_266

    :cond_273
    invoke-static {v12}, Landroid/animation/Keyframe;->ofObject(F)Landroid/animation/Keyframe;

    move-result-object v2

    goto :goto_266

    :goto_278
    invoke-virtual {v4, v13, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v19, v19, 0x1

    :cond_27d
    :goto_27d
    move/from16 v2, v19

    new-array v5, v2, [Landroid/animation/Keyframe;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    const/4 v13, 0x0

    :goto_285
    if-ge v13, v2, :cond_2ff

    aget-object v4, v5, v13

    invoke-virtual {v4}, Landroid/animation/Keyframe;->getFraction()F

    move-result v6

    const/4 v12, 0x0

    cmpg-float v6, v6, v12

    if-gez v6, :cond_297

    if-nez v13, :cond_29c

    invoke-virtual {v4, v12}, Landroid/animation/Keyframe;->setFraction(F)V

    :cond_297
    :goto_297
    move/from16 v24, v2

    const/16 v21, 0x0

    goto :goto_2f8

    :cond_29c
    add-int/lit8 v6, v2, -0x1

    if-ne v13, v6, :cond_2a6

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v4, v8}, Landroid/animation/Keyframe;->setFraction(F)V

    goto :goto_297

    :cond_2a6
    const/high16 v8, 0x3f800000    # 1.0f

    add-int/lit8 v4, v13, 0x1

    move v12, v13

    :goto_2ab
    if-ge v4, v6, :cond_2c2

    aget-object v19, v5, v4

    invoke-virtual/range {v19 .. v19}, Landroid/animation/Keyframe;->getFraction()F

    move-result v19

    const/16 v21, 0x0

    cmpl-float v19, v19, v21

    if-ltz v19, :cond_2ba

    goto :goto_2c4

    :cond_2ba
    add-int/lit8 v12, v4, 0x1

    move/from16 v25, v12

    move v12, v4

    move/from16 v4, v25

    goto :goto_2ab

    :cond_2c2
    const/16 v21, 0x0

    :goto_2c4
    add-int/lit8 v4, v12, 0x1

    aget-object v4, v5, v4

    invoke-virtual {v4}, Landroid/animation/Keyframe;->getFraction()F

    move-result v4

    add-int/lit8 v6, v13, -0x1

    aget-object v6, v5, v6

    invoke-virtual {v6}, Landroid/animation/Keyframe;->getFraction()F

    move-result v6

    sub-float/2addr v4, v6

    sub-int v6, v12, v13

    add-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    div-float/2addr v4, v6

    move v6, v13

    :goto_2dc
    if-gt v6, v12, :cond_2f6

    aget-object v8, v5, v6

    add-int/lit8 v19, v6, -0x1

    aget-object v19, v5, v19

    invoke-virtual/range {v19 .. v19}, Landroid/animation/Keyframe;->getFraction()F

    move-result v19

    move/from16 v24, v2

    add-float v2, v19, v4

    invoke-virtual {v8, v2}, Landroid/animation/Keyframe;->setFraction(F)V

    add-int/lit8 v6, v6, 0x1

    move/from16 v2, v24

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_2dc

    :cond_2f6
    move/from16 v24, v2

    :goto_2f8
    add-int/lit8 v13, v13, 0x1

    move/from16 v2, v24

    const/high16 v23, 0x3f800000    # 1.0f

    goto :goto_285

    :cond_2ff
    invoke-static {v11, v5}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    const/4 v13, 0x3

    if-ne v1, v13, :cond_30e

    sget-object v1, Le2/g;->a:Le2/g;

    invoke-virtual {v2, v1}, Landroid/animation/PropertyValuesHolder;->setEvaluator(Landroid/animation/TypeEvaluator;)V

    goto :goto_30e

    :cond_30c
    const/4 v13, 0x3

    const/4 v2, 0x0

    :cond_30e
    :goto_30e
    const/4 v1, 0x0

    const/4 v6, 0x1

    if-nez v2, :cond_316

    invoke-static {v9, v3, v1, v6, v11}, Le2/f;->b(Landroid/content/res/TypedArray;IIILjava/lang/String;)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    :cond_316
    if-eqz v2, :cond_322

    if-nez v15, :cond_31f

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    :cond_31f
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_322
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_331

    :cond_326
    move-object/from16 v18, v1

    move/from16 v20, v8

    move-object/from16 v22, v13

    const/4 v1, 0x0

    const/4 v6, 0x1

    const/4 v13, 0x3

    const/16 v17, 0x2

    :goto_331
    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-object/from16 v12, p3

    move-object/from16 v1, v18

    move/from16 v8, v20

    move-object/from16 v13, v22

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v11, 0x0

    goto/16 :goto_af

    :cond_346
    move/from16 v20, v8

    const/4 v1, 0x0

    const/4 v6, 0x1

    if-eqz v15, :cond_360

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v3, v2, [Landroid/animation/PropertyValuesHolder;

    const/4 v11, 0x0

    :goto_353
    if-ge v11, v2, :cond_361

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/animation/PropertyValuesHolder;

    aput-object v1, v3, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_353

    :cond_360
    const/4 v3, 0x0

    :cond_361
    if-eqz v3, :cond_36d

    instance-of v1, v0, Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_36d

    move-object v1, v0

    check-cast v1, Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    :cond_36d
    const/4 v11, 0x1

    :goto_36e
    if-eqz v7, :cond_37c

    if-nez v11, :cond_37c

    if-nez v10, :cond_379

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    :cond_379
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_37c
    move/from16 v8, v20

    goto/16 :goto_8

    :cond_380
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown animator name: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p3 .. p3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_398
    if-eqz v7, :cond_3c0

    if-eqz v10, :cond_3c0

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Landroid/animation/Animator;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v11, 0x0

    :goto_3a7
    if-ge v1, v3, :cond_3b7

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v1, v1, 0x1

    check-cast v4, Landroid/animation/Animator;

    add-int/lit8 v5, v11, 0x1

    aput-object v4, v2, v11

    move v11, v5

    goto :goto_3a7

    :cond_3b7
    if-nez p6, :cond_3bd

    invoke-virtual {v7, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    return-object v0

    :cond_3bd
    invoke-virtual {v7, v2}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    :cond_3c0
    return-object v0
.end method

.method public static b(Landroid/content/res/TypedArray;IIILjava/lang/String;)Landroid/animation/PropertyValuesHolder;
    .registers 16

    invoke-virtual {p0, p2}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_a

    const/4 v3, 0x1

    goto :goto_b

    :cond_a
    const/4 v3, 0x0

    :goto_b
    if-eqz v3, :cond_10

    iget v0, v0, Landroid/util/TypedValue;->type:I

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0, p3}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v4

    if-eqz v4, :cond_19

    const/4 v5, 0x1

    goto :goto_1a

    :cond_19
    const/4 v5, 0x0

    :goto_1a
    if-eqz v5, :cond_1f

    iget v4, v4, Landroid/util/TypedValue;->type:I

    goto :goto_20

    :cond_1f
    const/4 v4, 0x0

    :goto_20
    const/4 v6, 0x4

    const/4 v7, 0x3

    if-ne p1, v6, :cond_37

    if-eqz v3, :cond_2c

    invoke-static {v0}, Le2/f;->c(I)Z

    move-result p1

    if-nez p1, :cond_34

    :cond_2c
    if-eqz v5, :cond_36

    invoke-static {v4}, Le2/f;->c(I)Z

    move-result p1

    if-eqz p1, :cond_36

    :cond_34
    const/4 p1, 0x3

    goto :goto_37

    :cond_36
    const/4 p1, 0x0

    :cond_37
    :goto_37
    if-nez p1, :cond_3b

    const/4 v6, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v6, 0x0

    :goto_3c
    const/4 v8, 0x2

    const/4 v9, 0x0

    if-ne p1, v8, :cond_96

    invoke-virtual {p0, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Ll0/d;->c(Ljava/lang/String;)[Ll0/d$a;

    move-result-object p2

    invoke-static {p0}, Ll0/d;->c(Ljava/lang/String;)[Ll0/d$a;

    move-result-object p3

    if-nez p2, :cond_54

    if-eqz p3, :cond_95

    :cond_54
    if-eqz p2, :cond_85

    new-instance v0, Le2/f$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    if-eqz p3, :cond_7c

    invoke-static {p2, p3}, Ll0/d;->a([Ll0/d$a;[Ll0/d$a;)Z

    move-result v3

    if-eqz v3, :cond_6e

    new-array p0, v8, [Ljava/lang/Object;

    aput-object p2, p0, v2

    aput-object p3, p0, v1

    invoke-static {p4, v0, p0}, Landroid/animation/PropertyValuesHolder;->ofObject(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    return-object p0

    :cond_6e
    new-instance p2, Landroid/view/InflateException;

    const-string p3, " Can\'t morph from "

    const-string p4, " to "

    invoke-static {p3, p1, p4, p0}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_7c
    new-array p0, v1, [Ljava/lang/Object;

    aput-object p2, p0, v2

    invoke-static {p4, v0, p0}, Landroid/animation/PropertyValuesHolder;->ofObject(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    return-object p0

    :cond_85
    if-eqz p3, :cond_95

    new-instance p0, Le2/f$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p3, p1, v2

    invoke-static {p4, p0, p1}, Landroid/animation/PropertyValuesHolder;->ofObject(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    return-object p0

    :cond_95
    return-object v9

    :cond_96
    if-ne p1, v7, :cond_9b

    sget-object p1, Le2/g;->a:Le2/g;

    goto :goto_9c

    :cond_9b
    move-object p1, v9

    :goto_9c
    const/4 v7, 0x5

    const/4 v10, 0x0

    if-eqz v6, :cond_e4

    if-eqz v3, :cond_d0

    if-ne v0, v7, :cond_a9

    invoke-virtual {p0, p2, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    goto :goto_ad

    :cond_a9
    invoke-virtual {p0, p2, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    :goto_ad
    if-eqz v5, :cond_c7

    if-ne v4, v7, :cond_b6

    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p0

    goto :goto_ba

    :cond_b6
    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p0

    :goto_ba
    new-array p3, v8, [F

    aput p2, p3, v2

    aput p0, p3, v1

    invoke-static {p4, p3}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    :goto_c4
    move-object v9, p0

    goto/16 :goto_149

    :cond_c7
    new-array p0, v1, [F

    aput p2, p0, v2

    invoke-static {p4, p0}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    goto :goto_c4

    :cond_d0
    if-ne v4, v7, :cond_d7

    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p0

    goto :goto_db

    :cond_d7
    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p0

    :goto_db
    new-array p2, v1, [F

    aput p0, p2, v2

    invoke-static {p4, p2}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p0

    goto :goto_c4

    :cond_e4
    if-eqz v3, :cond_128

    if-ne v0, v7, :cond_ee

    invoke-virtual {p0, p2, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    goto :goto_fd

    :cond_ee
    invoke-static {v0}, Le2/f;->c(I)Z

    move-result v0

    if-eqz v0, :cond_f9

    invoke-virtual {p0, p2, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    goto :goto_fd

    :cond_f9
    invoke-virtual {p0, p2, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    :goto_fd
    if-eqz v5, :cond_11f

    if-ne v4, v7, :cond_107

    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p0

    float-to-int p0, p0

    goto :goto_116

    :cond_107
    invoke-static {v4}, Le2/f;->c(I)Z

    move-result v0

    if-eqz v0, :cond_112

    invoke-virtual {p0, p3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p0

    goto :goto_116

    :cond_112
    invoke-virtual {p0, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p0

    :goto_116
    filled-new-array {p2, p0}, [I

    move-result-object p0

    invoke-static {p4, p0}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    goto :goto_149

    :cond_11f
    filled-new-array {p2}, [I

    move-result-object p0

    invoke-static {p4, p0}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    goto :goto_149

    :cond_128
    if-eqz v5, :cond_149

    if-ne v4, v7, :cond_132

    invoke-virtual {p0, p3, v10}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p0

    float-to-int p0, p0

    goto :goto_141

    :cond_132
    invoke-static {v4}, Le2/f;->c(I)Z

    move-result p2

    if-eqz p2, :cond_13d

    invoke-virtual {p0, p3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p0

    goto :goto_141

    :cond_13d
    invoke-virtual {p0, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p0

    :goto_141
    filled-new-array {p0}, [I

    move-result-object p0

    invoke-static {p4, p0}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    :cond_149
    :goto_149
    if-eqz v9, :cond_150

    if-eqz p1, :cond_150

    invoke-virtual {v9, p1}, Landroid/animation/PropertyValuesHolder;->setEvaluator(Landroid/animation/TypeEvaluator;)V

    :cond_150
    return-object v9
.end method

.method public static c(I)Z
    .registers 2

    const/16 v0, 0x1c

    if-lt p0, v0, :cond_a

    const/16 v0, 0x1f

    if-gt p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static d(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Landroid/animation/ObjectAnimator;Lorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ValueAnimator;
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/res/Resources$NotFoundException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    sget-object v4, Le2/a;->g:[I

    invoke-static {v0, v1, v2, v4}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v4

    sget-object v5, Le2/a;->k:[I

    invoke-static {v0, v1, v2, v5}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    if-nez p4, :cond_1c

    new-instance v1, Landroid/animation/ValueAnimator;

    invoke-direct {v1}, Landroid/animation/ValueAnimator;-><init>()V

    goto :goto_1e

    :cond_1c
    move-object/from16 v1, p4

    :goto_1e
    const-string v2, "duration"

    invoke-static {v3, v2}, Lk0/j;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v2

    const/4 v5, 0x1

    const/16 v6, 0x12c

    if-nez v2, :cond_2a

    goto :goto_2e

    :cond_2a
    invoke-virtual {v4, v5, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    :goto_2e
    int-to-long v6, v6

    const-string v2, "startOffset"

    const-string v8, "http://schemas.android.com/apk/res/android"

    invoke-interface {v3, v8, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v2, :cond_40

    invoke-virtual {v4, v9, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    goto :goto_41

    :cond_40
    const/4 v2, 0x0

    :goto_41
    int-to-long v11, v2

    const-string v2, "valueType"

    invoke-interface {v3, v8, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v13, 0x4

    if-eqz v2, :cond_51

    const/4 v2, 0x7

    invoke-virtual {v4, v2, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    goto :goto_52

    :cond_51
    const/4 v2, 0x4

    :goto_52
    const-string v14, "valueFrom"

    invoke-interface {v3, v8, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x3

    if-eqz v14, :cond_ab

    const-string v14, "valueTo"

    invoke-interface {v3, v8, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_ab

    const/4 v14, 0x6

    const/4 v9, 0x5

    if-ne v2, v13, :cond_9c

    invoke-virtual {v4, v9}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v2

    if-eqz v2, :cond_70

    const/16 v16, 0x1

    goto :goto_72

    :cond_70
    const/16 v16, 0x0

    :goto_72
    if-eqz v16, :cond_77

    iget v2, v2, Landroid/util/TypedValue;->type:I

    goto :goto_78

    :cond_77
    const/4 v2, 0x0

    :goto_78
    invoke-virtual {v4, v14}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v13

    if-eqz v13, :cond_81

    const/16 v17, 0x1

    goto :goto_83

    :cond_81
    const/16 v17, 0x0

    :goto_83
    if-eqz v17, :cond_88

    iget v13, v13, Landroid/util/TypedValue;->type:I

    goto :goto_89

    :cond_88
    const/4 v13, 0x0

    :goto_89
    if-eqz v16, :cond_91

    invoke-static {v2}, Le2/f;->c(I)Z

    move-result v2

    if-nez v2, :cond_99

    :cond_91
    if-eqz v17, :cond_9b

    invoke-static {v13}, Le2/f;->c(I)Z

    move-result v2

    if-eqz v2, :cond_9b

    :cond_99
    const/4 v2, 0x3

    goto :goto_9c

    :cond_9b
    const/4 v2, 0x0

    :cond_9c
    :goto_9c
    const-string v13, ""

    invoke-static {v4, v2, v9, v14, v13}, Le2/f;->b(Landroid/content/res/TypedArray;IIILjava/lang/String;)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    if-eqz v9, :cond_ab

    new-array v13, v5, [Landroid/animation/PropertyValuesHolder;

    aput-object v9, v13, v10

    invoke-virtual {v1, v13}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    :cond_ab
    invoke-virtual {v1, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v11, v12}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-string v6, "repeatCount"

    invoke-interface {v3, v8, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_be

    invoke-virtual {v4, v15, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    goto :goto_bf

    :cond_be
    const/4 v6, 0x0

    :goto_bf
    invoke-virtual {v1, v6}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    const-string v6, "repeatMode"

    invoke-interface {v3, v8, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_d0

    const/4 v6, 0x4

    invoke-virtual {v4, v6, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v7

    goto :goto_d1

    :cond_d0
    const/4 v7, 0x1

    :goto_d1
    invoke-virtual {v1, v7}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    if-eqz v0, :cond_1e5

    move-object v6, v1

    check-cast v6, Landroid/animation/ObjectAnimator;

    const-string v7, "pathData"

    invoke-static {v0, v3, v7, v5}, Lk0/j;->c(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_1d6

    const-string v9, "propertyXName"

    const/4 v11, 0x2

    invoke-static {v0, v3, v9, v11}, Lk0/j;->c(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    const-string v12, "propertyYName"

    invoke-static {v0, v3, v12, v15}, Lk0/j;->c(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    if-eq v2, v11, :cond_f1

    const/4 v11, 0x4

    :cond_f1
    if-nez v9, :cond_111

    if-eqz v12, :cond_f6

    goto :goto_111

    :cond_f6
    new-instance v1, Landroid/view/InflateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " propertyXName or propertyYName is needed for PathData"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_111
    :goto_111
    invoke-static {v7}, Ll0/d;->d(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v2

    new-instance v7, Landroid/graphics/PathMeasure;

    invoke-direct {v7, v2, v10}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v13, 0x0

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v14, 0x0

    :goto_128
    invoke-virtual {v7}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v15

    add-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Landroid/graphics/PathMeasure;->nextContour()Z

    move-result v15

    if-nez v15, :cond_1d1

    new-instance v7, Landroid/graphics/PathMeasure;

    invoke-direct {v7, v2, v10}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    const/high16 v2, 0x3f000000    # 0.5f

    div-float v2, v14, v2

    float-to-int v2, v2

    add-int/2addr v2, v5

    const/16 v15, 0x64

    invoke-static {v15, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    new-array v15, v2, [F

    new-array v13, v2, [F

    const/16 p3, 0x0

    const/16 p4, 0x1

    const/4 v10, 0x2

    new-array v5, v10, [F

    add-int/lit8 v10, v2, -0x1

    int-to-float v10, v10

    div-float/2addr v14, v10

    move-object/from16 v17, v1

    move/from16 v16, v14

    const/16 p2, 0x0

    const/4 v10, 0x0

    const/4 v14, 0x0

    :goto_162
    const/4 v1, 0x0

    if-ge v10, v2, :cond_1a1

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Float;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Float;->floatValue()F

    move-result v18

    move/from16 v19, v2

    sub-float v2, p2, v18

    invoke-virtual {v7, v2, v5, v1}, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z

    aget v1, v5, p3

    aput v1, v15, v10

    aget v1, v5, p4

    aput v1, v13, v10

    add-float v1, p2, v16

    add-int/lit8 v2, v14, 0x1

    move/from16 p2, v1

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v2, v1, :cond_19c

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, p2, v1

    if-lez v1, :cond_19c

    invoke-virtual {v7}, Landroid/graphics/PathMeasure;->nextContour()Z

    move v14, v2

    :cond_19c
    add-int/lit8 v10, v10, 0x1

    move/from16 v2, v19

    goto :goto_162

    :cond_1a1
    if-eqz v9, :cond_1a8

    invoke-static {v9, v15}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    goto :goto_1a9

    :cond_1a8
    move-object v2, v1

    :goto_1a9
    if-eqz v12, :cond_1af

    invoke-static {v12, v13}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    :cond_1af
    if-nez v2, :cond_1bb

    const/4 v5, 0x1

    new-array v2, v5, [Landroid/animation/PropertyValuesHolder;

    aput-object v1, v2, p3

    invoke-virtual {v6, v2}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    :goto_1b9
    const/4 v2, 0x0

    goto :goto_1e8

    :cond_1bb
    const/4 v5, 0x1

    if-nez v1, :cond_1c6

    new-array v1, v5, [Landroid/animation/PropertyValuesHolder;

    aput-object v2, v1, p3

    invoke-virtual {v6, v1}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    goto :goto_1b9

    :cond_1c6
    const/4 v10, 0x2

    new-array v7, v10, [Landroid/animation/PropertyValuesHolder;

    aput-object v2, v7, p3

    aput-object v1, v7, v5

    invoke-virtual {v6, v7}, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V

    goto :goto_1b9

    :cond_1d1
    const/16 p3, 0x0

    const/4 v10, 0x0

    goto/16 :goto_128

    :cond_1d6
    move-object/from16 v17, v1

    const/16 p3, 0x0

    const-string v1, "propertyName"

    const/4 v2, 0x0

    invoke-static {v0, v3, v1, v2}, Lk0/j;->c(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/animation/ObjectAnimator;->setPropertyName(Ljava/lang/String;)V

    goto :goto_1e8

    :cond_1e5
    move-object/from16 v17, v1

    goto :goto_1b9

    :goto_1e8
    const-string v1, "interpolator"

    invoke-interface {v3, v8, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1f5

    invoke-virtual {v4, v2, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v10

    goto :goto_1f6

    :cond_1f5
    const/4 v10, 0x0

    :goto_1f6
    if-lez v10, :cond_204

    move-object/from16 v1, p0

    invoke-static {v1, v10}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object v1

    move-object/from16 v2, v17

    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_206

    :cond_204
    move-object/from16 v2, v17

    :goto_206
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v0, :cond_20e

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    :cond_20e
    return-object v2
.end method

###### Class e2.f.a (e2.f$a)
.class public final Le2/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/TypeEvaluator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/animation/TypeEvaluator<",
        "[",
        "Ll0/d$a;",
        ">;"
    }
.end annotation


# instance fields
.field public a:[Ll0/d$a;


# virtual methods
.method public final evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    check-cast p2, [Ll0/d$a;

    check-cast p3, [Ll0/d$a;

    invoke-static {p2, p3}, Ll0/d;->a([Ll0/d$a;[Ll0/d$a;)Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Le2/f$a;->a:[Ll0/d$a;

    invoke-static {v0, p2}, Ll0/d;->a([Ll0/d$a;[Ll0/d$a;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-static {p2}, Ll0/d;->e([Ll0/d$a;)[Ll0/d$a;

    move-result-object v0

    iput-object v0, p0, Le2/f$a;->a:[Ll0/d$a;

    :cond_18
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_1a
    array-length v2, p2

    if-ge v1, v2, :cond_4a

    iget-object v2, p0, Le2/f$a;->a:[Ll0/d$a;

    aget-object v2, v2, v1

    aget-object v3, p2, v1

    aget-object v4, p3, v1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-char v5, v3, Ll0/d$a;->a:C

    iput-char v5, v2, Ll0/d$a;->a:C

    const/4 v5, 0x0

    :goto_2d
    iget-object v6, v3, Ll0/d$a;->b:[F

    array-length v7, v6

    if-ge v5, v7, :cond_47

    iget-object v7, v2, Ll0/d$a;->b:[F

    aget v6, v6, v5

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v8, p1

    mul-float v8, v8, v6

    iget-object v6, v4, Ll0/d$a;->b:[F

    aget v6, v6, v5

    mul-float v6, v6, p1

    add-float/2addr v6, v8

    aput v6, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2d

    :cond_47
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_4a
    iget-object p1, p0, Le2/f$a;->a:[Ll0/d$a;

    return-object p1

    :cond_4d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Can\'t interpolate between two incompatible pathData"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
