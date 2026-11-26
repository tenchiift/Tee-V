###### Class v0.b (v0.b)
.class public final Lv0/b;
.super Landroid/view/inputmethod/InputConnectionWrapper;


# instance fields
.field public final synthetic a:Landroidx/core/view/insets/a;


# direct methods
.method public constructor <init>(Landroid/view/inputmethod/InputConnection;Landroidx/core/view/insets/a;)V
    .registers 3

    iput-object p2, p0, Lv0/b;->a:Landroidx/core/view/insets/a;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Landroid/view/inputmethod/InputConnectionWrapper;-><init>(Landroid/view/inputmethod/InputConnection;Z)V

    return-void
.end method


# virtual methods
.method public final commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    goto :goto_15

    :cond_4
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x19

    if-ge v1, v2, :cond_b

    goto :goto_15

    :cond_b
    new-instance v0, Lv0/d;

    new-instance v1, Lv0/d$a;

    invoke-direct {v1, p1}, Lv0/d$a;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Lv0/d;-><init>(Lv0/d$a;)V

    :goto_15
    iget-object v1, p0, Lv0/b;->a:Landroidx/core/view/insets/a;

    invoke-virtual {v1, v0, p2, p3}, Landroidx/core/view/insets/a;->b(Lv0/d;ILandroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 p1, 0x1

    return p1

    :cond_1f
    invoke-super {p0, p1, p2, p3}, Landroid/view/inputmethod/InputConnectionWrapper;->commitContent(Landroid/view/inputmethod/InputContentInfo;ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method
