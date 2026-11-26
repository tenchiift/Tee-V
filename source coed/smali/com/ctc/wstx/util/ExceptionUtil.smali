###### Class com.ctc.wstx.util.ExceptionUtil (com.ctc.wstx.util.ExceptionUtil)
.class public final Lcom/ctc/wstx/util/ExceptionUtil;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static constructIOException(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/io/IOException;
    .registers 3

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lcom/ctc/wstx/util/ExceptionUtil;->setInitCause(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static setInitCause(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_9

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    :cond_9
    return-void
.end method

.method public static throwAsIllegalArgument(Ljava/lang/Throwable;)V
    .registers 4

    invoke-static {p0}, Lcom/ctc/wstx/util/ExceptionUtil;->throwIfUnchecked(Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p0}, Lcom/ctc/wstx/util/ExceptionUtil;->setInitCause(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static throwGenericInternal()V
    .registers 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ctc/wstx/util/ExceptionUtil;->throwInternal(Ljava/lang/String;)V

    return-void
.end method

.method public static throwIfUnchecked(Ljava/lang/Throwable;)V
    .registers 2

    instance-of v0, p0, Ljava/lang/RuntimeException;

    if-nez v0, :cond_c

    instance-of v0, p0, Ljava/lang/Error;

    if-nez v0, :cond_9

    return-void

    :cond_9
    check-cast p0, Ljava/lang/Error;

    throw p0

    :cond_c
    check-cast p0, Ljava/lang/RuntimeException;

    throw p0
.end method

.method public static throwInternal(Ljava/lang/String;)V
    .registers 3

    if-nez p0, :cond_4

    const-string p0, "[no description]"

    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Internal error: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static throwRuntimeException(Ljava/lang/Throwable;)V
    .registers 4

    invoke-static {p0}, Lcom/ctc/wstx/util/ExceptionUtil;->throwIfUnchecked(Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
