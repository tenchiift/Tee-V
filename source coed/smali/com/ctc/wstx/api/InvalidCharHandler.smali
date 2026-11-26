###### Class com.ctc.wstx.api.InvalidCharHandler (com.ctc.wstx.api.InvalidCharHandler)
.class public interface abstract Lcom/ctc/wstx/api/InvalidCharHandler;
.super Ljava/lang/Object;


# virtual methods
.method public abstract convertInvalidChar(I)C
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class com.ctc.wstx.api.InvalidCharHandler.FailingHandler (com.ctc.wstx.api.InvalidCharHandler$FailingHandler)
.class public Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/api/InvalidCharHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FailingHandler"
.end annotation


# static fields
.field public static final SURR1_FIRST:I = 0xd800

.field public static final SURR1_LAST:I = 0xdbff

.field public static final SURR2_FIRST:I = 0xdc00

.field public static final SURR2_LAST:I = 0xdfff

.field private static final sInstance:Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;

    invoke-direct {v0}, Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;-><init>()V

    sput-object v0, Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;->sInstance:Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;->sInstance:Lcom/ctc/wstx/api/InvalidCharHandler$FailingHandler;

    return-object v0
.end method


# virtual methods
.method public convertInvalidChar(I)C
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_7c

    const/16 v0, 0x20

    if-lt p1, v0, :cond_5f

    const/16 v0, 0x7f

    if-lt p1, v0, :cond_e

    const/16 v0, 0x9f

    if-le p1, v0, :cond_5f

    :cond_e
    const v0, 0x10ffff

    if-gt p1, v0, :cond_42

    const v0, 0xd800

    if-lt p1, v0, :cond_25

    const v0, 0xdfff

    if-gt p1, v0, :cond_25

    new-instance p1, Ljava/io/IOException;

    const-string v0, "Illegal surrogate pair -- can only be output via character entities, which are not allowed in this content"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_25
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid XML character (0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") in text to output"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_42
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal unicode character point (0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") to output; max is 0x10FFFF as per RFC 3629"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid white space character (0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") in text to output (in xml 1.1, could output as a character entity)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7c
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid null character in text to output"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.ctc.wstx.api.InvalidCharHandler.ReplacingHandler (com.ctc.wstx.api.InvalidCharHandler$ReplacingHandler)
.class public Lcom/ctc/wstx/api/InvalidCharHandler$ReplacingHandler;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/api/InvalidCharHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReplacingHandler"
.end annotation


# instance fields
.field final mReplacementChar:C


# direct methods
.method public constructor <init>(C)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-char p1, p0, Lcom/ctc/wstx/api/InvalidCharHandler$ReplacingHandler;->mReplacementChar:C

    return-void
.end method


# virtual methods
.method public convertInvalidChar(I)C
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-char p1, p0, Lcom/ctc/wstx/api/InvalidCharHandler$ReplacingHandler;->mReplacementChar:C

    return p1
.end method
