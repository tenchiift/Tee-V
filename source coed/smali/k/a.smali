###### Class k.a (k.a)
.class public final Lk/a;
.super Lk/d;

# interfaces
.implements Lm0/c;


# instance fields
.field public p:Lk/a$b;

.field public q:Lk/a$f;

.field public r:I

.field public s:I

.field public t:Z


# direct methods
.method public constructor <init>(Lk/a$b;Landroid/content/res/Resources;)V
    .registers 4

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/16 v0, 0xff

    iput v0, p0, Lk/b;->e:I

    const/4 v0, -0x1

    iput v0, p0, Lk/b;->g:I

    iput v0, p0, Lk/a;->r:I

    iput v0, p0, Lk/a;->s:I

    new-instance v0, Lk/a$b;

    invoke-direct {v0, p1, p0, p2}, Lk/a$b;-><init>(Lk/a$b;Lk/a;Landroid/content/res/Resources;)V

    invoke-virtual {p0, v0}, Lk/a;->e(Lk/b$c;)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lk/a;->onStateChange([I)Z

    invoke-virtual {p0}, Lk/a;->jumpToCurrentState()V

    return-void
.end method

.method public static f(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Lk/a;
    .registers 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "animated-selector"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_274

    new-instance v5, Lk/a;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v6}, Lk/a;-><init>(Lk/a$b;Landroid/content/res/Resources;)V

    sget-object v6, Ll/b;->a:[I

    invoke-static {v1, v4, v3, v6}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v6, v7, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    invoke-virtual {v5, v8, v7}, Lk/a;->setVisible(ZZ)Z

    iget-object v8, v5, Lk/a;->p:Lk/a$b;

    iget v9, v8, Lk/b$c;->d:I

    invoke-static {v6}, Ll/a;->b(Landroid/content/res/TypedArray;)I

    move-result v10

    or-int/2addr v9, v10

    iput v9, v8, Lk/b$c;->d:I

    iget-boolean v9, v8, Lk/b$c;->i:Z

    const/4 v10, 0x2

    invoke-virtual {v6, v10, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    iput-boolean v9, v8, Lk/b$c;->i:Z

    iget-boolean v9, v8, Lk/b$c;->l:Z

    const/4 v11, 0x3

    invoke-virtual {v6, v11, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v9

    iput-boolean v9, v8, Lk/b$c;->l:Z

    iget v9, v8, Lk/b$c;->y:I

    const/4 v12, 0x4

    invoke-virtual {v6, v12, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    iput v9, v8, Lk/b$c;->y:I

    const/4 v9, 0x5

    iget v13, v8, Lk/b$c;->z:I

    invoke-virtual {v6, v9, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    iput v9, v8, Lk/b$c;->z:I

    iget-boolean v8, v8, Lk/b$c;->w:Z

    const/4 v9, 0x0

    invoke-virtual {v6, v9, v8}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    invoke-virtual {v5, v8}, Lk/b;->setDither(Z)V

    iget-object v8, v5, Lk/b;->a:Lk/b$c;

    if-eqz v1, :cond_7e

    iput-object v1, v8, Lk/b$c;->b:Landroid/content/res/Resources;

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v13

    iget v13, v13, Landroid/util/DisplayMetrics;->densityDpi:I

    if-nez v13, :cond_73

    const/16 v13, 0xa0

    :cond_73
    iget v14, v8, Lk/b$c;->c:I

    iput v13, v8, Lk/b$c;->c:I

    if-eq v14, v13, :cond_81

    iput-boolean v9, v8, Lk/b$c;->m:Z

    iput-boolean v9, v8, Lk/b$c;->j:Z

    goto :goto_81

    :cond_7e
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_81
    :goto_81
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v6

    add-int/2addr v6, v7

    :goto_89
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v8

    if-eq v8, v7, :cond_26c

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v13

    if-ge v13, v6, :cond_97

    if-eq v8, v11, :cond_26c

    :cond_97
    if-eq v8, v10, :cond_9a

    goto :goto_89

    :cond_9a
    if-le v13, v6, :cond_9d

    goto :goto_89

    :cond_9d
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v13, "item"

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v13, -0x1

    const/4 v14, 0x0

    if-eqz v8, :cond_16c

    sget-object v8, Ll/b;->b:[I

    invoke-static {v1, v4, v3, v8}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v8

    invoke-virtual {v8, v9, v9}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v15

    invoke-virtual {v8, v7, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v13

    if-lez v13, :cond_c3

    invoke-static {}, Landroidx/appcompat/widget/h0;->d()Landroidx/appcompat/widget/h0;

    move-result-object v14

    invoke-virtual {v14, v13, v0}, Landroidx/appcompat/widget/h0;->f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    :cond_c3
    invoke-virtual {v8}, Landroid/content/res/TypedArray;->recycle()V

    invoke-interface {v3}, Landroid/util/AttributeSet;->getAttributeCount()I

    move-result v8

    new-array v13, v8, [I

    const/4 v7, 0x0

    const/4 v11, 0x0

    :goto_ce
    if-ge v11, v8, :cond_f2

    invoke-interface {v3, v11}, Landroid/util/AttributeSet;->getAttributeNameResource(I)I

    move-result v10

    if-eqz v10, :cond_ed

    const v12, 0x10100d0

    if-eq v10, v12, :cond_ed

    const v12, 0x1010199

    if-eq v10, v12, :cond_ed

    add-int/lit8 v12, v7, 0x1

    invoke-interface {v3, v11, v9}, Landroid/util/AttributeSet;->getAttributeBooleanValue(IZ)Z

    move-result v16

    if-eqz v16, :cond_e9

    goto :goto_ea

    :cond_e9
    neg-int v10, v10

    :goto_ea
    aput v10, v13, v7

    move v7, v12

    :cond_ed
    add-int/lit8 v11, v11, 0x1

    const/4 v10, 0x2

    const/4 v12, 0x4

    goto :goto_ce

    :cond_f2
    invoke-static {v13, v7}, Landroid/util/StateSet;->trimStateSet([II)[I

    move-result-object v7

    const-string v8, ": <item> tag requires a \'drawable\' attribute or child tag defining a drawable"

    if-nez v14, :cond_138

    :goto_fa
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v10

    const/4 v11, 0x4

    if-ne v10, v11, :cond_102

    goto :goto_fa

    :cond_102
    const/4 v11, 0x2

    if-ne v10, v11, :cond_11f

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "vector"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_11a

    new-instance v14, Le2/i;

    invoke-direct {v14}, Le2/i;-><init>()V

    invoke-virtual {v14, v1, v2, v3, v4}, Le2/i;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V

    goto :goto_138

    :cond_11a
    invoke-static/range {p1 .. p4}, Ll/a;->a(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    goto :goto_138

    :cond_11f
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_138
    :goto_138
    if-eqz v14, :cond_153

    iget-object v8, v5, Lk/a;->p:Lk/a$b;

    invoke-virtual {v8, v14}, Lk/b$c;->a(Landroid/graphics/drawable/Drawable;)I

    move-result v10

    iget-object v11, v8, Lk/d$a;->H:[[I

    aput-object v7, v11, v10

    iget-object v7, v8, Lk/a$b;->J:Lv/h;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v10, v8}, Lv/h;->e(ILjava/lang/Object;)V

    :goto_14d
    const/4 v7, 0x1

    :goto_14e
    const/4 v10, 0x2

    const/4 v11, 0x3

    const/4 v12, 0x4

    goto/16 :goto_89

    :cond_153
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_16c
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "transition"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_266

    sget-object v7, Ll/b;->c:[I

    invoke-static {v1, v4, v3, v7}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v7

    const/4 v11, 0x2

    invoke-virtual {v7, v11, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v8

    const/4 v10, 0x1

    invoke-virtual {v7, v10, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v11

    invoke-virtual {v7, v9, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v12

    if-lez v12, :cond_196

    invoke-static {}, Landroidx/appcompat/widget/h0;->d()Landroidx/appcompat/widget/h0;

    move-result-object v14

    invoke-virtual {v14, v12, v0}, Landroidx/appcompat/widget/h0;->f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    :cond_196
    const/4 v12, 0x3

    invoke-virtual {v7, v12, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v15

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->recycle()V

    const-string v7, ": <transition> tag requires a \'drawable\' attribute or child tag defining a drawable"

    if-nez v14, :cond_1e1

    :goto_1a2
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v14

    const/4 v10, 0x4

    if-ne v14, v10, :cond_1ab

    const/4 v10, 0x1

    goto :goto_1a2

    :cond_1ab
    const/4 v10, 0x2

    if-ne v14, v10, :cond_1c8

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v14

    const-string v10, "animated-vector"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1c3

    new-instance v14, Le2/d;

    invoke-direct {v14, v0, v9}, Le2/d;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v14, v1, v2, v3, v4}, Le2/d;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V

    goto :goto_1e1

    :cond_1c3
    invoke-static/range {p1 .. p4}, Ll/a;->a(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    goto :goto_1e1

    :cond_1c8
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1e1
    :goto_1e1
    if-eqz v14, :cond_24d

    if-eq v8, v13, :cond_232

    if-eq v11, v13, :cond_232

    iget-object v7, v5, Lk/a;->p:Lk/a$b;

    invoke-virtual {v7, v14}, Lk/b$c;->a(Landroid/graphics/drawable/Drawable;)I

    move-result v10

    int-to-long v13, v8

    const/16 v8, 0x20

    shl-long v16, v13, v8

    const/16 v18, 0x20

    int-to-long v8, v11

    move-wide/from16 v19, v13

    or-long v12, v16, v8

    if-eqz v15, :cond_201

    const-wide v16, 0x200000000L

    goto :goto_203

    :cond_201
    const-wide/16 v16, 0x0

    :goto_203
    iget-object v14, v7, Lk/a$b;->I:Lv/d;

    move-wide/from16 v21, v12

    int-to-long v11, v10

    or-long v23, v11, v16

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    move-wide/from16 v0, v21

    invoke-virtual {v14, v10, v0, v1}, Lv/d;->a(Ljava/lang/Long;J)V

    if-eqz v15, :cond_22a

    shl-long v0, v8, v18

    or-long v0, v0, v19

    iget-object v7, v7, Lk/a$b;->I:Lv/d;

    const-wide v8, 0x100000000L

    or-long/2addr v8, v11

    or-long v8, v8, v16

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v7, v8, v0, v1}, Lv/d;->a(Ljava/lang/Long;J)V

    :cond_22a
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v7, 0x1

    const/4 v9, 0x0

    goto/16 :goto_14e

    :cond_232
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": <transition> tag requires \'fromId\' & \'toId\' attributes"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_24d
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_266
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_14d

    :cond_26c
    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    invoke-virtual {v5, v0}, Lk/a;->onStateChange([I)Z

    return-object v5

    :cond_274
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": invalid animated-selector tag "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final b()Lk/b$c;
    .registers 4

    new-instance v0, Lk/a$b;

    iget-object v1, p0, Lk/a;->p:Lk/a$b;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lk/a$b;-><init>(Lk/a$b;Lk/a;Landroid/content/res/Resources;)V

    return-object v0
.end method

.method public final e(Lk/b$c;)V
    .registers 3

    invoke-super {p0, p1}, Lk/d;->e(Lk/b$c;)V

    instance-of v0, p1, Lk/a$b;

    if-eqz v0, :cond_b

    check-cast p1, Lk/a$b;

    iput-object p1, p0, Lk/a;->p:Lk/a$b;

    :cond_b
    return-void
.end method

.method public final jumpToCurrentState()V
    .registers 2

    invoke-super {p0}, Lk/b;->jumpToCurrentState()V

    iget-object v0, p0, Lk/a;->q:Lk/a$f;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lk/a$f;->d()V

    const/4 v0, 0x0

    iput-object v0, p0, Lk/a;->q:Lk/a$f;

    iget v0, p0, Lk/a;->r:I

    invoke-virtual {p0, v0}, Lk/b;->d(I)Z

    const/4 v0, -0x1

    iput v0, p0, Lk/a;->r:I

    iput v0, p0, Lk/a;->s:I

    :cond_17
    return-void
.end method

.method public final mutate()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-boolean v0, p0, Lk/a;->t:Z

    if-nez v0, :cond_f

    invoke-super {p0}, Lk/d;->mutate()Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lk/a;->p:Lk/a$b;

    invoke-virtual {v0}, Lk/a$b;->e()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lk/a;->t:Z

    :cond_f
    return-object p0
.end method

.method public final onStateChange([I)Z
    .registers 15

    iget-object v0, p0, Lk/a;->p:Lk/a$b;

    invoke-virtual {v0, p1}, Lk/d$a;->f([I)I

    move-result v1

    if-ltz v1, :cond_9

    goto :goto_f

    :cond_9
    sget-object v1, Landroid/util/StateSet;->WILD_CARD:[I

    invoke-virtual {v0, v1}, Lk/d$a;->f([I)I

    move-result v1

    :goto_f
    iget v0, p0, Lk/b;->g:I

    const/4 v2, 0x0

    if-eq v1, v0, :cond_d2

    iget-object v3, p0, Lk/a;->q:Lk/a$f;

    const/4 v4, 0x1

    if-eqz v3, :cond_39

    iget v0, p0, Lk/a;->r:I

    if-ne v1, v0, :cond_1f

    goto/16 :goto_d1

    :cond_1f
    iget v0, p0, Lk/a;->s:I

    if-ne v1, v0, :cond_34

    invoke-virtual {v3}, Lk/a$f;->a()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-virtual {v3}, Lk/a$f;->b()V

    iget v0, p0, Lk/a;->s:I

    iput v0, p0, Lk/a;->r:I

    iput v1, p0, Lk/a;->s:I

    goto/16 :goto_d1

    :cond_34
    iget v0, p0, Lk/a;->r:I

    invoke-virtual {v3}, Lk/a$f;->d()V

    :cond_39
    const/4 v3, 0x0

    iput-object v3, p0, Lk/a;->q:Lk/a$f;

    const/4 v3, -0x1

    iput v3, p0, Lk/a;->s:I

    iput v3, p0, Lk/a;->r:I

    iget-object v3, p0, Lk/a;->p:Lk/a$b;

    invoke-virtual {v3, v0}, Lk/a$b;->g(I)I

    move-result v5

    invoke-virtual {v3, v1}, Lk/a$b;->g(I)I

    move-result v6

    if-eqz v6, :cond_cb

    if-nez v5, :cond_51

    goto/16 :goto_cb

    :cond_51
    int-to-long v7, v5

    const/16 v5, 0x20

    shl-long/2addr v7, v5

    int-to-long v5, v6

    or-long/2addr v5, v7

    iget-object v7, v3, Lk/a$b;->I:Lv/d;

    invoke-virtual {v7, v5, v6}, Lv/d;->e(J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    long-to-int v8, v7

    if-gez v8, :cond_67

    goto :goto_cb

    :cond_67
    iget-object v7, v3, Lk/a$b;->I:Lv/d;

    invoke-virtual {v7, v5, v6}, Lv/d;->e(J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    const-wide v11, 0x200000000L

    and-long/2addr v9, v11

    const-wide/16 v11, 0x0

    cmp-long v7, v9, v11

    if-eqz v7, :cond_81

    const/4 v7, 0x1

    goto :goto_82

    :cond_81
    const/4 v7, 0x0

    :goto_82
    invoke-virtual {p0, v8}, Lk/b;->d(I)Z

    iget-object v8, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    instance-of v9, v8, Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v9, :cond_aa

    iget-object v3, v3, Lk/a$b;->I:Lv/d;

    invoke-virtual {v3, v5, v6}, Lv/d;->e(J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const-wide v9, 0x100000000L

    and-long/2addr v5, v9

    cmp-long v3, v5, v11

    if-eqz v3, :cond_a2

    const/4 v2, 0x1

    :cond_a2
    new-instance v3, Lk/a$d;

    check-cast v8, Landroid/graphics/drawable/AnimationDrawable;

    invoke-direct {v3, v8, v2, v7}, Lk/a$d;-><init>(Landroid/graphics/drawable/AnimationDrawable;ZZ)V

    goto :goto_c1

    :cond_aa
    instance-of v3, v8, Le2/d;

    if-eqz v3, :cond_b6

    new-instance v3, Lk/a$c;

    check-cast v8, Le2/d;

    invoke-direct {v3, v8}, Lk/a$c;-><init>(Le2/d;)V

    goto :goto_c1

    :cond_b6
    instance-of v3, v8, Landroid/graphics/drawable/Animatable;

    if-eqz v3, :cond_cb

    new-instance v3, Lk/a$a;

    check-cast v8, Landroid/graphics/drawable/Animatable;

    invoke-direct {v3, v8}, Lk/a$a;-><init>(Landroid/graphics/drawable/Animatable;)V

    :goto_c1
    invoke-virtual {v3}, Lk/a$f;->c()V

    iput-object v3, p0, Lk/a;->q:Lk/a$f;

    iput v0, p0, Lk/a;->s:I

    iput v1, p0, Lk/a;->r:I

    goto :goto_d1

    :cond_cb
    :goto_cb
    invoke-virtual {p0, v1}, Lk/b;->d(I)Z

    move-result v0

    if-eqz v0, :cond_d2

    :goto_d1
    const/4 v2, 0x1

    :cond_d2
    iget-object v0, p0, Lk/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_dc

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result p1

    or-int/2addr p1, v2

    return p1

    :cond_dc
    return v2
.end method

.method public final setVisible(ZZ)Z
    .registers 5

    invoke-super {p0, p1, p2}, Lk/b;->setVisible(ZZ)Z

    move-result v0

    iget-object v1, p0, Lk/a;->q:Lk/a$f;

    if-eqz v1, :cond_15

    if-nez v0, :cond_c

    if-eqz p2, :cond_15

    :cond_c
    if-eqz p1, :cond_12

    invoke-virtual {v1}, Lk/a$f;->c()V

    return v0

    :cond_12
    invoke-virtual {p0}, Lk/a;->jumpToCurrentState()V

    :cond_15
    return v0
.end method

###### Class k.a.C0257a (k.a$a)
.class public final Lk/a$a;
.super Lk/a$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/graphics/drawable/Animatable;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Animatable;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk/a$a;->a:Landroid/graphics/drawable/Animatable;

    return-void
.end method


# virtual methods
.method public final c()V
    .registers 2

    iget-object v0, p0, Lk/a$a;->a:Landroid/graphics/drawable/Animatable;

    invoke-interface {v0}, Landroid/graphics/drawable/Animatable;->start()V

    return-void
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Lk/a$a;->a:Landroid/graphics/drawable/Animatable;

    invoke-interface {v0}, Landroid/graphics/drawable/Animatable;->stop()V

    return-void
.end method

###### Class k.a.b (k.a$b)
.class public final Lk/a$b;
.super Lk/d$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public I:Lv/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/d<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public J:Lv/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/h<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lk/a$b;Lk/a;Landroid/content/res/Resources;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lk/b$c;-><init>(Lk/d$a;Lk/d;Landroid/content/res/Resources;)V

    if-eqz p1, :cond_a

    iget-object p2, p1, Lk/d$a;->H:[[I

    iput-object p2, p0, Lk/d$a;->H:[[I

    goto :goto_11

    :cond_a
    iget-object p2, p0, Lk/b$c;->g:[Landroid/graphics/drawable/Drawable;

    array-length p2, p2

    new-array p2, p2, [[I

    iput-object p2, p0, Lk/d$a;->H:[[I

    :goto_11
    if-eqz p1, :cond_1c

    iget-object p2, p1, Lk/a$b;->I:Lv/d;

    iput-object p2, p0, Lk/a$b;->I:Lv/d;

    iget-object p1, p1, Lk/a$b;->J:Lv/h;

    iput-object p1, p0, Lk/a$b;->J:Lv/h;

    return-void

    :cond_1c
    new-instance p1, Lv/d;

    invoke-direct {p1}, Lv/d;-><init>()V

    iput-object p1, p0, Lk/a$b;->I:Lv/d;

    new-instance p1, Lv/h;

    invoke-direct {p1}, Lv/h;-><init>()V

    iput-object p1, p0, Lk/a$b;->J:Lv/h;

    return-void
.end method


# virtual methods
.method public final e()V
    .registers 2

    iget-object v0, p0, Lk/a$b;->I:Lv/d;

    invoke-virtual {v0}, Lv/d;->c()Lv/d;

    move-result-object v0

    iput-object v0, p0, Lk/a$b;->I:Lv/d;

    iget-object v0, p0, Lk/a$b;->J:Lv/h;

    invoke-virtual {v0}, Lv/h;->b()Lv/h;

    move-result-object v0

    iput-object v0, p0, Lk/a$b;->J:Lv/h;

    return-void
.end method

.method public final g(I)I
    .registers 6

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    iget-object v1, p0, Lk/a$b;->J:Lv/h;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v2, v1, Lv/h;->b:[I

    iget v3, v1, Lv/h;->d:I

    invoke-static {v2, v3, p1}, Lw/a;->a([III)I

    move-result p1

    if-ltz p1, :cond_1e

    iget-object v1, v1, Lv/h;->c:[Ljava/lang/Object;

    aget-object p1, v1, p1

    sget-object v1, Lv/i;->a:Ljava/lang/Object;

    if-ne p1, v1, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v0, p1

    :cond_1e
    :goto_1e
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public final newDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    new-instance v0, Lk/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lk/a;-><init>(Lk/a$b;Landroid/content/res/Resources;)V

    return-object v0
.end method

.method public final newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    .registers 3

    new-instance v0, Lk/a;

    invoke-direct {v0, p0, p1}, Lk/a;-><init>(Lk/a$b;Landroid/content/res/Resources;)V

    return-object v0
.end method

###### Class k.a.c (k.a$c)
.class public final Lk/a$c;
.super Lk/a$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Le2/d;


# direct methods
.method public constructor <init>(Le2/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk/a$c;->a:Le2/d;

    return-void
.end method


# virtual methods
.method public final c()V
    .registers 2

    iget-object v0, p0, Lk/a$c;->a:Le2/d;

    invoke-virtual {v0}, Le2/d;->start()V

    return-void
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Lk/a$c;->a:Le2/d;

    invoke-virtual {v0}, Le2/d;->stop()V

    return-void
.end method

###### Class k.a.d (k.a$d)
.class public final Lk/a$d;
.super Lk/a$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public final a:Landroid/animation/ObjectAnimator;

.field public final b:Z


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/AnimationDrawable;ZZ)V
    .registers 13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v0

    const/4 v1, 0x0

    if-eqz p2, :cond_d

    add-int/lit8 v2, v0, -0x1

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    :goto_e
    const/4 v3, 0x1

    if-eqz p2, :cond_13

    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    sub-int/2addr v0, v3

    :goto_14
    new-instance v4, Lk/a$e;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v5

    iput v5, v4, Lk/a$e;->b:I

    iget-object v6, v4, Lk/a$e;->a:[I

    if-eqz v6, :cond_26

    array-length v6, v6

    if-ge v6, v5, :cond_2a

    :cond_26
    new-array v6, v5, [I

    iput-object v6, v4, Lk/a$e;->a:[I

    :cond_2a
    iget-object v6, v4, Lk/a$e;->a:[I

    const/4 v7, 0x0

    :goto_2d
    if-ge v1, v5, :cond_40

    if-eqz p2, :cond_35

    sub-int v8, v5, v1

    sub-int/2addr v8, v3

    goto :goto_36

    :cond_35
    move v8, v1

    :goto_36
    invoke-virtual {p1, v8}, Landroid/graphics/drawable/AnimationDrawable;->getDuration(I)I

    move-result v8

    aput v8, v6, v1

    add-int/2addr v7, v8

    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    :cond_40
    iput v7, v4, Lk/a$e;->c:I

    const-string p2, "currentIndex"

    filled-new-array {v2, v0}, [I

    move-result-object v0

    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/animation/ObjectAnimator;->setAutoCancel(Z)V

    iget p2, v4, Lk/a$e;->c:I

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    invoke-virtual {p1, v4}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iput-boolean p3, p0, Lk/a$d;->b:Z

    iput-object p1, p0, Lk/a$d;->a:Landroid/animation/ObjectAnimator;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Lk/a$d;->b:Z

    return v0
.end method

.method public final b()V
    .registers 2

    iget-object v0, p0, Lk/a$d;->a:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->reverse()V

    return-void
.end method

.method public final c()V
    .registers 2

    iget-object v0, p0, Lk/a$d;->a:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Lk/a$d;->a:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    return-void
.end method

###### Class k.a.e (k.a$e)
.class public final Lk/a$e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/TimeInterpolator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field public a:[I

.field public b:I

.field public c:I


# virtual methods
.method public final getInterpolation(F)F
    .registers 6

    iget v0, p0, Lk/a$e;->c:I

    int-to-float v0, v0

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    iget v0, p0, Lk/a$e;->b:I

    iget-object v1, p0, Lk/a$e;->a:[I

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v0, :cond_18

    aget v3, v1, v2

    if-lt p1, v3, :cond_18

    sub-int/2addr p1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_18
    if-ge v2, v0, :cond_20

    int-to-float p1, p1

    iget v1, p0, Lk/a$e;->c:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    goto :goto_21

    :cond_20
    const/4 p1, 0x0

    :goto_21
    int-to-float v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    add-float/2addr v1, p1

    return v1
.end method

###### Class k.a.f (k.a$f)
.class public abstract Lk/a$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "f"
.end annotation


# virtual methods
.method public a()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public b()V
    .registers 1

    return-void
.end method

.method public abstract c()V
.end method

.method public abstract d()V
.end method
