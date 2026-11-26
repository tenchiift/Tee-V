###### Class o9.a (o9.a)
.class public final Lo9/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I

.field public static final b:[I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/high16 v0, 0x1010000

    const v1, 0x7f040619

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lo9/a;->a:[I

    const v0, 0x7f040424

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lo9/a;->b:[I

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    .registers 5

    const/4 v0, 0x0

    new-array v0, v0, [I

    invoke-static {p0, p1, p2, p3, v0}, Lo9/a;->b(Landroid/content/Context;Landroid/util/AttributeSet;II[I)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;Landroid/util/AttributeSet;II[I)Landroid/content/Context;
    .registers 11

    const/4 v0, 0x1

    new-array v1, v0, [I

    sget-object v2, Lo9/a;->b:[I

    invoke-virtual {p0, p1, v2, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    aput v4, v1, v3

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    aget v1, v1, v3

    instance-of v2, p0, Ln/c;

    if-eqz v2, :cond_22

    move-object v2, p0

    check-cast v2, Ln/c;

    iget v2, v2, Ln/c;->a:I

    if-ne v2, v1, :cond_22

    const/4 v2, 0x1

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    if-eqz v1, :cond_77

    if-eqz v2, :cond_28

    goto :goto_77

    :cond_28
    new-instance v2, Ln/c;

    invoke-direct {v2, p0, v1}, Ln/c;-><init>(Landroid/content/Context;I)V

    array-length v1, p4

    new-array v4, v1, [I

    array-length v5, p4

    if-lez v5, :cond_47

    invoke-virtual {p0, p1, p4, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    const/4 p3, 0x0

    :goto_38
    array-length v5, p4

    if-ge p3, v5, :cond_44

    invoke-virtual {p2, p3, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    aput v5, v4, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_38

    :cond_44
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    :cond_47
    const/4 p2, 0x0

    :goto_48
    if-ge p2, v1, :cond_58

    aget p3, v4, p2

    if-eqz p3, :cond_55

    invoke-virtual {v2}, Ln/c;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p4

    invoke-virtual {p4, p3, v0}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_55
    add-int/lit8 p2, p2, 0x1

    goto :goto_48

    :cond_58
    sget-object p2, Lo9/a;->a:[I

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, v3, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    invoke-virtual {p0, v0, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz p1, :cond_6c

    goto :goto_6d

    :cond_6c
    move p1, p2

    :goto_6d
    if-eqz p1, :cond_76

    invoke-virtual {v2}, Ln/c;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_76
    return-object v2

    :cond_77
    :goto_77
    return-object p0
.end method
