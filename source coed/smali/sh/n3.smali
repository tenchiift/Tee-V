###### Class sh.n3 (sh.n3)
.class public final synthetic Lsh/n3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/p3;


# direct methods
.method public synthetic constructor <init>(Lsh/p3;I)V
    .registers 3

    iput p2, p0, Lsh/n3;->a:I

    iput-object p1, p0, Lsh/n3;->b:Lsh/p3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lsh/n3;->a:I

    packed-switch v0, :pswitch_data_1e

    check-cast p1, Landroid/view/View;

    new-instance v0, Lsh/p3$j;

    iget-object v1, p0, Lsh/n3;->b:Lsh/p3;

    invoke-direct {v0, v1, p1}, Lsh/p3$j;-><init>(Lsh/p3;Landroid/view/View;)V

    return-object v0

    :pswitch_f
    iget-object v0, p0, Lsh/n3;->b:Lsh/p3;

    iget-object v0, v0, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v0, :cond_1b

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-static {v0, p1, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_1b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
