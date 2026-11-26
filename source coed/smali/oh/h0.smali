###### Class oh.h0 (oh.h0)
.class public final synthetic Loh/h0;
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

    iput v0, p0, Loh/h0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/h0;->c:Landroid/app/Activity;

    iput-object p2, p0, Loh/h0;->b:Lng/e;

    iput-object p3, p0, Loh/h0;->d:Lpc/a;

    iput-object p4, p0, Loh/h0;->e:Lpc/l;

    iput-object p5, p0, Loh/h0;->f:Lpc/l;

    return-void
.end method

.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    const/4 v0, 0x1

    iput v0, p0, Loh/h0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/h0;->b:Lng/e;

    iput-object p2, p0, Loh/h0;->c:Landroid/app/Activity;

    iput-object p3, p0, Loh/h0;->d:Lpc/a;

    iput-object p4, p0, Loh/h0;->e:Lpc/l;

    iput-object p5, p0, Loh/h0;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Loh/h0;->a:I

    packed-switch v0, :pswitch_data_30

    iget-object v0, p0, Loh/h0;->e:Lpc/l;

    iget-object v1, p0, Loh/h0;->f:Lpc/l;

    iget-object v2, p0, Loh/h0;->c:Landroid/app/Activity;

    iget-object v3, p0, Loh/h0;->b:Lng/e;

    iget-object v4, p0, Loh/h0;->d:Lpc/a;

    invoke-static {v2, v3, v4, v0, v1}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_15
    new-instance v1, Loh/o0;

    iget-object v2, p0, Loh/h0;->b:Lng/e;

    iget-object v3, p0, Loh/h0;->c:Landroid/app/Activity;

    iget-object v4, p0, Loh/h0;->d:Lpc/a;

    iget-object v5, p0, Loh/h0;->e:Lpc/l;

    iget-object v6, p0, Loh/h0;->f:Lpc/l;

    invoke-direct/range {v1 .. v6}, Loh/o0;-><init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V

    new-instance v0, Lah/q;

    const/4 v5, 0x2

    invoke-direct {v0, v5, v2, v4}, Lah/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v1, v0}, Lvh/m1;->i(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_15
    .end packed-switch
.end method

###### Class oh.o0 (oh.o0)
.class public final synthetic Loh/o0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/l;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lng/e;Landroid/app/Activity;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/o0;->a:Lng/e;

    iput-object p2, p0, Loh/o0;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/o0;->c:Lpc/a;

    iput-object p4, p0, Loh/o0;->d:Lpc/l;

    iput-object p5, p0, Loh/o0;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Loh/o0;->d:Lpc/l;

    iget-object v1, p0, Loh/o0;->e:Lpc/l;

    iget-object v2, p0, Loh/o0;->b:Landroid/app/Activity;

    iget-object v3, p0, Loh/o0;->a:Lng/e;

    iget-object v4, p0, Loh/o0;->c:Lpc/a;

    invoke-static {v2, v3, v4, v0, v1}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
