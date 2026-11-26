###### Class sh.w4 (sh.w4)
.class public final Lsh/w4;
.super Landroid/app/Dialog;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:I

.field public final c:Lch/f;

.field public d:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;ILch/f;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lsh/w4;->a:Landroid/app/Activity;

    iput p2, p0, Lsh/w4;->b:I

    iput-object p3, p0, Lsh/w4;->c:Lch/f;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    iget-object v0, p0, Lsh/w4;->a:Landroid/app/Activity;

    instance-of v1, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    if-eqz v1, :cond_9

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    iget v1, p0, Lsh/w4;->b:I

    if-eqz v0, :cond_19

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    if-eqz v2, :cond_19

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentSkipListSet;->remove(Ljava/lang/Object;)Z

    :cond_19
    if-eqz v0, :cond_2c

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "wd_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->o(Ljava/lang/String;)V

    :cond_2c
    iget-boolean v2, p0, Lsh/w4;->d:Z

    if-eqz v2, :cond_39

    if-eqz v0, :cond_39

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->o(Ljava/lang/String;)V

    :cond_39
    iget-object v0, p0, Lsh/w4;->c:Lch/f;

    if-eqz v0, :cond_40

    invoke-virtual {v0}, Lch/f;->invoke()Ljava/lang/Object;

    :cond_40
    return-void
.end method

.method public final show()V
    .registers 6

    iget-object v0, p0, Lsh/w4;->a:Landroid/app/Activity;

    instance-of v1, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    if-eqz v1, :cond_9

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    const/4 v1, 0x1

    iget v2, p0, Lsh/w4;->b:I

    if-eqz v0, :cond_1e

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    if-eqz v3, :cond_1e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-ne v3, v1, :cond_1e

    goto :goto_5f

    :cond_1e
    if-eqz v0, :cond_27

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-ne v3, v1, :cond_27

    goto :goto_5f

    :cond_27
    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_2e

    goto :goto_5f

    :cond_2e
    if-eqz v0, :cond_3b

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    if-eqz v1, :cond_3b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    :cond_3b
    new-instance v1, Lsh/u4;

    invoke-direct {v1, p0}, Lsh/u4;-><init>(Lsh/w4;)V

    invoke-virtual {p0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    new-instance v1, Lsh/v4;

    invoke-direct {v1, p0}, Lsh/v4;-><init>(Lsh/w4;)V

    invoke-virtual {p0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-super {p0}, Landroid/app/Dialog;->show()V

    if-eqz v0, :cond_5f

    const-string v1, "wd_"

    invoke-static {v2, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lah/c0;

    const/4 v3, 0x7

    invoke-direct {v2, p0, v3}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1, v2}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->n(Ljava/lang/String;Lpc/l;)V

    :cond_5f
    :goto_5f
    return-void
.end method

###### Class sh.u4 (sh.u4)
.class public final synthetic Lsh/u4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic a:Lsh/w4;


# direct methods
.method public synthetic constructor <init>(Lsh/w4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/u4;->a:Lsh/w4;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    iget-object p1, p0, Lsh/u4;->a:Lsh/w4;

    invoke-virtual {p1}, Lsh/w4;->a()V

    return-void
.end method

###### Class sh.v4 (sh.v4)
.class public final synthetic Lsh/v4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic a:Lsh/w4;


# direct methods
.method public synthetic constructor <init>(Lsh/w4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/v4;->a:Lsh/w4;

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    iget-object p1, p0, Lsh/v4;->a:Lsh/w4;

    invoke-virtual {p1}, Lsh/w4;->a()V

    return-void
.end method
