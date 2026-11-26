###### Class oh.a (oh.a)
.class public final synthetic Loh/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lng/c;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)V
    .registers 6

    iput p1, p0, Loh/a;->a:I

    iput-object p3, p0, Loh/a;->b:Lng/c;

    iput-object p2, p0, Loh/a;->c:Landroid/app/Activity;

    iput-object p4, p0, Loh/a;->d:Lpc/a;

    iput-object p5, p0, Loh/a;->e:Lpc/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Loh/a;->a:I

    packed-switch v0, :pswitch_data_3a

    iget-object v0, p0, Loh/a;->d:Lpc/a;

    iget-object v1, p0, Loh/a;->e:Lpc/l;

    iget-object v2, p0, Loh/a;->b:Lng/c;

    iget-object v3, p0, Loh/a;->c:Landroid/app/Activity;

    invoke-static {v2, v3, v0, v1}, Loh/u;->b(Lng/c;Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_13
    iget-object v2, p0, Loh/a;->b:Lng/c;

    iget-object v0, v2, Lng/c;->a:Log/i;

    sget-object v1, Log/i;->i:Log/i;

    iget-object v3, p0, Loh/a;->c:Landroid/app/Activity;

    iget-object v4, p0, Loh/a;->d:Lpc/a;

    iget-object v5, p0, Loh/a;->e:Lpc/l;

    if-ne v0, v1, :cond_34

    sget-object v0, Lah/x3;->a:Lcc/n;

    const/4 v0, 0x1

    invoke-static {v0}, Lah/x3;->c(I)Z

    move-result v1

    if-eqz v1, :cond_34

    new-instance v1, Ljh/h;

    const/4 v6, 0x1

    invoke-direct/range {v1 .. v6}, Ljh/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0, v3, v1}, Lah/x3;->e(ILandroid/app/Activity;Lpc/a;)V

    goto :goto_37

    :cond_34
    invoke-static {v2, v3, v4, v5}, Loh/u;->d(Lng/c;Landroid/app/Activity;Lpc/a;Lpc/l;)V

    :goto_37
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_13
    .end packed-switch
.end method
