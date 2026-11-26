###### Class oh.w2 (oh.w2)
.class public final synthetic Loh/w2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Loh/w2;->a:I

    iput-object p1, p0, Loh/w2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 6

    iget v0, p0, Loh/w2;->a:I

    packed-switch v0, :pswitch_data_66

    iget-object p1, p0, Loh/w2;->b:Ljava/lang/Object;

    check-cast p1, Lsh/h;

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_50

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p3

    if-nez p3, :cond_50

    const/16 p3, 0x13

    if-ne p2, p3, :cond_50

    iget-object p2, p1, Lsh/h;->g:Lmh/p;

    const/4 p3, 0x0

    if-nez p2, :cond_1f

    move-object p2, p3

    :cond_1f
    iget-object p2, p2, Lmh/p;->h:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-lez p2, :cond_2c

    goto :goto_2d

    :cond_2c
    move-object v0, p3

    :goto_2d
    const/4 p2, 0x1

    if-eqz v0, :cond_51

    iget-object v0, p1, Lsh/h;->g:Lmh/p;

    if-nez v0, :cond_36

    move-object v1, p3

    goto :goto_37

    :cond_36
    move-object v1, v0

    :goto_37
    if-nez v0, :cond_3a

    move-object v0, p3

    :cond_3a
    iget-object v0, v0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, p2

    invoke-virtual {v1, v0}, Lmh/p;->g(I)V

    iget-object p1, p1, Lsh/h;->g:Lmh/p;

    if-nez p1, :cond_49

    goto :goto_4a

    :cond_49
    move-object p3, p1

    :goto_4a
    iget-object p1, p3, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_51

    :cond_50
    const/4 p2, 0x0

    :cond_51
    :goto_51
    return p2

    :pswitch_52
    iget-object v0, p0, Loh/w2;->b:Ljava/lang/Object;

    check-cast v0, Loh/c3;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2, p3}, Loh/c3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    nop

    :pswitch_data_66
    .packed-switch 0x0
        :pswitch_52
    .end packed-switch
.end method
