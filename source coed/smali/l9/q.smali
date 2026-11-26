###### Class l9.q (l9.q)
.class public final Ll9/q;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:Ll9/k;

.field public final c:[[I

.field public final d:[Ll9/k;

.field public final e:Ll9/p;

.field public final f:Ll9/p;

.field public final g:Ll9/p;

.field public final h:Ll9/p;


# direct methods
.method public constructor <init>(Ll9/q$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Ll9/q$a;->a:I

    iput v0, p0, Ll9/q;->a:I

    iget-object v0, p1, Ll9/q$a;->b:Ll9/k;

    iput-object v0, p0, Ll9/q;->b:Ll9/k;

    iget-object v0, p1, Ll9/q$a;->c:[[I

    iput-object v0, p0, Ll9/q;->c:[[I

    iget-object v0, p1, Ll9/q$a;->d:[Ll9/k;

    iput-object v0, p0, Ll9/q;->d:[Ll9/k;

    iget-object v0, p1, Ll9/q$a;->e:Ll9/p;

    iput-object v0, p0, Ll9/q;->e:Ll9/p;

    iget-object v0, p1, Ll9/q$a;->f:Ll9/p;

    iput-object v0, p0, Ll9/q;->f:Ll9/p;

    iget-object v0, p1, Ll9/q$a;->g:Ll9/p;

    iput-object v0, p0, Ll9/q;->g:Ll9/p;

    iget-object p1, p1, Ll9/q$a;->h:Ll9/p;

    iput-object p1, p0, Ll9/q;->h:Ll9/p;

    return-void
.end method

.method public static a(Ll9/q$a;Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    :cond_6
    :goto_6
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    if-eq v2, v1, :cond_7c

    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    if-ge v3, v0, :cond_15

    const/4 v4, 0x3

    if-eq v2, v4, :cond_7c

    :cond_15
    const/4 v4, 0x2

    if-ne v2, v4, :cond_6

    if-gt v3, v0, :cond_6

    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "item"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    goto :goto_6

    :cond_27
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget-object v3, Ln8/a;->u:[I

    const/4 v4, 0x0

    if-nez p4, :cond_35

    invoke-virtual {v2, p3, v3}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v2

    goto :goto_39

    :cond_35
    invoke-virtual {p4, p3, v3, v4, v4}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v2

    :goto_39
    invoke-virtual {v2, v4, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    invoke-virtual {v2, v1, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    invoke-static {p1, v3, v5}, Ll9/k;->a(Landroid/content/Context;II)Ll9/k$a;

    move-result-object v3

    invoke-virtual {v3}, Ll9/k$a;->a()Ll9/k;

    move-result-object v3

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    invoke-interface {p3}, Landroid/util/AttributeSet;->getAttributeCount()I

    move-result v2

    new-array v5, v2, [I

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_54
    if-ge v6, v2, :cond_74

    invoke-interface {p3, v6}, Landroid/util/AttributeSet;->getAttributeNameResource(I)I

    move-result v8

    const v9, 0x7f04051f

    if-eq v8, v9, :cond_71

    const v9, 0x7f04052a

    if-eq v8, v9, :cond_71

    add-int/lit8 v9, v7, 0x1

    invoke-interface {p3, v6, v4}, Landroid/util/AttributeSet;->getAttributeBooleanValue(IZ)Z

    move-result v10

    if-eqz v10, :cond_6d

    goto :goto_6e

    :cond_6d
    neg-int v8, v8

    :goto_6e
    aput v8, v5, v7

    move v7, v9

    :cond_71
    add-int/lit8 v6, v6, 0x1

    goto :goto_54

    :cond_74
    invoke-static {v5, v7}, Landroid/util/StateSet;->trimStateSet([II)[I

    move-result-object v2

    invoke-virtual {p0, v2, v3}, Ll9/q$a;->a([ILl9/k;)V

    goto :goto_6

    :cond_7c
    return-void
.end method

.method public static b(Landroid/content/Context;Landroid/content/res/TypedArray;I)Ll9/q;
    .registers 8

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_9

    goto :goto_19

    :cond_9
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "xml"

    invoke-static {v0, v1}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    :goto_19
    return-object p2

    :cond_1a
    new-instance v0, Ll9/q$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0}, Ll9/q$a;->b()V

    :try_start_22
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1
    :try_end_2a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_22 .. :try_end_2a} :catch_68
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_2a} :catch_68
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_22 .. :try_end_2a} :catch_68

    :try_start_2a
    invoke-static {p1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v1

    :goto_2e
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_39

    const/4 v4, 0x1

    if-eq v2, v4, :cond_39

    goto :goto_2e

    :cond_39
    if-ne v2, v3, :cond_55

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "selector"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-static {v0, p0, p1, v1, v2}, Ll9/q;->a(Ll9/q$a;Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    :try_end_4e
    .catchall {:try_start_2a .. :try_end_4e} :catchall_4f

    goto :goto_51

    :catchall_4f
    move-exception p0

    goto :goto_5d

    :cond_51
    :goto_51
    :try_start_51
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_54
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_51 .. :try_end_54} :catch_68
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_54} :catch_68
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_51 .. :try_end_54} :catch_68

    goto :goto_6b

    :cond_55
    :try_start_55
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "No start tag found"

    invoke-direct {p0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5d
    .catchall {:try_start_55 .. :try_end_5d} :catchall_4f

    :goto_5d
    if-eqz p1, :cond_67

    :try_start_5f
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_63

    goto :goto_67

    :catchall_63
    move-exception p1

    :try_start_64
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_67
    :goto_67
    throw p0
    :try_end_68
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_64 .. :try_end_68} :catch_68
    .catch Ljava/io/IOException; {:try_start_64 .. :try_end_68} :catch_68
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_64 .. :try_end_68} :catch_68

    :catch_68
    invoke-virtual {v0}, Ll9/q$a;->b()V

    :goto_6b
    iget p0, v0, Ll9/q$a;->a:I

    if-nez p0, :cond_70

    goto :goto_75

    :cond_70
    new-instance p2, Ll9/q;

    invoke-direct {p2, v0}, Ll9/q;-><init>(Ll9/q$a;)V

    :goto_75
    return-object p2
.end method


# virtual methods
.method public final c()Ll9/k;
    .registers 6

    iget-object v0, p0, Ll9/q;->b:Ll9/k;

    iget-object v1, p0, Ll9/q;->h:Ll9/p;

    iget-object v2, p0, Ll9/q;->g:Ll9/p;

    iget-object v3, p0, Ll9/q;->f:Ll9/p;

    iget-object v4, p0, Ll9/q;->e:Ll9/p;

    if-nez v4, :cond_13

    if-nez v3, :cond_13

    if-nez v2, :cond_13

    if-nez v1, :cond_13

    return-object v0

    :cond_13
    invoke-virtual {v0}, Ll9/k;->g()Ll9/k$a;

    move-result-object v0

    if-eqz v4, :cond_1d

    iget-object v4, v4, Ll9/p;->b:Ll9/d;

    iput-object v4, v0, Ll9/k$a;->e:Ll9/d;

    :cond_1d
    if-eqz v3, :cond_23

    iget-object v3, v3, Ll9/p;->b:Ll9/d;

    iput-object v3, v0, Ll9/k$a;->f:Ll9/d;

    :cond_23
    if-eqz v2, :cond_29

    iget-object v2, v2, Ll9/p;->b:Ll9/d;

    iput-object v2, v0, Ll9/k$a;->h:Ll9/d;

    :cond_29
    if-eqz v1, :cond_2f

    iget-object v1, v1, Ll9/p;->b:Ll9/d;

    iput-object v1, v0, Ll9/k$a;->g:Ll9/d;

    :cond_2f
    invoke-virtual {v0}, Ll9/k$a;->a()Ll9/k;

    move-result-object v0

    return-object v0
.end method

.method public final d()Z
    .registers 3

    iget v0, p0, Ll9/q;->a:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_2b

    iget-object v0, p0, Ll9/q;->e:Ll9/p;

    if-eqz v0, :cond_e

    iget v0, v0, Ll9/p;->a:I

    if-le v0, v1, :cond_e

    goto :goto_2b

    :cond_e
    iget-object v0, p0, Ll9/q;->f:Ll9/p;

    if-eqz v0, :cond_17

    iget v0, v0, Ll9/p;->a:I

    if-le v0, v1, :cond_17

    goto :goto_2b

    :cond_17
    iget-object v0, p0, Ll9/q;->g:Ll9/p;

    if-eqz v0, :cond_20

    iget v0, v0, Ll9/p;->a:I

    if-le v0, v1, :cond_20

    goto :goto_2b

    :cond_20
    iget-object v0, p0, Ll9/q;->h:Ll9/p;

    if-eqz v0, :cond_29

    iget v0, v0, Ll9/p;->a:I

    if-le v0, v1, :cond_29

    goto :goto_2b

    :cond_29
    const/4 v0, 0x0

    return v0

    :cond_2b
    :goto_2b
    return v1
.end method

###### Class l9.q.a (l9.q$a)
.class public final Ll9/q$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:Ll9/k;

.field public c:[[I

.field public d:[Ll9/k;

.field public e:Ll9/p;

.field public f:Ll9/p;

.field public g:Ll9/p;

.field public h:Ll9/p;


# direct methods
.method public constructor <init>(Ll9/k;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Ll9/q$a;->b()V

    sget-object v0, Landroid/util/StateSet;->WILD_CARD:[I

    invoke-virtual {p0, v0, p1}, Ll9/q$a;->a([ILl9/k;)V

    return-void
.end method


# virtual methods
.method public final a([ILl9/k;)V
    .registers 8

    iget v0, p0, Ll9/q$a;->a:I

    if-eqz v0, :cond_7

    array-length v1, p1

    if-nez v1, :cond_9

    :cond_7
    iput-object p2, p0, Ll9/q$a;->b:Ll9/k;

    :cond_9
    iget-object v1, p0, Ll9/q$a;->c:[[I

    array-length v2, v1

    if-lt v0, v2, :cond_21

    add-int/lit8 v2, v0, 0xa

    new-array v3, v2, [[I

    const/4 v4, 0x0

    invoke-static {v1, v4, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v3, p0, Ll9/q$a;->c:[[I

    new-array v1, v2, [Ll9/k;

    iget-object v2, p0, Ll9/q$a;->d:[Ll9/k;

    invoke-static {v2, v4, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Ll9/q$a;->d:[Ll9/k;

    :cond_21
    iget-object v0, p0, Ll9/q$a;->c:[[I

    iget v1, p0, Ll9/q$a;->a:I

    aput-object p1, v0, v1

    iget-object p1, p0, Ll9/q$a;->d:[Ll9/k;

    aput-object p2, p1, v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ll9/q$a;->a:I

    return-void
.end method

.method public final b()V
    .registers 3

    new-instance v0, Ll9/k;

    invoke-direct {v0}, Ll9/k;-><init>()V

    iput-object v0, p0, Ll9/q$a;->b:Ll9/k;

    const/16 v0, 0xa

    new-array v1, v0, [[I

    iput-object v1, p0, Ll9/q$a;->c:[[I

    new-array v0, v0, [Ll9/k;

    iput-object v0, p0, Ll9/q$a;->d:[Ll9/k;

    return-void
.end method
