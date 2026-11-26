###### Class oh.q3 (oh.q3)
.class public final synthetic Loh/q3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Loh/q3;->a:I

    iput-object p2, p0, Loh/q3;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/q3;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 13

    iget p1, p0, Loh/q3;->a:I

    iget-object v0, p0, Loh/q3;->c:Ljava/lang/Object;

    iget-object v1, p0, Loh/q3;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_12a

    check-cast v1, Lsh/i4;

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    new-instance p1, Lsh/n4;

    iget-object v1, v1, Lsh/i4;->e:Ljh/j;

    invoke-direct {p1, v1}, Lsh/n4;-><init>(Ljh/j;)V

    invoke-virtual {p1, v0}, Lsh/n4;->m(Landroid/app/Activity;)V

    return-void

    :pswitch_18
    check-cast v1, Lsh/a3;

    check-cast v0, Lpc/l;

    iget-object p1, v1, Lsh/a3;->l:Landroid/widget/EditText;

    const/4 v2, 0x0

    if-nez p1, :cond_22

    move-object p1, v2

    :cond_22
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "/"

    const/4 v4, 0x0

    invoke-static {p1, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_a8

    const-string v3, "://"

    invoke-static {p1, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-eqz v5, :cond_3d

    move-object v5, p1

    goto :goto_43

    :cond_3d
    const-string v5, "https://"

    invoke-static {v5, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_43
    invoke-static {v5, v3}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v3}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "pastebin.com/"

    invoke-static {v3, v6, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_62

    const-string v7, "/raw"

    invoke-static {v3, v7, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_62

    const-string v3, "pastebin.com/raw/"

    invoke-static {p1, v6, v3, v4}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    goto :goto_a8

    :cond_62
    const-string v6, "dropbox.com/"

    invoke-static {v3, v6, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_7b

    const-string v3, "?dl=0"

    const-string v5, "?dl=1"

    invoke-static {p1, v3, v5, v4}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    const-string v3, "&dl=0"

    const-string v5, "&dl=1"

    invoke-static {p1, v3, v5, v4}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    goto :goto_a8

    :cond_7b
    const-string v6, "drive.google.com/file/d/"

    invoke-static {v3, v6, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_9a

    const-string v7, "/view?usp=sharing"

    invoke-static {p1, v7, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_9a

    invoke-static {p1, v6}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v7}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "://drive.google.com/uc?export=download&id="

    invoke-static {v5, v3, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_a8

    :cond_9a
    const-string v5, "yadi.sk/i/"

    invoke-static {v3, v5, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_a8

    const-string p1, "http://getfile.dokpub.com/yandex/get/"

    invoke-virtual {p1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_a8
    :goto_a8
    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_106

    iget-boolean v3, v1, Lsh/a3;->n:Z

    if-eqz v3, :cond_106

    sget-object v3, Lcg/l;->i:Lcg/l;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    iget-object v5, v1, Lsh/a3;->k:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_c7
    :goto_c7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_de

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    invoke-static {v8, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_c7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c7

    :cond_de
    invoke-static {v6, v4}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v4

    const/16 v5, 0x14

    invoke-static {v4, v5}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/Iterable;

    const/4 v9, 0x0

    const/16 v10, 0x3e

    const-string v6, "^"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "list"

    invoke-static {v5, v4}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    new-instance v5, Lcg/w;

    const/16 v6, 0xb

    invoke-direct {v5, v2, v4, v2, v6}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v3, v5}, Lcg/l;->a(Lcg/w;)V

    :cond_106
    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Lsh/d;->d()V

    return-void

    :pswitch_10d
    check-cast v1, Landroid/app/Activity;

    check-cast v0, Lsh/n;

    sget-object p1, Lsh/q1;->j:Lsh/q1$c;

    iget-object p1, v0, Lsh/n;->f:Lfg/c;

    invoke-static {v1, p1}, Lsh/q1$a;->b(Landroid/app/Activity;Lfg/c;)V

    return-void

    :pswitch_119
    move-object v2, v1

    check-cast v2, Lng/e;

    check-cast v0, Loh/p3;

    iget-object v3, v0, Loh/p3;->a:Landroid/app/Activity;

    const/4 v6, 0x0

    const/16 v7, 0x1c

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    return-void

    nop

    :pswitch_data_12a
    .packed-switch 0x0
        :pswitch_119
        :pswitch_10d
        :pswitch_18
    .end packed-switch
.end method
