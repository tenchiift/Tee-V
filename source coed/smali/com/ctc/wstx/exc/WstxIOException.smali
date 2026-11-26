###### Class com.ctc.wstx.exc.WstxIOException (com.ctc.wstx.exc.WstxIOException)
.class public Lcom/ctc/wstx/exc/WstxIOException;
.super Lcom/ctc/wstx/exc/WstxException;


# direct methods
.method public constructor <init>(Ljava/io/IOException;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/exc/WstxException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/exc/WstxException;-><init>(Ljava/lang/String;)V

    return-void
.end method
