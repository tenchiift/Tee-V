###### Class com.google.android.exoplayer2.ui.j (com.google.android.exoplayer2.ui.j)
.class public final Lcom/google/android/exoplayer2/ui/j;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lr6/a$a;)V
    .registers 6

    const v0, -0x800001

    iput v0, p0, Lr6/a$a;->k:F

    const/high16 v0, -0x80000000

    iput v0, p0, Lr6/a$a;->j:I

    iget-object v0, p0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    instance-of v1, v0, Landroid/text/Spanned;

    if-eqz v1, :cond_3e

    instance-of v1, v0, Landroid/text/Spannable;

    if-nez v1, :cond_19

    invoke-static {v0}, Landroid/text/SpannableString;->valueOf(Ljava/lang/CharSequence;)Landroid/text/SpannableString;

    move-result-object v0

    iput-object v0, p0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    :cond_19
    iget-object p0, p0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Landroid/text/Spannable;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    array-length v1, v0

    :goto_2c
    if-ge v2, v1, :cond_3e

    aget-object v3, v0, v2

    instance-of v4, v3, Landroid/text/style/AbsoluteSizeSpan;

    if-nez v4, :cond_38

    instance-of v4, v3, Landroid/text/style/RelativeSizeSpan;

    if-eqz v4, :cond_3b

    :cond_38
    invoke-interface {p0, v3}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    :cond_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    :cond_3e
    return-void
.end method

.method public static b(IFII)F
    .registers 6

    const v0, -0x800001

    cmpl-float v1, p1, v0

    if-nez v1, :cond_8

    goto :goto_10

    :cond_8
    if-eqz p0, :cond_16

    const/4 p3, 0x1

    if-eq p0, p3, :cond_12

    const/4 p2, 0x2

    if-eq p0, p2, :cond_11

    :goto_10
    return v0

    :cond_11
    return p1

    :cond_12
    int-to-float p0, p2

    :goto_13
    mul-float p1, p1, p0

    return p1

    :cond_16
    int-to-float p0, p3

    goto :goto_13
.end method
