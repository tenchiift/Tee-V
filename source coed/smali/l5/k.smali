###### Class l5.k (l5.k)
.class public final Ll5/k;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/String;Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/dataflow/qual/Pure;
    .end annotation

    if-eqz p1, :cond_3

    return-void

    :cond_3
    const/4 p1, 0x0

    invoke-static {p1, p0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0
.end method
