###### Class n.f (n.f)
.class public final Ln/f;
.super Landroid/view/MenuInflater;


# static fields
.field public static final e:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public static final f:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# instance fields
.field public final a:[Ljava/lang/Object;

.field public final b:[Ljava/lang/Object;

.field public final c:Landroid/content/Context;

.field public d:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Landroid/content/Context;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Ln/f;->e:[Ljava/lang/Class;

    sput-object v0, Ln/f;->f:[Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/view/MenuInflater;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ln/f;->c:Landroid/content/Context;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iput-object v0, p0, Ln/f;->a:[Ljava/lang/Object;

    iput-object v0, p0, Ln/f;->b:[Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_5

    return-object p0

    :cond_5
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_13

    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ln/f;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :cond_13
    return-object p0
.end method


# virtual methods
.method public final b(Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/view/Menu;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    new-instance v2, Ln/f$b;

    move-object/from16 v3, p3

    invoke-direct {v2, v0, v3}, Ln/f$b;-><init>(Ln/f;Landroid/view/Menu;)V

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    :goto_f
    const-string v4, "menu"

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v3, v5, :cond_30

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_24

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    goto :goto_36

    :cond_24
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Expecting menu, got "

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_30
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    if-ne v3, v6, :cond_276

    :goto_36
    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_3a
    if-nez v9, :cond_275

    if-eq v3, v6, :cond_26d

    const-string v12, "item"

    const-string v13, "group"

    const/4 v14, 0x3

    if-eq v3, v5, :cond_be

    if-eq v3, v14, :cond_4c

    :cond_47
    :goto_47
    move-object/from16 v8, p1

    const/4 v5, 0x0

    goto/16 :goto_266

    :cond_4c
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz v10, :cond_5f

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5f

    move-object/from16 v8, p1

    const/4 v5, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    goto/16 :goto_266

    :cond_5f
    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_72

    iput v7, v2, Ln/f$b;->b:I

    iput v7, v2, Ln/f$b;->c:I

    iput v7, v2, Ln/f$b;->d:I

    iput v7, v2, Ln/f$b;->e:I

    iput-boolean v6, v2, Ln/f$b;->f:Z

    iput-boolean v6, v2, Ln/f$b;->g:Z

    goto :goto_47

    :cond_72
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_b2

    iget-boolean v3, v2, Ln/f$b;->h:Z

    if-nez v3, :cond_47

    iget-object v3, v2, Ln/f$b;->z:Lt0/b;

    if-eqz v3, :cond_9e

    invoke-virtual {v3}, Lt0/b;->a()Z

    move-result v3

    if-eqz v3, :cond_9e

    iput-boolean v6, v2, Ln/f$b;->h:Z

    iget v3, v2, Ln/f$b;->b:I

    iget v12, v2, Ln/f$b;->i:I

    iget v13, v2, Ln/f$b;->j:I

    iget-object v14, v2, Ln/f$b;->k:Ljava/lang/CharSequence;

    iget-object v15, v2, Ln/f$b;->a:Landroid/view/Menu;

    invoke-interface {v15, v3, v12, v13, v14}, Landroid/view/Menu;->addSubMenu(IIILjava/lang/CharSequence;)Landroid/view/SubMenu;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/SubMenu;->getItem()Landroid/view/MenuItem;

    move-result-object v3

    invoke-virtual {v2, v3}, Ln/f$b;->b(Landroid/view/MenuItem;)V

    goto :goto_47

    :cond_9e
    iput-boolean v6, v2, Ln/f$b;->h:Z

    iget v3, v2, Ln/f$b;->b:I

    iget v12, v2, Ln/f$b;->i:I

    iget v13, v2, Ln/f$b;->j:I

    iget-object v14, v2, Ln/f$b;->k:Ljava/lang/CharSequence;

    iget-object v15, v2, Ln/f$b;->a:Landroid/view/Menu;

    invoke-interface {v15, v3, v12, v13, v14}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v3

    invoke-virtual {v2, v3}, Ln/f$b;->b(Landroid/view/MenuItem;)V

    goto :goto_47

    :cond_b2
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    move-object/from16 v8, p1

    const/4 v5, 0x0

    const/4 v9, 0x1

    goto/16 :goto_266

    :cond_be
    if-eqz v10, :cond_c1

    goto :goto_47

    :cond_c1
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    iget-object v15, v0, Ln/f;->c:Landroid/content/Context;

    const/4 v8, 0x5

    const/4 v5, 0x4

    if-eqz v13, :cond_ff

    sget-object v3, Li/a;->p:[I

    invoke-virtual {v15, v1, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v3

    invoke-virtual {v3, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v12

    iput v12, v2, Ln/f$b;->b:I

    invoke-virtual {v3, v14, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v12

    iput v12, v2, Ln/f$b;->c:I

    invoke-virtual {v3, v5, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, v2, Ln/f$b;->d:I

    invoke-virtual {v3, v8, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, v2, Ln/f$b;->e:I

    const/4 v13, 0x2

    invoke-virtual {v3, v13, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean v5, v2, Ln/f$b;->f:Z

    invoke-virtual {v3, v7, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean v5, v2, Ln/f$b;->g:Z

    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    goto/16 :goto_47

    :cond_ff
    const/4 v13, 0x2

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_23e

    sget-object v3, Li/a;->q:[I

    invoke-virtual {v15, v1, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v3

    invoke-virtual {v3, v13, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v12

    iput v12, v2, Ln/f$b;->i:I

    iget v12, v2, Ln/f$b;->c:I

    invoke-virtual {v3, v8, v12}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v8

    const/4 v12, 0x6

    iget v13, v2, Ln/f$b;->d:I

    invoke-virtual {v3, v12, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v12

    const/high16 v13, -0x10000

    and-int/2addr v8, v13

    const v13, 0xffff

    and-int/2addr v12, v13

    or-int/2addr v8, v12

    iput v8, v2, Ln/f$b;->j:I

    const/4 v8, 0x7

    invoke-virtual {v3, v8}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v8

    iput-object v8, v2, Ln/f$b;->k:Ljava/lang/CharSequence;

    const/16 v8, 0x8

    invoke-virtual {v3, v8}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v8

    iput-object v8, v2, Ln/f$b;->l:Ljava/lang/CharSequence;

    invoke-virtual {v3, v7, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v8

    iput v8, v2, Ln/f$b;->m:I

    const/16 v8, 0x9

    invoke-virtual {v3, v8}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_148

    const/4 v8, 0x0

    goto :goto_14c

    :cond_148
    invoke-virtual {v8, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    :goto_14c
    iput-char v8, v2, Ln/f$b;->n:C

    const/16 v8, 0x10

    const/16 v12, 0x1000

    invoke-virtual {v3, v8, v12}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v8

    iput v8, v2, Ln/f$b;->o:I

    const/16 v8, 0xa

    invoke-virtual {v3, v8}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_162

    const/4 v8, 0x0

    goto :goto_166

    :cond_162
    invoke-virtual {v8, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    :goto_166
    iput-char v8, v2, Ln/f$b;->p:C

    const/16 v8, 0x14

    invoke-virtual {v3, v8, v12}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v8

    iput v8, v2, Ln/f$b;->q:I

    const/16 v8, 0xb

    invoke-virtual {v3, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v12

    if-eqz v12, :cond_17f

    invoke-virtual {v3, v8, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    iput v8, v2, Ln/f$b;->r:I

    goto :goto_183

    :cond_17f
    iget v8, v2, Ln/f$b;->e:I

    iput v8, v2, Ln/f$b;->r:I

    :goto_183
    invoke-virtual {v3, v14, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    iput-boolean v8, v2, Ln/f$b;->s:Z

    iget-boolean v8, v2, Ln/f$b;->f:Z

    invoke-virtual {v3, v5, v8}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean v5, v2, Ln/f$b;->t:Z

    iget-boolean v5, v2, Ln/f$b;->g:Z

    invoke-virtual {v3, v6, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean v5, v2, Ln/f$b;->u:Z

    const/16 v5, 0x15

    const/4 v8, -0x1

    invoke-virtual {v3, v5, v8}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, v2, Ln/f$b;->v:I

    const/16 v5, 0xc

    invoke-virtual {v3, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Ln/f$b;->y:Ljava/lang/String;

    const/16 v5, 0xd

    invoke-virtual {v3, v5, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    iput v5, v2, Ln/f$b;->w:I

    const/16 v5, 0xf

    invoke-virtual {v3, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Ln/f$b;->x:Ljava/lang/String;

    const/16 v5, 0xe

    invoke-virtual {v3, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1c4

    const/4 v12, 0x1

    goto :goto_1c5

    :cond_1c4
    const/4 v12, 0x0

    :goto_1c5
    if-eqz v12, :cond_1dc

    iget v13, v2, Ln/f$b;->w:I

    if-nez v13, :cond_1dc

    iget-object v13, v2, Ln/f$b;->x:Ljava/lang/String;

    if-nez v13, :cond_1dc

    sget-object v12, Ln/f;->f:[Ljava/lang/Class;

    iget-object v13, v0, Ln/f;->b:[Ljava/lang/Object;

    invoke-virtual {v2, v5, v12, v13}, Ln/f$b;->a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lt0/b;

    iput-object v5, v2, Ln/f$b;->z:Lt0/b;

    goto :goto_1e8

    :cond_1dc
    if-eqz v12, :cond_1e5

    const-string v5, "SupportMenuInflater"

    const-string v12, "Ignoring attribute \'actionProviderClass\'. Action view already specified."

    invoke-static {v5, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1e5
    const/4 v5, 0x0

    iput-object v5, v2, Ln/f$b;->z:Lt0/b;

    :goto_1e8
    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    iput-object v5, v2, Ln/f$b;->A:Ljava/lang/CharSequence;

    const/16 v5, 0x16

    invoke-virtual {v3, v5}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    iput-object v5, v2, Ln/f$b;->B:Ljava/lang/CharSequence;

    const/16 v5, 0x13

    invoke-virtual {v3, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v12

    if-eqz v12, :cond_20d

    invoke-virtual {v3, v5, v8}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iget-object v8, v2, Ln/f$b;->D:Landroid/graphics/PorterDuff$Mode;

    invoke-static {v5, v8}, Landroidx/appcompat/widget/b0;->c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    move-result-object v5

    iput-object v5, v2, Ln/f$b;->D:Landroid/graphics/PorterDuff$Mode;

    goto :goto_210

    :cond_20d
    const/4 v5, 0x0

    iput-object v5, v2, Ln/f$b;->D:Landroid/graphics/PorterDuff$Mode;

    :goto_210
    const/16 v5, 0x12

    invoke-virtual {v3, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v8

    if-eqz v8, :cond_233

    invoke-virtual {v3, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v8

    if-eqz v8, :cond_22b

    invoke-virtual {v3, v5, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v8

    if-eqz v8, :cond_22b

    invoke-static {v8, v15}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object v8

    if-eqz v8, :cond_22b

    goto :goto_22f

    :cond_22b
    invoke-virtual {v3, v5}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    :goto_22f
    iput-object v8, v2, Ln/f$b;->C:Landroid/content/res/ColorStateList;

    const/4 v5, 0x0

    goto :goto_236

    :cond_233
    const/4 v5, 0x0

    iput-object v5, v2, Ln/f$b;->C:Landroid/content/res/ColorStateList;

    :goto_236
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    iput-boolean v7, v2, Ln/f$b;->h:Z

    move-object/from16 v8, p1

    goto :goto_266

    :cond_23e
    const/4 v5, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_262

    iput-boolean v6, v2, Ln/f$b;->h:Z

    iget v3, v2, Ln/f$b;->b:I

    iget v8, v2, Ln/f$b;->i:I

    iget v12, v2, Ln/f$b;->j:I

    iget-object v13, v2, Ln/f$b;->k:Ljava/lang/CharSequence;

    iget-object v14, v2, Ln/f$b;->a:Landroid/view/Menu;

    invoke-interface {v14, v3, v8, v12, v13}, Landroid/view/Menu;->addSubMenu(IIILjava/lang/CharSequence;)Landroid/view/SubMenu;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/SubMenu;->getItem()Landroid/view/MenuItem;

    move-result-object v8

    invoke-virtual {v2, v8}, Ln/f$b;->b(Landroid/view/MenuItem;)V

    move-object/from16 v8, p1

    invoke-virtual {v0, v8, v1, v3}, Ln/f;->b(Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/view/Menu;)V

    goto :goto_266

    :cond_262
    move-object/from16 v8, p1

    move-object v11, v3

    const/4 v10, 0x1

    :goto_266
    invoke-interface {v8}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    const/4 v5, 0x2

    goto/16 :goto_3a

    :cond_26d
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Unexpected end of document"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_275
    return-void

    :cond_276
    move-object/from16 v8, p1

    goto/16 :goto_f
.end method

.method public final inflate(ILandroid/view/Menu;)V
    .registers 8

    const-string v0, "Error inflating menu XML"

    instance-of v1, p2, Ln0/a;

    if-nez v1, :cond_a

    invoke-super {p0, p1, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void

    :cond_a
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_c
    iget-object v3, p0, Ln/f;->c:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/res/Resources;->getLayout(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1

    invoke-static {v1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object p1

    instance-of v3, p2, Landroidx/appcompat/view/menu/h;

    if-eqz v3, :cond_30

    move-object v3, p2

    check-cast v3, Landroidx/appcompat/view/menu/h;

    iget-boolean v4, v3, Landroidx/appcompat/view/menu/h;->p:Z

    if-nez v4, :cond_30

    invoke-virtual {v3}, Landroidx/appcompat/view/menu/h;->w()V

    const/4 v2, 0x1

    goto :goto_30

    :catchall_2a
    move-exception p1

    goto :goto_4a

    :catch_2c
    move-exception p1

    goto :goto_3e

    :catch_2e
    move-exception p1

    goto :goto_44

    :cond_30
    :goto_30
    invoke-virtual {p0, v1, p1, p2}, Ln/f;->b(Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/view/Menu;)V
    :try_end_33
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_c .. :try_end_33} :catch_2e
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_33} :catch_2c
    .catchall {:try_start_c .. :try_end_33} :catchall_2a

    if-eqz v2, :cond_3a

    check-cast p2, Landroidx/appcompat/view/menu/h;

    invoke-virtual {p2}, Landroidx/appcompat/view/menu/h;->v()V

    :cond_3a
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    return-void

    :goto_3e
    :try_start_3e
    new-instance v3, Landroid/view/InflateException;

    invoke-direct {v3, v0, p1}, Landroid/view/InflateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :goto_44
    new-instance v3, Landroid/view/InflateException;

    invoke-direct {v3, v0, p1}, Landroid/view/InflateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_4a
    .catchall {:try_start_3e .. :try_end_4a} :catchall_2a

    :goto_4a
    if-eqz v2, :cond_51

    check-cast p2, Landroidx/appcompat/view/menu/h;

    invoke-virtual {p2}, Landroidx/appcompat/view/menu/h;->v()V

    :cond_51
    if-eqz v1, :cond_56

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    :cond_56
    throw p1
.end method

###### Class n.f.a (n.f$a)
.class public final Ln/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final c:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Landroid/view/MenuItem;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Ln/f$a;->c:[Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 8

    iget-object v0, p0, Ln/f$a;->a:Ljava/lang/Object;

    iget-object v1, p0, Ln/f$a;->b:Ljava/lang/reflect/Method;

    :try_start_4
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v3, :cond_1f

    new-array v2, v5, [Ljava/lang/Object;

    aput-object p1, v2, v4

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :catch_1d
    move-exception p1

    goto :goto_27

    :cond_1f
    new-array v2, v5, [Ljava/lang/Object;

    aput-object p1, v2, v4

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_26} :catch_1d

    return v5

    :goto_27
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

###### Class n.f.b (n.f$b)
.class public final Ln/f$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public A:Ljava/lang/CharSequence;

.field public B:Ljava/lang/CharSequence;

.field public C:Landroid/content/res/ColorStateList;

.field public D:Landroid/graphics/PorterDuff$Mode;

.field public final synthetic E:Ln/f;

.field public final a:Landroid/view/Menu;

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:I

.field public j:I

.field public k:Ljava/lang/CharSequence;

.field public l:Ljava/lang/CharSequence;

.field public m:I

.field public n:C

.field public o:I

.field public p:C

.field public q:I

.field public r:I

.field public s:Z

.field public t:Z

.field public u:Z

.field public v:I

.field public w:I

.field public x:Ljava/lang/String;

.field public y:Ljava/lang/String;

.field public z:Lt0/b;


# direct methods
.method public constructor <init>(Ln/f;Landroid/view/Menu;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln/f$b;->E:Ln/f;

    const/4 p1, 0x0

    iput-object p1, p0, Ln/f$b;->C:Landroid/content/res/ColorStateList;

    iput-object p1, p0, Ln/f$b;->D:Landroid/graphics/PorterDuff$Mode;

    iput-object p2, p0, Ln/f$b;->a:Landroid/view/Menu;

    const/4 p1, 0x0

    iput p1, p0, Ln/f$b;->b:I

    iput p1, p0, Ln/f$b;->c:I

    iput p1, p0, Ln/f$b;->d:I

    iput p1, p0, Ln/f$b;->e:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Ln/f$b;->f:Z

    iput-boolean p1, p0, Ln/f$b;->g:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Ln/f$b;->E:Ln/f;

    iget-object v0, v0, Ln/f;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {p2, p3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_19} :catch_1a

    return-object p1

    :catch_1a
    move-exception p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Cannot instantiate class: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "SupportMenuInflater"

    invoke-static {p3, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public final b(Landroid/view/MenuItem;)V
    .registers 11

    iget-object v0, p0, Ln/f$b;->E:Ln/f;

    iget-object v1, v0, Ln/f;->c:Landroid/content/Context;

    iget-boolean v2, p0, Ln/f$b;->s:Z

    invoke-interface {p1, v2}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    move-result-object v2

    iget-boolean v3, p0, Ln/f$b;->t:Z

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    move-result-object v2

    iget-boolean v3, p0, Ln/f$b;->u:Z

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    move-result-object v2

    iget v3, p0, Ln/f$b;->r:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-lt v3, v5, :cond_1e

    const/4 v3, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v3, 0x0

    :goto_1f
    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setCheckable(Z)Landroid/view/MenuItem;

    move-result-object v2

    iget-object v3, p0, Ln/f$b;->l:Ljava/lang/CharSequence;

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setTitleCondensed(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v2

    iget v3, p0, Ln/f$b;->m:I

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    iget v2, p0, Ln/f$b;->v:I

    if-ltz v2, :cond_35

    invoke-interface {p1, v2}, Landroid/view/MenuItem;->setShowAsAction(I)V

    :cond_35
    iget-object v2, p0, Ln/f$b;->y:Ljava/lang/String;

    if-eqz v2, :cond_89

    invoke-virtual {v1}, Landroid/content/Context;->isRestricted()Z

    move-result v2

    if-nez v2, :cond_81

    new-instance v2, Ln/f$a;

    iget-object v3, v0, Ln/f;->d:Ljava/lang/Object;

    if-nez v3, :cond_4b

    invoke-static {v1}, Ln/f;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Ln/f;->d:Ljava/lang/Object;

    :cond_4b
    iget-object v1, v0, Ln/f;->d:Ljava/lang/Object;

    iget-object v3, p0, Ln/f$b;->y:Ljava/lang/String;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v1, v2, Ln/f$a;->a:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :try_start_58
    sget-object v6, Ln/f$a;->c:[Ljava/lang/Class;

    invoke-virtual {v1, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    iput-object v6, v2, Ln/f$a;->b:Ljava/lang/reflect/Method;
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_60} :catch_64

    invoke-interface {p1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    goto :goto_89

    :catch_64
    move-exception p1

    new-instance v0, Landroid/view/InflateException;

    const-string v2, "Couldn\'t resolve menu item onClick handler "

    const-string v4, " in class "

    invoke-static {v2, v3, v4}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v0

    :cond_81
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "The android:onClick attribute cannot be used within a restricted context"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_89
    :goto_89
    iget v1, p0, Ln/f$b;->r:I

    const/4 v2, 0x2

    if-lt v1, v2, :cond_d3

    instance-of v1, p1, Landroidx/appcompat/view/menu/j;

    if-eqz v1, :cond_9e

    move-object v1, p1

    check-cast v1, Landroidx/appcompat/view/menu/j;

    iget v2, v1, Landroidx/appcompat/view/menu/j;->x:I

    and-int/lit8 v2, v2, -0x5

    or-int/lit8 v2, v2, 0x4

    iput v2, v1, Landroidx/appcompat/view/menu/j;->x:I

    goto :goto_d3

    :cond_9e
    instance-of v1, p1, Landroidx/appcompat/view/menu/MenuItemWrapperICS;

    if-eqz v1, :cond_d3

    move-object v1, p1

    check-cast v1, Landroidx/appcompat/view/menu/MenuItemWrapperICS;

    iget-object v2, v1, Landroidx/appcompat/view/menu/MenuItemWrapperICS;->d:Ln0/b;

    :try_start_a7
    iget-object v3, v1, Landroidx/appcompat/view/menu/MenuItemWrapperICS;->e:Ljava/lang/reflect/Method;

    if-nez v3, :cond_c0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v6, "setExclusiveCheckable"

    new-array v7, v5, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v4

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, v1, Landroidx/appcompat/view/menu/MenuItemWrapperICS;->e:Ljava/lang/reflect/Method;

    goto :goto_c0

    :catch_be
    move-exception v1

    goto :goto_cc

    :cond_c0
    :goto_c0
    iget-object v1, v1, Landroidx/appcompat/view/menu/MenuItemWrapperICS;->e:Ljava/lang/reflect/Method;

    new-array v3, v5, [Ljava/lang/Object;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v6, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_a7 .. :try_end_cb} :catch_be

    goto :goto_d3

    :goto_cc
    const-string v2, "MenuItemWrapper"

    const-string v3, "Error while calling setExclusiveCheckable"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_d3
    :goto_d3
    iget-object v1, p0, Ln/f$b;->x:Ljava/lang/String;

    if-eqz v1, :cond_e5

    sget-object v2, Ln/f;->e:[Ljava/lang/Class;

    iget-object v0, v0, Ln/f;->a:[Ljava/lang/Object;

    invoke-virtual {p0, v1, v2, v0}, Ln/f$b;->a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setActionView(Landroid/view/View;)Landroid/view/MenuItem;

    const/4 v4, 0x1

    :cond_e5
    iget v0, p0, Ln/f$b;->w:I

    if-lez v0, :cond_f6

    if-nez v4, :cond_ef

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setActionView(I)Landroid/view/MenuItem;

    goto :goto_f6

    :cond_ef
    const-string v0, "SupportMenuInflater"

    const-string v1, "Ignoring attribute \'itemActionViewLayout\'. Action view already specified."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f6
    :goto_f6
    iget-object v0, p0, Ln/f$b;->z:Lt0/b;

    if-eqz v0, :cond_10c

    instance-of v1, p1, Ln0/b;

    if-eqz v1, :cond_105

    move-object v1, p1

    check-cast v1, Ln0/b;

    invoke-interface {v1, v0}, Ln0/b;->a(Lt0/b;)Ln0/b;

    goto :goto_10c

    :cond_105
    const-string v0, "MenuItemCompat"

    const-string v1, "setActionProvider: item does not implement SupportMenuItem; ignoring"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10c
    :goto_10c
    iget-object v0, p0, Ln/f$b;->A:Ljava/lang/CharSequence;

    instance-of v1, p1, Ln0/b;

    const/16 v2, 0x1a

    if-eqz v1, :cond_11b

    move-object v3, p1

    check-cast v3, Ln0/b;

    invoke-interface {v3, v0}, Ln0/b;->setContentDescription(Ljava/lang/CharSequence;)Ln0/b;

    goto :goto_122

    :cond_11b
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v2, :cond_122

    invoke-static {p1, v0}, Lt0/m;->b(Landroid/view/MenuItem;Ljava/lang/CharSequence;)V

    :cond_122
    :goto_122
    iget-object v0, p0, Ln/f$b;->B:Ljava/lang/CharSequence;

    if-eqz v1, :cond_12d

    move-object v3, p1

    check-cast v3, Ln0/b;

    invoke-interface {v3, v0}, Ln0/b;->setTooltipText(Ljava/lang/CharSequence;)Ln0/b;

    goto :goto_134

    :cond_12d
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v2, :cond_134

    invoke-static {p1, v0}, Lt0/m;->f(Landroid/view/MenuItem;Ljava/lang/CharSequence;)V

    :cond_134
    :goto_134
    iget-char v0, p0, Ln/f$b;->n:C

    iget v3, p0, Ln/f$b;->o:I

    if-eqz v1, :cond_141

    move-object v4, p1

    check-cast v4, Ln0/b;

    invoke-interface {v4, v0, v3}, Ln0/b;->setAlphabeticShortcut(CI)Landroid/view/MenuItem;

    goto :goto_148

    :cond_141
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v2, :cond_148

    invoke-static {p1, v0, v3}, Lt0/m;->a(Landroid/view/MenuItem;CI)V

    :cond_148
    :goto_148
    iget-char v0, p0, Ln/f$b;->p:C

    iget v3, p0, Ln/f$b;->q:I

    if-eqz v1, :cond_155

    move-object v4, p1

    check-cast v4, Ln0/b;

    invoke-interface {v4, v0, v3}, Ln0/b;->setNumericShortcut(CI)Landroid/view/MenuItem;

    goto :goto_15c

    :cond_155
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v2, :cond_15c

    invoke-static {p1, v0, v3}, Lt0/m;->e(Landroid/view/MenuItem;CI)V

    :cond_15c
    :goto_15c
    iget-object v0, p0, Ln/f$b;->D:Landroid/graphics/PorterDuff$Mode;

    if-eqz v0, :cond_170

    if-eqz v1, :cond_169

    move-object v3, p1

    check-cast v3, Ln0/b;

    invoke-interface {v3, v0}, Ln0/b;->setIconTintMode(Landroid/graphics/PorterDuff$Mode;)Landroid/view/MenuItem;

    goto :goto_170

    :cond_169
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v2, :cond_170

    invoke-static {p1, v0}, Lt0/m;->d(Landroid/view/MenuItem;Landroid/graphics/PorterDuff$Mode;)V

    :cond_170
    :goto_170
    iget-object v0, p0, Ln/f$b;->C:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_183

    if-eqz v1, :cond_17c

    check-cast p1, Ln0/b;

    invoke-interface {p1, v0}, Ln0/b;->setIconTintList(Landroid/content/res/ColorStateList;)Landroid/view/MenuItem;

    goto :goto_183

    :cond_17c
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v2, :cond_183

    invoke-static {p1, v0}, Lt0/m;->c(Landroid/view/MenuItem;Landroid/content/res/ColorStateList;)V

    :cond_183
    :goto_183
    return-void
.end method
