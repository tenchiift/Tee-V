###### Class oh.d (oh.d)
.class public final synthetic Loh/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lcc/a;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Lcc/a;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Loh/d;->a:I

    iput-object p1, p0, Loh/d;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/d;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/d;->d:Lcc/a;

    iput-object p4, p0, Loh/d;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Loh/d;->a:I

    packed-switch v0, :pswitch_data_3a

    iget-object v0, p0, Loh/d;->b:Ljava/lang/Object;

    check-cast v0, Lzf/h$a;

    iget-object v1, p0, Loh/d;->c:Ljava/lang/Object;

    check-cast v1, Lzf/a;

    iget-object v2, p0, Loh/d;->d:Lcc/a;

    check-cast v2, Lpc/p;

    iget-object v3, p0, Loh/d;->e:Ljava/lang/Object;

    check-cast v3, Lpc/l;

    invoke-virtual {v0, v1, v2, v3}, Lzf/h$a;->a(Lzf/a;Lpc/p;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1b
    iget-object v0, p0, Loh/d;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Loh/d;->c:Ljava/lang/Object;

    check-cast v1, Lng/c;

    iget-object v2, p0, Loh/d;->d:Lcc/a;

    check-cast v2, Llh/f;

    iget-object v3, p0, Loh/d;->e:Ljava/lang/Object;

    check-cast v3, Lcc/n;

    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    new-instance v4, Loh/m;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v2, v3, v5}, Loh/m;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;I)V

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2, v4}, Lhh/f0;->a(Landroid/app/Activity;Lag/a0;Ljava/lang/String;Lpc/a;Lpc/p;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch
.end method
