###### Class ah.i (ah.i)
.class public final synthetic Lah/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/util/AbstractCollection;


# direct methods
.method public synthetic constructor <init>(ILjava/util/TreeSet;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lah/i;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lah/i;->b:I

    iput-object p2, p0, Lah/i;->c:Ljava/util/AbstractCollection;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/concurrent/ArrayBlockingQueue;I)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lah/i;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/i;->c:Ljava/util/AbstractCollection;

    iput p2, p0, Lah/i;->b:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lah/i;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Lah/i;->c:Ljava/util/AbstractCollection;

    iget v3, p0, Lah/i;->b:I

    packed-switch v0, :pswitch_data_40

    check-cast v2, Ljava/util/TreeSet;

    check-cast p1, Lfg/c;

    new-instance v0, Lng/h;

    invoke-direct {v0, p1}, Lng/h;-><init>(Lfg/c;)V

    iget p1, v0, Lng/h;->g:I

    if-ne p1, v3, :cond_1a

    invoke-virtual {v2, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_1a
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_1f
    check-cast v2, Ljava/util/concurrent/ArrayBlockingQueue;

    check-cast p1, Lfg/c;

    new-instance v0, Lng/h;

    invoke-direct {v0, p1}, Lng/h;-><init>(Lfg/c;)V

    iget p1, v0, Lng/h;->g:I

    if-ne p1, v3, :cond_2d

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x0

    :goto_2e
    if-nez v0, :cond_31

    goto :goto_3a

    :cond_31
    invoke-virtual {v2, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3a

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 v1, 0x2

    :cond_3a
    :goto_3a
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_1f
    .end packed-switch
.end method
