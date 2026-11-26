###### Class j$.util.d (j$.util.d)
.class public final synthetic Lj$/util/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;
.implements Ljava/io/Serializable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/util/Comparator;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Comparator;Ljava/lang/Object;I)V
    .registers 4

    iput p3, p0, Lj$/util/d;->a:I

    iput-object p1, p0, Lj$/util/d;->b:Ljava/util/Comparator;

    iput-object p2, p0, Lj$/util/d;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    iget v0, p0, Lj$/util/d;->a:I

    packed-switch v0, :pswitch_data_2a

    iget-object v0, p0, Lj$/util/d;->b:Ljava/util/Comparator;

    iget-object v1, p0, Lj$/util/d;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/function/Function;

    invoke-interface {v1, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v1, p2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1

    :pswitch_18
    iget-object v0, p0, Lj$/util/d;->b:Ljava/util/Comparator;

    iget-object v1, p0, Lj$/util/d;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_29

    :cond_25
    invoke-interface {v1, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    :goto_29
    return v0

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_18
    .end packed-switch
.end method
