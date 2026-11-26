###### Class com.google.android.material.button.MaterialButtonGroup (com.google.android.material.button.MaterialButtonGroup)
.class public Lcom/google/android/material/button/MaterialButtonGroup;
.super Landroid/widget/LinearLayout;


# static fields
.field public static final synthetic k:I


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Ljava/util/ArrayList;

.field public final c:Lcom/google/android/material/button/MaterialButtonGroup$a;

.field public final d:Lt8/a;

.field public e:[Ljava/lang/Integer;

.field public f:Ll9/p;

.field public g:Ll9/q;

.field public h:I

.field public i:Ll9/r;

.field public j:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const v0, 0x7f0403f4

    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/material/button/MaterialButtonGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 14

    const v0, 0x7f1405b6

    invoke-static {p1, p2, p3, v0}, Lo9/a;->a(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->a:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->b:Ljava/util/ArrayList;

    new-instance p1, Lcom/google/android/material/button/MaterialButtonGroup$a;

    invoke-direct {p1, p0}, Lcom/google/android/material/button/MaterialButtonGroup$a;-><init>(Lcom/google/android/material/button/MaterialButtonGroup;)V

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->c:Lcom/google/android/material/button/MaterialButtonGroup$a;

    new-instance p1, Lt8/a;

    invoke-direct {p1, p0}, Lt8/a;-><init>(Lcom/google/android/material/button/MaterialButtonGroup;)V

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->d:Lt8/a;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v7, 0x0

    new-array v6, v7, [I

    sget-object v3, Ln8/a;->n:[I

    const v5, 0x7f1405b6

    move-object v2, p2

    move v4, p3

    invoke-static/range {v1 .. v6}, Ld9/i;->d(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;

    move-result-object p2

    const/4 p3, 0x2

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    const-string v2, "No start tag found"

    const-string v3, "selector"

    const-string v4, "xml"

    const/4 v5, 0x0

    if-eqz v0, :cond_b2

    invoke-virtual {p2, p3, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-nez v0, :cond_51

    :catch_4f
    :goto_4f
    move-object v0, v5

    goto :goto_b0

    :cond_51
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_60

    goto :goto_4f

    :cond_60
    :try_start_60
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v6
    :try_end_68
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_60 .. :try_end_68} :catch_4f
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_68} :catch_4f
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_60 .. :try_end_68} :catch_4f

    :try_start_68
    new-instance v0, Ll9/r;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v8, 0xa

    new-array v9, v8, [[I

    iput-object v9, v0, Ll9/r;->c:[[I

    new-array v8, v8, [Ll9/r$a;

    iput-object v8, v0, Ll9/r;->d:[Ll9/r$a;

    invoke-static {v6}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v8

    :goto_7b
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v9

    if-eq v9, p3, :cond_84

    if-eq v9, p1, :cond_84

    goto :goto_7b

    :cond_84
    if-ne v9, p3, :cond_9f

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9b

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v9

    invoke-virtual {v0, v1, v6, v8, v9}, Ll9/r;->a(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    :try_end_97
    .catchall {:try_start_68 .. :try_end_97} :catchall_98

    goto :goto_9b

    :catchall_98
    move-exception v0

    move-object v8, v0

    goto :goto_a5

    :cond_9b
    :goto_9b
    :try_start_9b
    invoke-interface {v6}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_9e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_9b .. :try_end_9e} :catch_4f
    .catch Ljava/io/IOException; {:try_start_9b .. :try_end_9e} :catch_4f
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_9b .. :try_end_9e} :catch_4f

    goto :goto_b0

    :cond_9f
    :try_start_9f
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a5
    .catchall {:try_start_9f .. :try_end_a5} :catchall_98

    :goto_a5
    if-eqz v6, :cond_af

    :try_start_a7
    invoke-interface {v6}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_ab

    goto :goto_af

    :catchall_ab
    move-exception v0

    :try_start_ac
    invoke-virtual {v8, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_af
    :goto_af
    throw v8
    :try_end_b0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_ac .. :try_end_b0} :catch_4f
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_b0} :catch_4f
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_ac .. :try_end_b0} :catch_4f

    :goto_b0
    iput-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->i:Ll9/r;

    :cond_b2
    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v6

    if-eqz v6, :cond_e3

    invoke-static {v1, p2, v0}, Ll9/q;->b(Landroid/content/Context;Landroid/content/res/TypedArray;I)Ll9/q;

    move-result-object v6

    iput-object v6, p0, Lcom/google/android/material/button/MaterialButtonGroup;->g:Ll9/q;

    if-nez v6, :cond_e3

    new-instance v6, Ll9/q$a;

    invoke-virtual {p2, v0, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    const/4 v8, 0x5

    invoke-virtual {p2, v8, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v8

    invoke-static {v1, v0, v8}, Ll9/k;->a(Landroid/content/Context;II)Ll9/k$a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/k$a;->a()Ll9/k;

    move-result-object v0

    invoke-direct {v6, v0}, Ll9/q$a;-><init>(Ll9/k;)V

    iget v0, v6, Ll9/q$a;->a:I

    if-nez v0, :cond_dc

    goto :goto_e1

    :cond_dc
    new-instance v5, Ll9/q;

    invoke-direct {v5, v6}, Ll9/q;-><init>(Ll9/q$a;)V

    :goto_e1
    iput-object v5, p0, Lcom/google/android/material/button/MaterialButtonGroup;->g:Ll9/q;

    :cond_e3
    const/4 v0, 0x3

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5

    if-eqz v5, :cond_163

    new-instance v5, Ll9/a;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Ll9/a;-><init>(F)V

    invoke-virtual {p2, v0, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    if-nez v6, :cond_ff

    invoke-static {p2, v0, v5}, Ll9/k;->d(Landroid/content/res/TypedArray;ILl9/d;)Ll9/d;

    move-result-object p3

    invoke-static {p3}, Ll9/p;->b(Ll9/d;)Ll9/p;

    move-result-object p3

    goto :goto_161

    :cond_ff
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8, v6}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_116

    invoke-static {p2, v0, v5}, Ll9/k;->d(Landroid/content/res/TypedArray;ILl9/d;)Ll9/d;

    move-result-object p3

    invoke-static {p3}, Ll9/p;->b(Ll9/d;)Ll9/p;

    move-result-object p3

    goto :goto_161

    :cond_116
    :try_start_116
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v4
    :try_end_11e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_116 .. :try_end_11e} :catch_15d
    .catch Ljava/io/IOException; {:try_start_116 .. :try_end_11e} :catch_15d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_116 .. :try_end_11e} :catch_15d

    :try_start_11e
    new-instance v0, Ll9/p;

    invoke-direct {v0}, Ll9/p;-><init>()V

    invoke-static {v4}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v6

    :goto_127
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v8

    if-eq v8, p3, :cond_130

    if-eq v8, p1, :cond_130

    goto :goto_127

    :cond_130
    if-ne v8, p3, :cond_14c

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_147

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p3

    invoke-virtual {v0, v1, v4, v6, p3}, Ll9/p;->d(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    :try_end_143
    .catchall {:try_start_11e .. :try_end_143} :catchall_144

    goto :goto_147

    :catchall_144
    move-exception v0

    move-object p3, v0

    goto :goto_152

    :cond_147
    :goto_147
    :try_start_147
    invoke-interface {v4}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_14a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_147 .. :try_end_14a} :catch_15d
    .catch Ljava/io/IOException; {:try_start_147 .. :try_end_14a} :catch_15d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_147 .. :try_end_14a} :catch_15d

    move-object p3, v0

    goto :goto_161

    :cond_14c
    :try_start_14c
    new-instance p3, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-direct {p3, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_152
    .catchall {:try_start_14c .. :try_end_152} :catchall_144

    :goto_152
    if-eqz v4, :cond_15c

    :try_start_154
    invoke-interface {v4}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_157
    .catchall {:try_start_154 .. :try_end_157} :catchall_158

    goto :goto_15c

    :catchall_158
    move-exception v0

    :try_start_159
    invoke-virtual {p3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_15c
    :goto_15c
    throw p3
    :try_end_15d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_159 .. :try_end_15d} :catch_15d
    .catch Ljava/io/IOException; {:try_start_159 .. :try_end_15d} :catch_15d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_159 .. :try_end_15d} :catch_15d

    :catch_15d
    invoke-static {v5}, Ll9/p;->b(Ll9/d;)Ll9/p;

    move-result-object p3

    :goto_161
    iput-object p3, p0, Lcom/google/android/material/button/MaterialButtonGroup;->f:Ll9/p;

    :cond_163
    invoke-virtual {p2, p1, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/google/android/material/button/MaterialButtonGroup;->h:I

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setChildrenDrawingOrderEnabled(Z)V

    invoke-virtual {p2, v7, p1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/button/MaterialButtonGroup;->setEnabled(Z)V

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private getFirstVisibleChildIndex()I
    .registers 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_11

    invoke-virtual {p0, v1}, Lcom/google/android/material/button/MaterialButtonGroup;->c(I)Z

    move-result v2

    if-eqz v2, :cond_e

    return v1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_11
    const/4 v0, -0x1

    return v0
.end method

.method private getLastVisibleChildIndex()I
    .registers 3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_12

    invoke-virtual {p0, v0}, Lcom/google/android/material/button/MaterialButtonGroup;->c(I)Z

    move-result v1

    if-eqz v1, :cond_f

    return v0

    :cond_f
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_12
    const/4 v0, -0x1

    return v0
.end method

.method private setGeneratedIdIfNeeded(Lcom/google/android/material/button/MaterialButton;)V
    .registers 4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_e

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setId(I)V

    :cond_e
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 10

    invoke-direct {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->getFirstVisibleChildIndex()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    goto/16 :goto_a0

    :cond_9
    add-int/lit8 v2, v0, 0x1

    :goto_b
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ge v2, v3, :cond_76

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/button/MaterialButton;

    add-int/lit8 v6, v2, -0x1

    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/button/MaterialButton;

    iget v7, p0, Lcom/google/android/material/button/MaterialButtonGroup;->h:I

    if-gtz v7, :cond_38

    invoke-virtual {v3}, Lcom/google/android/material/button/MaterialButton;->getStrokeWidth()I

    move-result v7

    invoke-virtual {v6}, Lcom/google/android/material/button/MaterialButton;->getStrokeWidth()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v3, v4}, Lcom/google/android/material/button/MaterialButton;->setShouldDrawSurfaceColorStroke(Z)V

    invoke-virtual {v6, v4}, Lcom/google/android/material/button/MaterialButton;->setShouldDrawSurfaceColorStroke(Z)V

    goto :goto_3f

    :cond_38
    invoke-virtual {v3, v5}, Lcom/google/android/material/button/MaterialButton;->setShouldDrawSurfaceColorStroke(Z)V

    invoke-virtual {v6, v5}, Lcom/google/android/material/button/MaterialButton;->setShouldDrawSurfaceColorStroke(Z)V

    const/4 v7, 0x0

    :goto_3f
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v6, v4, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v6, :cond_4a

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    goto :goto_54

    :cond_4a
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget v8, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-direct {v6, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v4, v6

    :goto_54
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v6

    if-nez v6, :cond_66

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget v6, p0, Lcom/google/android/material/button/MaterialButtonGroup;->h:I

    sub-int/2addr v6, v7

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    goto :goto_70

    :cond_66
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget v6, p0, Lcom/google/android/material/button/MaterialButtonGroup;->h:I

    sub-int/2addr v6, v7

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    :goto_70
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_76
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-eqz v2, :cond_a0

    if-ne v0, v1, :cond_7f

    goto :goto_a0

    :cond_7f
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v1

    if-ne v1, v4, :cond_96

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-void

    :cond_96
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_a0
    :goto_a0
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 5

    instance-of v0, p1, Lcom/google/android/material/button/MaterialButton;

    if-nez v0, :cond_c

    const-string p1, "MButtonGroup"

    const-string p2, "Child views must be of type MaterialButton."

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->d()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    invoke-super {p0, p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    invoke-direct {p0, p1}, Lcom/google/android/material/button/MaterialButtonGroup;->setGeneratedIdIfNeeded(Lcom/google/android/material/button/MaterialButton;)V

    iget-object p2, p0, Lcom/google/android/material/button/MaterialButtonGroup;->c:Lcom/google/android/material/button/MaterialButtonGroup$a;

    invoke-virtual {p1, p2}, Lcom/google/android/material/button/MaterialButton;->setOnPressedChangeListenerInternal(Lcom/google/android/material/button/MaterialButton$c;)V

    iget-object p2, p0, Lcom/google/android/material/button/MaterialButtonGroup;->a:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/google/android/material/button/MaterialButton;->getShapeAppearanceModel()Ll9/k;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/google/android/material/button/MaterialButtonGroup;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/google/android/material/button/MaterialButton;->getStateListShapeAppearanceModel()Ll9/q;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final b()V
    .registers 13

    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->i:Ll9/r;

    if-eqz v0, :cond_e4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_e4

    :cond_c
    invoke-direct {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->getFirstVisibleChildIndex()I

    move-result v0

    invoke-direct {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->getLastVisibleChildIndex()I

    move-result v1

    const v2, 0x7fffffff

    move v3, v0

    :goto_18
    if-gt v3, v1, :cond_ba

    invoke-virtual {p0, v3}, Lcom/google/android/material/button/MaterialButtonGroup;->c(I)Z

    move-result v4

    if-nez v4, :cond_22

    goto/16 :goto_b6

    :cond_22
    invoke-virtual {p0, v3}, Lcom/google/android/material/button/MaterialButtonGroup;->c(I)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_ac

    iget-object v4, p0, Lcom/google/android/material/button/MaterialButtonGroup;->i:Ll9/r;

    if-nez v4, :cond_2f

    goto/16 :goto_ac

    :cond_2f
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/button/MaterialButton;

    iget-object v6, p0, Lcom/google/android/material/button/MaterialButtonGroup;->i:Ll9/r;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    neg-int v7, v4

    const/4 v8, 0x0

    :goto_3d
    iget v9, v6, Ll9/r;->a:I

    if-ge v8, v9, :cond_66

    iget-object v9, v6, Ll9/r;->d:[Ll9/r$a;

    aget-object v9, v9, v8

    iget-object v9, v9, Ll9/r$a;->a:Ll9/r$b;

    iget-object v10, v9, Ll9/r$b;->a:Ll9/r$c;

    iget v9, v9, Ll9/r$b;->b:F

    sget-object v11, Ll9/r$c;->b:Ll9/r$c;

    if-ne v10, v11, :cond_56

    int-to-float v7, v7

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v7

    :goto_54
    float-to-int v7, v7

    goto :goto_63

    :cond_56
    sget-object v11, Ll9/r$c;->a:Ll9/r$c;

    if-ne v10, v11, :cond_63

    int-to-float v7, v7

    int-to-float v10, v4

    mul-float v10, v10, v9

    invoke-static {v7, v10}, Ljava/lang/Math;->max(FF)F

    move-result v7

    goto :goto_54

    :cond_63
    :goto_63
    add-int/lit8 v8, v8, 0x1

    goto :goto_3d

    :cond_66
    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v6, v3, -0x1

    :goto_6c
    const/4 v7, 0x0

    if-ltz v6, :cond_7f

    invoke-virtual {p0, v6}, Lcom/google/android/material/button/MaterialButtonGroup;->c(I)Z

    move-result v8

    if-eqz v8, :cond_7c

    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/button/MaterialButton;

    goto :goto_80

    :cond_7c
    add-int/lit8 v6, v6, -0x1

    goto :goto_6c

    :cond_7f
    move-object v6, v7

    :goto_80
    if-nez v6, :cond_84

    const/4 v6, 0x0

    goto :goto_88

    :cond_84
    invoke-virtual {v6}, Lcom/google/android/material/button/MaterialButton;->getAllowedWidthDecrease()I

    move-result v6

    :goto_88
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    add-int/lit8 v9, v3, 0x1

    :goto_8e
    if-ge v9, v8, :cond_a0

    invoke-virtual {p0, v9}, Lcom/google/android/material/button/MaterialButtonGroup;->c(I)Z

    move-result v10

    if-eqz v10, :cond_9d

    invoke-virtual {p0, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/google/android/material/button/MaterialButton;

    goto :goto_a0

    :cond_9d
    add-int/lit8 v9, v9, 0x1

    goto :goto_8e

    :cond_a0
    :goto_a0
    if-nez v7, :cond_a3

    goto :goto_a7

    :cond_a3
    invoke-virtual {v7}, Lcom/google/android/material/button/MaterialButton;->getAllowedWidthDecrease()I

    move-result v5

    :goto_a7
    add-int/2addr v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    :cond_ac
    :goto_ac
    if-eq v3, v0, :cond_b2

    if-eq v3, v1, :cond_b2

    div-int/lit8 v5, v5, 0x2

    :cond_b2
    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_b6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_18

    :cond_ba
    move v3, v0

    :goto_bb
    if-gt v3, v1, :cond_e4

    invoke-virtual {p0, v3}, Lcom/google/android/material/button/MaterialButtonGroup;->c(I)Z

    move-result v4

    if-nez v4, :cond_c4

    goto :goto_e1

    :cond_c4
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/button/MaterialButton;

    iget-object v5, p0, Lcom/google/android/material/button/MaterialButtonGroup;->i:Ll9/r;

    invoke-virtual {v4, v5}, Lcom/google/android/material/button/MaterialButton;->setSizeChange(Ll9/r;)V

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/button/MaterialButton;

    if-eq v3, v0, :cond_dd

    if-ne v3, v1, :cond_da

    goto :goto_dd

    :cond_da
    mul-int/lit8 v5, v2, 0x2

    goto :goto_de

    :cond_dd
    :goto_dd
    move v5, v2

    :goto_de
    invoke-virtual {v4, v5}, Lcom/google/android/material/button/MaterialButton;->setWidthChangeMax(I)V

    :goto_e1
    add-int/lit8 v3, v3, 0x1

    goto :goto_bb

    :cond_e4
    :goto_e4
    return-void
.end method

.method public final c(I)Z
    .registers 3

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public final d()V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1e

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/button/MaterialButton;

    iget-object v2, v1, Lcom/google/android/material/button/MaterialButton;->v:Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_1b

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/google/android/material/button/MaterialButton;->v:Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, -0x40800000    # -1.0f

    iput v2, v1, Lcom/google/android/material/button/MaterialButton;->s:F

    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1e
    return-void
.end method

.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 8

    new-instance v0, Ljava/util/TreeMap;

    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->d:Lt8/a;

    invoke-direct {v0, v1}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v1, :cond_1f

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/button/MaterialButton;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_1f
    invoke-virtual {v0}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Integer;

    invoke-interface {v0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Integer;

    iput-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->e:[Ljava/lang/Integer;

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final e()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/android/material/button/MaterialButtonGroup;->f:Ll9/p;

    if-nez v1, :cond_a

    iget-object v1, v0, Lcom/google/android/material/button/MaterialButtonGroup;->g:Ll9/q;

    if-eqz v1, :cond_103

    :cond_a
    iget-boolean v1, v0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    if-nez v1, :cond_10

    goto/16 :goto_103

    :cond_10
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    invoke-direct {v0}, Lcom/google/android/material/button/MaterialButtonGroup;->getFirstVisibleChildIndex()I

    move-result v3

    invoke-direct {v0}, Lcom/google/android/material/button/MaterialButtonGroup;->getLastVisibleChildIndex()I

    move-result v4

    const/4 v5, 0x0

    :goto_20
    if-ge v5, v2, :cond_103

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    const/16 v8, 0x8

    if-ne v7, v8, :cond_32

    goto/16 :goto_ff

    :cond_32
    if-ne v5, v3, :cond_36

    const/4 v8, 0x1

    goto :goto_37

    :cond_36
    const/4 v8, 0x0

    :goto_37
    if-ne v5, v4, :cond_3b

    const/4 v9, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v9, 0x0

    :goto_3c
    iget-object v10, v0, Lcom/google/android/material/button/MaterialButtonGroup;->g:Ll9/q;

    if-eqz v10, :cond_45

    if-nez v8, :cond_4d

    if-eqz v9, :cond_45

    goto :goto_4d

    :cond_45
    iget-object v10, v0, Lcom/google/android/material/button/MaterialButtonGroup;->b:Ljava/util/ArrayList;

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ll9/q;

    :cond_4d
    :goto_4d
    if-nez v10, :cond_5d

    new-instance v10, Ll9/q$a;

    iget-object v11, v0, Lcom/google/android/material/button/MaterialButtonGroup;->a:Ljava/util/ArrayList;

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ll9/k;

    invoke-direct {v10, v11}, Ll9/q$a;-><init>(Ll9/k;)V

    goto :goto_93

    :cond_5d
    new-instance v11, Ll9/q$a;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    iget v12, v10, Ll9/q;->a:I

    iput v12, v11, Ll9/q$a;->a:I

    iget-object v13, v10, Ll9/q;->b:Ll9/k;

    iput-object v13, v11, Ll9/q$a;->b:Ll9/k;

    iget-object v13, v10, Ll9/q;->c:[[I

    array-length v14, v13

    new-array v14, v14, [[I

    iput-object v14, v11, Ll9/q$a;->c:[[I

    iget-object v15, v10, Ll9/q;->d:[Ll9/k;

    array-length v7, v15

    new-array v7, v7, [Ll9/k;

    iput-object v7, v11, Ll9/q$a;->d:[Ll9/k;

    invoke-static {v13, v1, v14, v1, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v7, v11, Ll9/q$a;->d:[Ll9/k;

    iget v12, v11, Ll9/q$a;->a:I

    invoke-static {v15, v1, v7, v1, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v7, v10, Ll9/q;->e:Ll9/p;

    iput-object v7, v11, Ll9/q$a;->e:Ll9/p;

    iget-object v7, v10, Ll9/q;->f:Ll9/p;

    iput-object v7, v11, Ll9/q$a;->f:Ll9/p;

    iget-object v7, v10, Ll9/q;->g:Ll9/p;

    iput-object v7, v11, Ll9/q$a;->g:Ll9/p;

    iget-object v7, v10, Ll9/q;->h:Ll9/p;

    iput-object v7, v11, Ll9/q$a;->h:Ll9/p;

    move-object v10, v11

    :goto_93
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v7

    if-nez v7, :cond_9b

    const/4 v7, 0x1

    goto :goto_9c

    :cond_9b
    const/4 v7, 0x0

    :goto_9c
    invoke-virtual {v0}, Landroid/view/View;->getLayoutDirection()I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :cond_a5

    const/4 v12, 0x1

    goto :goto_a6

    :cond_a5
    const/4 v12, 0x0

    :goto_a6
    if-eqz v7, :cond_bf

    if-eqz v8, :cond_ac

    const/4 v7, 0x5

    goto :goto_ad

    :cond_ac
    const/4 v7, 0x0

    :goto_ad
    if-eqz v9, :cond_b1

    or-int/lit8 v7, v7, 0xa

    :cond_b1
    if-eqz v12, :cond_c8

    and-int/lit8 v8, v7, 0x5

    and-int/lit8 v7, v7, 0xa

    const/16 v16, 0x1

    shl-int/lit8 v8, v8, 0x1

    shr-int/lit8 v7, v7, 0x1

    or-int/2addr v7, v8

    goto :goto_c8

    :cond_bf
    if-eqz v8, :cond_c3

    const/4 v7, 0x3

    goto :goto_c4

    :cond_c3
    const/4 v7, 0x0

    :goto_c4
    if-eqz v9, :cond_c8

    or-int/lit8 v7, v7, 0xc

    :cond_c8
    :goto_c8
    not-int v7, v7

    iget-object v8, v0, Lcom/google/android/material/button/MaterialButtonGroup;->f:Ll9/p;

    or-int/lit8 v9, v7, 0x1

    if-ne v9, v7, :cond_d1

    iput-object v8, v10, Ll9/q$a;->e:Ll9/p;

    :cond_d1
    or-int/lit8 v9, v7, 0x2

    if-ne v9, v7, :cond_d7

    iput-object v8, v10, Ll9/q$a;->f:Ll9/p;

    :cond_d7
    or-int/lit8 v9, v7, 0x4

    if-ne v9, v7, :cond_dd

    iput-object v8, v10, Ll9/q$a;->g:Ll9/p;

    :cond_dd
    or-int/lit8 v9, v7, 0x8

    if-ne v9, v7, :cond_e3

    iput-object v8, v10, Ll9/q$a;->h:Ll9/p;

    :cond_e3
    iget v7, v10, Ll9/q$a;->a:I

    if-nez v7, :cond_e9

    const/4 v7, 0x0

    goto :goto_ee

    :cond_e9
    new-instance v7, Ll9/q;

    invoke-direct {v7, v10}, Ll9/q;-><init>(Ll9/q$a;)V

    :goto_ee
    invoke-virtual {v7}, Ll9/q;->d()Z

    move-result v8

    if-eqz v8, :cond_f8

    invoke-virtual {v6, v7}, Lcom/google/android/material/button/MaterialButton;->setStateListShapeAppearanceModel(Ll9/q;)V

    goto :goto_ff

    :cond_f8
    invoke-virtual {v7}, Ll9/q;->c()Ll9/k;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/google/android/material/button/MaterialButton;->setShapeAppearanceModel(Ll9/k;)V

    :goto_ff
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_20

    :cond_103
    :goto_103
    return-void
.end method

.method public getButtonSizeChange()Ll9/r;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->i:Ll9/r;

    return-object v0
.end method

.method public final getChildDrawingOrder(II)I
    .registers 4

    iget-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->e:[Ljava/lang/Integer;

    if-eqz p1, :cond_f

    array-length v0, p1

    if-lt p2, v0, :cond_8

    goto :goto_f

    :cond_8
    aget-object p1, p1, p2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_f
    :goto_f
    const-string p1, "MButtonGroup"

    const-string v0, "Child order wasn\'t updated"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p2
.end method

.method public getInnerCornerSize()Ll9/d;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->f:Ll9/p;

    iget-object v0, v0, Ll9/p;->b:Ll9/d;

    return-object v0
.end method

.method public getInnerCornerSizeStateList()Ll9/p;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->f:Ll9/p;

    return-object v0
.end method

.method public getShapeAppearance()Ll9/k;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->g:Ll9/q;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Ll9/q;->c()Ll9/k;

    move-result-object v0

    return-object v0
.end method

.method public getSpacing()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->h:I

    return v0
.end method

.method public getStateListShapeAppearance()Ll9/q;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->g:Ll9/q;

    return-object v0
.end method

.method public final onLayout(ZIIII)V
    .registers 6

    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->d()V

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->b()V

    :cond_b
    return-void
.end method

.method public final onMeasure(II)V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->e()V

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->a()V

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public final onViewRemoved(Landroid/view/View;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onViewRemoved(Landroid/view/View;)V

    instance-of v0, p1, Lcom/google/android/material/button/MaterialButton;

    if-eqz v0, :cond_e

    move-object v0, p1

    check-cast v0, Lcom/google/android/material/button/MaterialButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/material/button/MaterialButton;->setOnPressedChangeListenerInternal(Lcom/google/android/material/button/MaterialButton$c;)V

    :cond_e
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    if-ltz p1, :cond_1e

    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_1e
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->e()V

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->d()V

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->a()V

    return-void
.end method

.method public setButtonSizeChange(Ll9/r;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->i:Ll9/r;

    if-eq v0, p1, :cond_f

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->i:Ll9/r;

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->b()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_f
    return-void
.end method

.method public setEnabled(Z)V
    .registers 4

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_16

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {v1, p1}, Landroid/view/View;->setEnabled(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_16
    return-void
.end method

.method public setInnerCornerSize(Ll9/d;)V
    .registers 2

    invoke-static {p1}, Ll9/p;->b(Ll9/d;)Ll9/p;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->f:Ll9/p;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->e()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setInnerCornerSizeStateList(Ll9/p;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->f:Ll9/p;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->e()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setOrientation(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v0

    if-eq v0, p1, :cond_9

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    :cond_9
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-void
.end method

.method public setShapeAppearance(Ll9/k;)V
    .registers 3

    new-instance v0, Ll9/q$a;

    invoke-direct {v0, p1}, Ll9/q$a;-><init>(Ll9/k;)V

    iget p1, v0, Ll9/q$a;->a:I

    if-nez p1, :cond_b

    const/4 p1, 0x0

    goto :goto_10

    :cond_b
    new-instance p1, Ll9/q;

    invoke-direct {p1, v0}, Ll9/q;-><init>(Ll9/q$a;)V

    :goto_10
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->g:Ll9/q;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->e()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setSpacing(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->h:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public setStateListShapeAppearance(Ll9/q;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->g:Ll9/q;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonGroup;->j:Z

    invoke-virtual {p0}, Lcom/google/android/material/button/MaterialButtonGroup;->e()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

###### Class com.google.android.material.button.MaterialButtonGroup.a (com.google.android.material.button.MaterialButtonGroup$a)
.class public final Lcom/google/android/material/button/MaterialButtonGroup$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/material/button/MaterialButton$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/material/button/MaterialButtonGroup;


# direct methods
.method public constructor <init>(Lcom/google/android/material/button/MaterialButtonGroup;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup$a;->a:Lcom/google/android/material/button/MaterialButtonGroup;

    return-void
.end method

###### Class t8.a (t8.a)
.class public final synthetic Lt8/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:Lcom/google/android/material/button/MaterialButtonGroup;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/button/MaterialButtonGroup;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt8/a;->a:Lcom/google/android/material/button/MaterialButtonGroup;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    check-cast p2, Lcom/google/android/material/button/MaterialButton;

    sget v0, Lcom/google/android/material/button/MaterialButtonGroup;->k:I

    iget-boolean v0, p1, Lcom/google/android/material/button/MaterialButton;->o:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-boolean v1, p2, Lcom/google/android/material/button/MaterialButton;->o:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->compareTo(Ljava/lang/Boolean;)I

    move-result v0

    if-eqz v0, :cond_19

    return v0

    :cond_19
    invoke-virtual {p1}, Landroid/view/View;->isPressed()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/View;->isPressed()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->compareTo(Ljava/lang/Boolean;)I

    move-result v0

    if-eqz v0, :cond_30

    return v0

    :cond_30
    iget-object v0, p0, Lt8/a;->a:Lcom/google/android/material/button/MaterialButtonGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method
