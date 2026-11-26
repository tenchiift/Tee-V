###### Class g1.d (g1.d)
.class public final Lg1/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/InputFilter;


# instance fields
.field public final a:Landroid/widget/TextView;

.field public b:Lg1/d$a;


# direct methods
.method public constructor <init>(Landroid/widget/TextView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/d;->a:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .registers 10

    iget-object v0, p0, Lg1/d;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_47

    :cond_9
    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/emoji2/text/d;->b()I

    move-result v1

    if-eqz v1, :cond_48

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1a

    const/4 p2, 0x3

    if-eq v1, p2, :cond_48

    goto :goto_47

    :cond_1a
    if-nez p6, :cond_2b

    if-nez p5, :cond_2b

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result p4

    if-nez p4, :cond_2b

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p4

    if-ne p1, p4, :cond_2b

    goto :goto_47

    :cond_2b
    if-eqz p1, :cond_47

    if-nez p2, :cond_36

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p4

    if-ne p3, p4, :cond_36

    goto :goto_3a

    :cond_36
    invoke-interface {p1, p2, p3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    :goto_3a
    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object p2

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p3

    const/4 p4, 0x0

    invoke-virtual {p2, p1, p4, p3}, Landroidx/emoji2/text/d;->e(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    move-result-object p1

    :cond_47
    :goto_47
    return-object p1

    :cond_48
    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object p2

    iget-object p3, p0, Lg1/d;->b:Lg1/d$a;

    if-nez p3, :cond_57

    new-instance p3, Lg1/d$a;

    invoke-direct {p3, v0, p0}, Lg1/d$a;-><init>(Landroid/widget/TextView;Lg1/d;)V

    iput-object p3, p0, Lg1/d;->b:Lg1/d$a;

    :cond_57
    iget-object p3, p0, Lg1/d;->b:Lg1/d$a;

    invoke-virtual {p2, p3}, Landroidx/emoji2/text/d;->f(Landroidx/emoji2/text/d$f;)V

    return-object p1
.end method

###### Class g1.d.a (g1.d$a)
.class public final Lg1/d$a;
.super Landroidx/emoji2/text/d$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;

.field public final b:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Landroid/widget/TextView;Lg1/d;)V
    .registers 4

    invoke-direct {p0}, Landroidx/emoji2/text/d$f;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lg1/d$a;->a:Ljava/lang/ref/WeakReference;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lg1/d$a;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 7

    iget-object v0, p0, Lg1/d$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lg1/d$a;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/text/InputFilter;

    if-eqz v1, :cond_6d

    if-nez v0, :cond_15

    goto :goto_6d

    :cond_15
    invoke-virtual {v0}, Landroid/widget/TextView;->getFilters()[Landroid/text/InputFilter;

    move-result-object v2

    if-nez v2, :cond_1c

    goto :goto_6d

    :cond_1c
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1e
    array-length v5, v2

    if-ge v4, v5, :cond_6d

    aget-object v5, v2, v4

    if-ne v5, v1, :cond_6a

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_6d

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object v2

    if-nez v1, :cond_37

    const/4 v4, 0x0

    goto :goto_3e

    :cond_37
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    :goto_3e
    invoke-virtual {v2, v1, v3, v4}, Landroidx/emoji2/text/d;->e(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    move-result-object v2

    if-ne v1, v2, :cond_45

    goto :goto_6d

    :cond_45
    invoke-static {v2}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-static {v2}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v3

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    instance-of v0, v2, Landroid/text/Spannable;

    if-eqz v0, :cond_6d

    check-cast v2, Landroid/text/Spannable;

    if-ltz v1, :cond_5e

    if-ltz v3, :cond_5e

    invoke-static {v2, v1, v3}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    return-void

    :cond_5e
    if-ltz v1, :cond_64

    invoke-static {v2, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return-void

    :cond_64
    if-ltz v3, :cond_6d

    invoke-static {v2, v3}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return-void

    :cond_6a
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    :cond_6d
    :goto_6d
    return-void
.end method
