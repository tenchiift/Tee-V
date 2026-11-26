###### Class ah.y (ah.y)
.class public final synthetic Lah/y;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(ILjava/util/ArrayList;)V
    .registers 3

    iput p1, p0, Lah/y;->a:I

    iput-object p2, p0, Lah/y;->b:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lah/y;->a:I

    packed-switch v0, :pswitch_data_2e

    check-cast p1, Lng/e;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lah/v1;->h(Lng/e;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lah/y;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1f
    iget-object v0, p0, Lah/y;->b:Ljava/util/ArrayList;

    check-cast p1, Lng/e;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_1f
    .end packed-switch
.end method
