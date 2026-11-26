###### Class com.ctc.wstx.shaded.msv_core.reader.AbortException (com.ctc.wstx.shaded.msv_core.reader.AbortException)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;
.super Ljava/lang/Exception;


# static fields
.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;->theInstance:Lcom/ctc/wstx/shaded/msv_core/reader/AbortException;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const-string v0, "aborted. Errors should have been reported"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-void
.end method
