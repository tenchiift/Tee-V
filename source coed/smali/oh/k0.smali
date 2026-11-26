###### Class oh.k0 (oh.k0)
.class public final synthetic Loh/k0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lng/e;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;

.field public final synthetic f:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    const/4 v0, 0x0

    iput v0, p0, Loh/k0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/k0;->c:Landroid/app/Activity;

    iput-object p2, p0, Loh/k0;->b:Lng/e;

    iput-object p3, p0, Loh/k0;->d:Lpc/a;

    iput-object p4, p0, Loh/k0;->e:Lpc/l;

    iput-object p5, p0, Loh/k0;->f:Lpc/l;

    return-void
.end method

.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    const/4 v0, 0x1

    iput v0, p0, Loh/k0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/k0;->b:Lng/e;

    iput-object p2, p0, Loh/k0;->c:Landroid/app/Activity;

    iput-object p3, p0, Loh/k0;->d:Lpc/a;

    iput-object p4, p0, Loh/k0;->e:Lpc/l;

    iput-object p5, p0, Loh/k0;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget v0, p0, Loh/k0;->a:I

    packed-switch v0, :pswitch_data_26

    iget-object v0, p0, Loh/k0;->e:Lpc/l;

    iget-object v1, p0, Loh/k0;->f:Lpc/l;

    iget-object v2, p0, Loh/k0;->c:Landroid/app/Activity;

    iget-object v3, p0, Loh/k0;->b:Lng/e;

    iget-object v4, p0, Loh/k0;->d:Lpc/a;

    invoke-static {v2, v3, v4, v0, v1}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_15
    iget-object v0, p0, Loh/k0;->e:Lpc/l;

    iget-object v1, p0, Loh/k0;->f:Lpc/l;

    iget-object v2, p0, Loh/k0;->c:Landroid/app/Activity;

    iget-object v3, p0, Loh/k0;->b:Lng/e;

    iget-object v4, p0, Loh/k0;->d:Lpc/a;

    invoke-static {v2, v3, v4, v0, v1}, Loh/c1;->d(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_15
    .end packed-switch
.end method
