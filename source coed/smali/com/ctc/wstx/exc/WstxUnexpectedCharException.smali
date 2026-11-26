###### Class com.ctc.wstx.exc.WstxUnexpectedCharException (com.ctc.wstx.exc.WstxUnexpectedCharException)
.class public Lcom/ctc/wstx/exc/WstxUnexpectedCharException;
.super Lcom/ctc/wstx/exc/WstxParsingException;


# instance fields
.field final mChar:C


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljavax/xml/stream/Location;C)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    iput-char p3, p0, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;->mChar:C

    return-void
.end method


# virtual methods
.method public getChar()C
    .registers 2

    iget-char v0, p0, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;->mChar:C

    return v0
.end method
