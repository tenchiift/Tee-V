###### Class g1.g (g1.g)
.class public final Lg1/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field public final a:Landroid/widget/EditText;

.field public b:Lg1/g$a;

.field public c:Z


# direct methods
.method public constructor <init>(Landroid/widget/EditText;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/g;->a:Landroid/widget/EditText;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg1/g;->c:Z

    return-void
.end method

.method public static a(Landroid/widget/EditText;I)V
    .registers 6

    const/4 v0, 0x1

    if-ne p1, v0, :cond_3d

    if-eqz p0, :cond_3d

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_3d

    invoke-virtual {p0}, Landroid/widget/TextView;->getEditableText()Landroid/text/Editable;

    move-result-object p0

    invoke-static {p0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p1

    invoke-static {p0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object v1

    const/4 v2, 0x0

    if-nez p0, :cond_20

    const/4 v3, 0x0

    goto :goto_27

    :cond_20
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    :goto_27
    invoke-virtual {v1, p0, v2, v3}, Landroidx/emoji2/text/d;->e(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    if-ltz p1, :cond_32

    if-ltz v0, :cond_32

    invoke-static {p0, p1, v0}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    return-void

    :cond_32
    if-ltz p1, :cond_38

    invoke-static {p0, p1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    return-void

    :cond_38
    if-ltz v0, :cond_3d

    invoke-static {p0, v0}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    :cond_3d
    return-void
.end method


# virtual methods
.method public final afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    return-void
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 7

    iget-object v0, p0, Lg1/g;->a:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-nez v1, :cond_46

    iget-boolean v1, p0, Lg1/g;->c:Z

    if-eqz v1, :cond_46

    sget-object v1, Landroidx/emoji2/text/d;->k:Landroidx/emoji2/text/d;

    if-eqz v1, :cond_46

    if-gt p3, p4, :cond_46

    instance-of p3, p1, Landroid/text/Spannable;

    if-eqz p3, :cond_46

    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/emoji2/text/d;->b()I

    move-result p3

    if-eqz p3, :cond_32

    const/4 v1, 0x1

    if-eq p3, v1, :cond_27

    const/4 p1, 0x3

    if-eq p3, p1, :cond_32

    goto :goto_46

    :cond_27
    check-cast p1, Landroid/text/Spannable;

    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object p3

    add-int/2addr p4, p2

    invoke-virtual {p3, p1, p2, p4}, Landroidx/emoji2/text/d;->e(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    return-void

    :cond_32
    invoke-static {}, Landroidx/emoji2/text/d;->a()Landroidx/emoji2/text/d;

    move-result-object p1

    iget-object p2, p0, Lg1/g;->b:Lg1/g$a;

    if-nez p2, :cond_41

    new-instance p2, Lg1/g$a;

    invoke-direct {p2, v0}, Lg1/g$a;-><init>(Landroid/widget/EditText;)V

    iput-object p2, p0, Lg1/g;->b:Lg1/g$a;

    :cond_41
    iget-object p2, p0, Lg1/g;->b:Lg1/g$a;

    invoke-virtual {p1, p2}, Landroidx/emoji2/text/d;->f(Landroidx/emoji2/text/d$f;)V

    :cond_46
    :goto_46
    return-void
.end method

###### Class g1.g.a (g1.g$a)
.class public final Lg1/g$a;
.super Landroidx/emoji2/text/d$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Landroid/widget/EditText;)V
    .registers 3

    invoke-direct {p0}, Landroidx/emoji2/text/d$f;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lg1/g$a;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    iget-object v0, p0, Lg1/g$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lg1/g;->a(Landroid/widget/EditText;I)V

    return-void
.end method
