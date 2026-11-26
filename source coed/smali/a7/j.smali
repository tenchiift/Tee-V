###### Class a7.j (a7.j)
.class public final synthetic La7/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, La7/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    iget v0, p0, La7/j;->a:I

    packed-switch v0, :pswitch_data_1c

    check-cast p1, Lcom/applovin/impl/f8;

    check-cast p2, Lcom/applovin/impl/f8;

    invoke-static {p1, p2}, Lcom/applovin/impl/e8;->b(Lcom/applovin/impl/f8;Lcom/applovin/impl/f8;)I

    move-result p1

    return p1

    :pswitch_e
    check-cast p1, La7/e;

    check-cast p2, La7/e;

    iget-wide v0, p1, La7/e;->b:J

    iget-wide p1, p2, La7/e;->b:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1

    nop

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_e
    .end packed-switch
.end method
