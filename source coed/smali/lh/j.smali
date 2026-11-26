###### Class lh.j (lh.j)
.class public final synthetic Llh/j;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Llh/j;->a:I

    iput-object p1, p0, Llh/j;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Llh/j;->a:I

    iget-object v1, p0, Llh/j;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_78

    check-cast v1, Landroid/widget/TextView;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    add-int/lit8 p1, p1, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_31
    check-cast v1, Lvh/p$a;

    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v2, 0x678900000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x678d00000000L

    invoke-static {v2, v3, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p2, Landroid/content/Intent;

    iget-object v0, v1, Lvh/p$a;->d:Ljava/lang/String;

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lvh/p$a;->f:Ljava/lang/String;

    if-eqz v0, :cond_5b

    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    :cond_5b
    iget-object v0, v1, Lvh/p$a;->e:Ljava/lang/String;

    if-eqz v0, :cond_62

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    :cond_62
    :try_start_62
    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_65} :catch_66

    goto :goto_75

    :catch_66
    move-exception p2

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_71

    const-string p2, "?"

    :cond_71
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_75
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_78
    .packed-switch 0x0
        :pswitch_31
    .end packed-switch
.end method
