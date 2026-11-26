###### Class hh.q (hh.q)
.class public final synthetic Lhh/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/io/Serializable;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/io/Serializable;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lhh/q;->a:I

    iput-object p2, p0, Lhh/q;->b:Ljava/io/Serializable;

    iput-object p3, p0, Lhh/q;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lhh/q;->a:I

    packed-switch v0, :pswitch_data_5c

    iget-object v0, p0, Lhh/q;->b:Ljava/io/Serializable;

    check-cast v0, Lkotlin/jvm/internal/w;

    iget-object v1, p0, Lhh/q;->c:Ljava/lang/Object;

    check-cast v1, Lsh/g4;

    check-cast p1, Lng/h;

    check-cast p2, Lng/e;

    check-cast p3, Lng/c;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lkotlin/jvm/internal/w;->a:Z

    iget-boolean v0, v1, Lsh/g4;->e:Z

    if-eqz v0, :cond_23

    iget-object v0, v1, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_1f

    goto :goto_20

    :cond_1f
    const/4 v0, 0x0

    :goto_20
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_23
    iget-object v0, v1, Lsh/g4;->i:Lpc/q;

    invoke-interface {v0, p1, p2, p3}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2b
    iget-object v0, p0, Lhh/q;->b:Ljava/io/Serializable;

    check-cast v0, Ljava/util/LinkedHashMap;

    iget-object v1, p0, Lhh/q;->c:Ljava/lang/Object;

    check-cast v1, Lhh/v;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/util/List;

    check-cast p3, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-nez p3, :cond_4a

    new-instance p3, Lhh/v$a;

    sget-object v2, Ldc/u;->a:Ldc/u;

    const/4 v3, 0x0

    invoke-direct {p3, v1, p1, v2, v3}, Lhh/v$a;-><init>(Lhh/v;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4a
    check-cast p3, Lhh/v$a;

    iget-object p1, p3, Lhh/v$a;->b:Ljava/lang/Object;

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {p2, p1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p3, Lhh/v$a;->b:Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_5c
    .packed-switch 0x0
        :pswitch_2b
    .end packed-switch
.end method
