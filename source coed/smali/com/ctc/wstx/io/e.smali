###### Class com.ctc.wstx.io.e (com.ctc.wstx.io.e)
.class public final synthetic Lcom/ctc/wstx/io/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/IntConsumer;


# virtual methods
.method public final accept(I)V
    .registers 2

    invoke-static {p1}, Lcom/ctc/wstx/io/WstxInputData;->e(I)V

    return-void
.end method

.method public synthetic andThen(Ljava/util/function/IntConsumer;)Ljava/util/function/IntConsumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/util/function/IntConsumer$-CC;->$default$andThen(Ljava/util/function/IntConsumer;Ljava/util/function/IntConsumer;)Ljava/util/function/IntConsumer;

    move-result-object p1

    return-object p1
.end method
