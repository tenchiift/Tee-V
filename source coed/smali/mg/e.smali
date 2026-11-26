###### Class mg.e (mg.e)
.class public final synthetic Lmg/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lmg/e;->a:I

    iput-object p1, p0, Lmg/e;->c:Ljava/lang/Object;

    iput-object p2, p0, Lmg/e;->b:Ljava/lang/Object;

    iput-object p3, p0, Lmg/e;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lmg/e;->a:I

    packed-switch v0, :pswitch_data_4e

    iget-object v0, p0, Lmg/e;->c:Ljava/lang/Object;

    check-cast v0, Lnh/u;

    iget-object v1, p0, Lmg/e;->b:Ljava/lang/Object;

    check-cast v1, Lcc/j;

    iget-object v2, p0, Lmg/e;->d:Ljava/lang/Object;

    move-object v7, v2

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/Bread;

    iget-object v3, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v1, Lcc/j;->a:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lng/e;

    const/4 v11, 0x0

    const/16 v12, 0x70

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v3 .. v12}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_27
    iget-object v0, p0, Lmg/e;->c:Ljava/lang/Object;

    check-cast v0, Lng/c;

    iget-object v1, p0, Lmg/e;->b:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    iget-object v2, p0, Lmg/e;->d:Ljava/lang/Object;

    check-cast v2, Lpc/a;

    const/16 v3, 0x8

    invoke-static {v0, v1, v2, v3}, Loh/u;->c(Lng/c;Landroid/app/Activity;Lpc/a;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3b
    iget-object v0, p0, Lmg/e;->c:Ljava/lang/Object;

    check-cast v0, Lmg/h;

    iget-object v1, p0, Lmg/e;->b:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    iget-object v2, p0, Lmg/e;->d:Ljava/lang/Object;

    check-cast v2, Lmg/n;

    invoke-virtual {v0, v1, v2}, Lmg/h;->b(Landroid/app/Activity;Lmg/n;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_27
    .end packed-switch
.end method
