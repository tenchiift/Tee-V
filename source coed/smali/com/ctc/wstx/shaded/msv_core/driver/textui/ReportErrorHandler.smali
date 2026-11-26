###### Class com.ctc.wstx.shaded.msv_core.driver.textui.ReportErrorHandler (com.ctc.wstx.shaded.msv_core.driver.textui.ReportErrorHandler)
.class public Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ErrorHandler;


# static fields
.field public static final MSG_ERROR:Ljava/lang/String; = "ReportErrorHandler.Error"

.field public static final MSG_FATAL:Ljava/lang/String; = "ReportErrorHandler.Fatal"

.field public static final MSG_TOO_MANY_ERRORS:Ljava/lang/String; = "ReportErrorHandler.TooManyErrors"

.field public static final MSG_WARNING:Ljava/lang/String; = "ReportErrorHandler.Warning"


# instance fields
.field private counter:I

.field public hadError:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->counter:I

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->hadError:Z

    return-void
.end method

.method private countCheck(Lorg/xml/sax/SAXParseException;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/verifier/ValidationUnrecoverableException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->counter:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->counter:I

    const/16 v1, 0x14

    if-ge v0, v1, :cond_b

    return-void

    :cond_b
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "ReportErrorHandler.TooManyErrors"

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Driver;->localize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidationUnrecoverableException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidationUnrecoverableException;-><init>(Lorg/xml/sax/SAXParseException;)V

    throw v0
.end method

.method public static printSAXParseException(Lorg/xml/sax/SAXParseException;Ljava/lang/String;)V
    .registers 8

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/Integer;

    invoke-virtual {p0}, Lorg/xml/sax/SAXParseException;->getLineNumber()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    invoke-virtual {p0}, Lorg/xml/sax/SAXParseException;->getColumnNumber()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p0}, Lorg/xml/sax/SAXParseException;->getSystemId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const/4 v1, 0x2

    aput-object v3, v4, v1

    const/4 v1, 0x3

    aput-object p0, v4, v1

    invoke-static {p1, v4}, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Driver;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public error(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->hadError:Z

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->countCheck(Lorg/xml/sax/SAXParseException;)V

    const-string v0, "ReportErrorHandler.Error"

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->printSAXParseException(Lorg/xml/sax/SAXParseException;Ljava/lang/String;)V

    return-void
.end method

.method public fatalError(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->hadError:Z

    const-string v0, "ReportErrorHandler.Fatal"

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->printSAXParseException(Lorg/xml/sax/SAXParseException;Ljava/lang/String;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidationUnrecoverableException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidationUnrecoverableException;-><init>(Lorg/xml/sax/SAXParseException;)V

    throw v0
.end method

.method public warning(Lorg/xml/sax/SAXParseException;)V
    .registers 3

    const-string v0, "ReportErrorHandler.Warning"

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/driver/textui/ReportErrorHandler;->printSAXParseException(Lorg/xml/sax/SAXParseException;Ljava/lang/String;)V

    return-void
.end method
