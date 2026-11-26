###### Class ah.g1 (ah.g1)
.class public final synthetic Lah/g1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/g1;->a:I

    iput-object p1, p0, Lah/g1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lah/g1;->a:I

    packed-switch v0, :pswitch_data_48

    iget-object v0, p0, Lah/g1;->b:Ljava/lang/Object;

    check-cast v0, Lzf/g;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lzf/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_16
    iget-object v0, p0, Lah/g1;->b:Ljava/lang/Object;

    check-cast v0, Lsh/c4;

    check-cast p1, Lng/c;

    check-cast p2, Lng/e;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lsh/c4;->l:Z

    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_26

    goto :goto_27

    :cond_26
    const/4 v1, 0x0

    :goto_27
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, v0, Lsh/c4;->h:Lpc/p;

    invoke-interface {v0, p1, p2}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_32
    iget-object v0, p0, Lah/g1;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    check-cast p1, Ljava/util/HashMap;

    check-cast p2, Landroid/util/JsonReader;

    invoke-virtual {p2}, Landroid/util/JsonReader;->nextInt()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_48
    .packed-switch 0x0
        :pswitch_32
        :pswitch_16
    .end packed-switch
.end method
