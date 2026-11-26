###### Class vd.m (vd.m)
.class public abstract Lvd/m;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/g0;


# instance fields
.field private final delegate:Lvd/g0;


# direct methods
.method public constructor <init>(Lvd/g0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/m;->delegate:Lvd/g0;

    return-void
.end method


# virtual methods
.method public final -deprecated_delegate()Lvd/g0;
    .registers 2

    iget-object v0, p0, Lvd/m;->delegate:Lvd/g0;

    return-object v0
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/m;->delegate:Lvd/g0;

    invoke-interface {v0}, Lvd/g0;->close()V

    return-void
.end method

.method public final delegate()Lvd/g0;
    .registers 2

    iget-object v0, p0, Lvd/m;->delegate:Lvd/g0;

    return-object v0
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/m;->delegate:Lvd/g0;

    invoke-interface {v0}, Lvd/g0;->flush()V

    return-void
.end method

.method public timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/m;->delegate:Lvd/g0;

    invoke-interface {v0}, Lvd/g0;->timeout()Lvd/j0;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lvd/m;->delegate:Lvd/g0;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public write(Lvd/e;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/m;->delegate:Lvd/g0;

    invoke-interface {v0, p1, p2, p3}, Lvd/g0;->write(Lvd/e;J)V

    return-void
.end method
