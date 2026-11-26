###### Class cg.h (cg.h)
.class public final synthetic Lcg/h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;I)V
    .registers 3

    iput p2, p0, Lcg/h;->a:I

    iput-object p1, p0, Lcg/h;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lcg/h;->a:I

    packed-switch v0, :pswitch_data_2a

    const-string v0, "data:image/"

    const/4 v1, 0x0

    iget-object v2, p0, Lcg/h;->b:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {v2}, Lhh/g;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_14
    return-object v2

    :pswitch_15
    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object v0

    iget-object v1, p0, Lcg/h;->b:Ljava/lang/String;

    if-eqz v0, :cond_21

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    :cond_21
    sget-object v0, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_15
    .end packed-switch
.end method
