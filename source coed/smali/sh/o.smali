###### Class sh.o (sh.o)
.class public final Lsh/o;
.super Lsh/d;


# instance fields
.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    const/16 v0, 0x18

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/o;->e:Ljava/lang/String;

    iput-object p2, p0, Lsh/o;->f:Ljava/lang/String;

    iput-object p3, p0, Lsh/o;->g:Lpc/a;

    return-void
.end method


# virtual methods
.method public final g()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d01db

    return v0
.end method

.method public final i()V
    .registers 2

    iget-object v0, p0, Lsh/o;->g:Lpc/a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_7
    return-void
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 5

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    const/4 v0, 0x0

    if-eqz p1, :cond_9

    goto :goto_a

    :cond_9
    move-object p1, v0

    :goto_a
    const v1, 0x7f0a0728

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_2a

    iget-object v1, p0, Lsh/o;->e:Ljava/lang/String;

    if-eqz v1, :cond_1a

    goto :goto_27

    :cond_1a
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130195

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_27
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2a
    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_2f

    goto :goto_30

    :cond_2f
    move-object p1, v0

    :goto_30
    const v1, 0x7f0a0727

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_40

    iget-object v1, p0, Lsh/o;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_40
    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_45

    goto :goto_46

    :cond_45
    move-object p1, v0

    :goto_46
    const v1, 0x7f0a0360

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5b

    new-instance v1, Loh/r2;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Loh/r2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    :cond_5b
    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_60

    move-object v0, p1

    :cond_60
    invoke-virtual {v0}, Lsh/w4;->show()V

    return-void
.end method
