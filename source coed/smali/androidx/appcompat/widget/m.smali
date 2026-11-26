###### Class androidx.appcompat.widget.m (androidx.appcompat.widget.m)
.class public final Landroidx/appcompat/widget/m;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/view/DragEvent;Landroid/widget/TextView;Landroid/app/Activity;)Z
    .registers 5

    invoke-virtual {p2, p0}, Landroid/app/Activity;->requestDragAndDropPermissions(Landroid/view/DragEvent;)Landroid/view/DragAndDropPermissions;

    invoke-virtual {p0}, Landroid/view/DragEvent;->getX()F

    move-result p2

    invoke-virtual {p0}, Landroid/view/DragEvent;->getY()F

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/widget/TextView;->getOffsetForPosition(FF)I

    move-result p2

    invoke-virtual {p1}, Landroid/widget/TextView;->beginBatchEdit()V

    :try_start_12
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/Spannable;

    invoke-static {v0, p2}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    invoke-virtual {p0}, Landroid/view/DragEvent;->getClipData()Landroid/content/ClipData;

    move-result-object p0

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    const/4 v1, 0x3

    if-lt p2, v0, :cond_2c

    new-instance p2, Lt0/d$a;

    invoke-direct {p2, p0, v1}, Lt0/d$a;-><init>(Landroid/content/ClipData;I)V

    goto :goto_35

    :cond_2c
    new-instance p2, Lt0/d$c;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p0, p2, Lt0/d$c;->a:Landroid/content/ClipData;

    iput v1, p2, Lt0/d$c;->b:I

    :goto_35
    invoke-interface {p2}, Lt0/d$b;->build()Lt0/d;

    move-result-object p0

    invoke-static {p1, p0}, Lt0/i0;->m(Landroid/view/View;Lt0/d;)Lt0/d;
    :try_end_3c
    .catchall {:try_start_12 .. :try_end_3c} :catchall_41

    invoke-virtual {p1}, Landroid/widget/TextView;->endBatchEdit()V

    const/4 p0, 0x1

    return p0

    :catchall_41
    move-exception p0

    invoke-virtual {p1}, Landroid/widget/TextView;->endBatchEdit()V

    throw p0
.end method

.method public static b(Landroid/view/DragEvent;Landroid/view/View;Landroid/app/Activity;)Z
    .registers 5

    invoke-virtual {p2, p0}, Landroid/app/Activity;->requestDragAndDropPermissions(Landroid/view/DragEvent;)Landroid/view/DragAndDropPermissions;

    invoke-virtual {p0}, Landroid/view/DragEvent;->getClipData()Landroid/content/ClipData;

    move-result-object p0

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    const/4 v1, 0x3

    if-lt p2, v0, :cond_14

    new-instance p2, Lt0/d$a;

    invoke-direct {p2, p0, v1}, Lt0/d$a;-><init>(Landroid/content/ClipData;I)V

    goto :goto_1d

    :cond_14
    new-instance p2, Lt0/d$c;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p0, p2, Lt0/d$c;->a:Landroid/content/ClipData;

    iput v1, p2, Lt0/d$c;->b:I

    :goto_1d
    invoke-interface {p2}, Lt0/d$b;->build()Lt0/d;

    move-result-object p0

    invoke-static {p1, p0}, Lt0/i0;->m(Landroid/view/View;Lt0/d;)Lt0/d;

    const/4 p0, 0x1

    return p0
.end method
