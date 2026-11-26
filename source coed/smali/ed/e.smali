###### Class ed.e (ed.e)
.class public final Led/e;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/c0;


# instance fields
.field public final a:Lgc/f;


# direct methods
.method public constructor <init>(Lgc/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Led/e;->a:Lgc/f;

    return-void
.end method


# virtual methods
.method public final getCoroutineContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Led/e;->a:Lgc/f;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CoroutineScope(coroutineContext="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Led/e;->a:Lgc/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
