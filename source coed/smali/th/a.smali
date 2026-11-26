###### Class th.a (th.a)
.class public final Lth/a;
.super Lth/c;


# instance fields
.field public final synthetic i:I

.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lah/l4;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lth/a;->i:I

    invoke-direct {p0, p1, p2}, Lth/c;-><init>(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const p2, 0x7f1300bd

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lth/a;->j:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lah/y2;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lth/a;->i:I

    invoke-direct {p0, p1, p2}, Lth/c;-><init>(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const p2, 0x7f1300ad

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lth/a;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final i()Ljava/lang/String;
    .registers 2

    iget v0, p0, Lth/a;->i:I

    packed-switch v0, :pswitch_data_c

    iget-object v0, p0, Lth/a;->j:Ljava/lang/String;

    return-object v0

    :pswitch_8
    iget-object v0, p0, Lth/a;->j:Ljava/lang/String;

    return-object v0

    nop

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_8
    .end packed-switch
.end method

.method public final r(Ljava/util/ArrayList;)V
    .registers 3

    iget v0, p0, Lth/a;->i:I

    packed-switch v0, :pswitch_data_16

    sget-object v0, Lah/k;->a:Lah/k;

    invoke-virtual {v0}, Lah/k;->c()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void

    :pswitch_11
    invoke-static {p1}, Lth/c;->m(Ljava/util/ArrayList;)V

    return-void

    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
