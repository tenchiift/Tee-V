###### Class org.codehaus.stax2.ri.typed.AsciiValueEncoder (org.codehaus.stax2.ri.typed.AsciiValueEncoder)
.class public abstract Lorg/codehaus/stax2/ri/typed/AsciiValueEncoder;
.super Ljava/lang/Object;


# static fields
.field protected static final MIN_CHARS_WITHOUT_FLUSH:I = 0x40


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final bufferNeedsFlush(I)Z
    .registers 3

    const/16 v0, 0x40

    if-ge p1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public abstract encodeMore([BII)I
.end method

.method public abstract encodeMore([CII)I
.end method

.method public abstract isCompleted()Z
.end method
