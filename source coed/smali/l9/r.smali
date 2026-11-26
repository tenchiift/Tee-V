###### Class l9.r (l9.r)
.class public final Ll9/r;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:Ll9/r$a;

.field public c:[[I

.field public d:[Ll9/r$a;


# virtual methods
.method public final a(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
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

    if-eq v2, v1, :cond_ce

    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    if-ge v3, v0, :cond_15

    const/4 v4, 0x3

    if-eq v2, v4, :cond_ce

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

    sget-object v3, Ln8/a;->E:[I

    const/4 v4, 0x0

    if-nez p4, :cond_35

    invoke-virtual {v2, p3, v3}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v2

    goto :goto_39

    :cond_35
    invoke-virtual {p4, p3, v3, v4, v4}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v2

    :goto_39
    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v3

    if-nez v3, :cond_40

    goto :goto_6d

    :cond_40
    iget v5, v3, Landroid/util/TypedValue;->type:I

    const/4 v6, 0x5

    if-ne v5, v6, :cond_5c

    new-instance v5, Ll9/r$b;

    iget v3, v3, Landroid/util/TypedValue;->data:I

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v3

    int-to-float v3, v3

    sget-object v6, Ll9/r$c;->b:Ll9/r$c;

    invoke-direct {v5, v6, v3}, Ll9/r$b;-><init>(Ll9/r$c;F)V

    goto :goto_6e

    :cond_5c
    const/4 v6, 0x6

    if-ne v5, v6, :cond_6d

    new-instance v5, Ll9/r$b;

    sget-object v6, Ll9/r$c;->a:Ll9/r$c;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v3, v7, v7}, Landroid/util/TypedValue;->getFraction(FF)F

    move-result v3

    invoke-direct {v5, v6, v3}, Ll9/r$b;-><init>(Ll9/r$c;F)V

    goto :goto_6e

    :cond_6d
    :goto_6d
    const/4 v5, 0x0

    :goto_6e
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    invoke-interface {p3}, Landroid/util/AttributeSet;->getAttributeCount()I

    move-result v2

    new-array v3, v2, [I

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_79
    if-ge v6, v2, :cond_94

    invoke-interface {p3, v6}, Landroid/util/AttributeSet;->getAttributeNameResource(I)I

    move-result v8

    const v9, 0x7f04069a

    if-eq v8, v9, :cond_91

    add-int/lit8 v9, v7, 0x1

    invoke-interface {p3, v6, v4}, Landroid/util/AttributeSet;->getAttributeBooleanValue(IZ)Z

    move-result v10

    if-eqz v10, :cond_8d

    goto :goto_8e

    :cond_8d
    neg-int v8, v8

    :goto_8e
    aput v8, v3, v7

    move v7, v9

    :cond_91
    add-int/lit8 v6, v6, 0x1

    goto :goto_79

    :cond_94
    invoke-static {v3, v7}, Landroid/util/StateSet;->trimStateSet([II)[I

    move-result-object v2

    new-instance v3, Ll9/r$a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v5, v3, Ll9/r$a;->a:Ll9/r$b;

    iget v5, p0, Ll9/r;->a:I

    if-eqz v5, :cond_a6

    array-length v6, v2

    if-nez v6, :cond_a8

    :cond_a6
    iput-object v3, p0, Ll9/r;->b:Ll9/r$a;

    :cond_a8
    iget-object v6, p0, Ll9/r;->c:[[I

    array-length v7, v6

    if-lt v5, v7, :cond_bf

    add-int/lit8 v7, v5, 0xa

    new-array v8, v7, [[I

    invoke-static {v6, v4, v8, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v8, p0, Ll9/r;->c:[[I

    new-array v6, v7, [Ll9/r$a;

    iget-object v7, p0, Ll9/r;->d:[Ll9/r$a;

    invoke-static {v7, v4, v6, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v6, p0, Ll9/r;->d:[Ll9/r$a;

    :cond_bf
    iget-object v4, p0, Ll9/r;->c:[[I

    iget v5, p0, Ll9/r;->a:I

    aput-object v2, v4, v5

    iget-object v2, p0, Ll9/r;->d:[Ll9/r$a;

    aput-object v3, v2, v5

    add-int/2addr v5, v1

    iput v5, p0, Ll9/r;->a:I

    goto/16 :goto_6

    :cond_ce
    return-void
.end method

###### Class l9.r.a (l9.r$a)
.class public final Ll9/r$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Ll9/r$b;

###### Class l9.r.b (l9.r$b)
.class public final Ll9/r$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Ll9/r$c;

.field public final b:F


# direct methods
.method public constructor <init>(Ll9/r$c;F)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll9/r$b;->a:Ll9/r$c;

    iput p2, p0, Ll9/r$b;->b:F

    return-void
.end method

###### Class l9.r.c (l9.r$c)
.class public final enum Ll9/r$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ll9/r$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Ll9/r$c;

.field public static final enum b:Ll9/r$c;

.field public static final synthetic c:[Ll9/r$c;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Ll9/r$c;

    const-string v1, "PERCENT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ll9/r$c;->a:Ll9/r$c;

    new-instance v1, Ll9/r$c;

    const-string v3, "PIXELS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Ll9/r$c;->b:Ll9/r$c;

    const/4 v3, 0x2

    new-array v3, v3, [Ll9/r$c;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Ll9/r$c;->c:[Ll9/r$c;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Ll9/r$c;
    .registers 2

    const-class v0, Ll9/r$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ll9/r$c;

    return-object p0
.end method

.method public static values()[Ll9/r$c;
    .registers 1

    sget-object v0, Ll9/r$c;->c:[Ll9/r$c;

    invoke-virtual {v0}, [Ll9/r$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ll9/r$c;

    return-object v0
.end method
