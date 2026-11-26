###### Class com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierConfigurationException (com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierConfigurationException)
.class public Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;
.super Ljava/lang/Exception;


# instance fields
.field private cause_:Ljava/lang/Exception;


# direct methods
.method public constructor <init>(Ljava/lang/Exception;)V
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;->cause_:Ljava/lang/Exception;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;->cause_:Ljava/lang/Exception;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;->cause_:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public getCauseException()Ljava/lang/Exception;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;->cause_:Ljava/lang/Exception;

    return-object v0
.end method

.method public getException()Ljava/lang/Exception;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;->cause_:Ljava/lang/Exception;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    return-object p0
.end method

.method public printStackTrace()V
    .registers 4

    new-instance v0, Ljava/io/PrintWriter;

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;->printStackTrace(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public printStackTrace(Ljava/io/PrintStream;)V
    .registers 3

    new-instance v0, Ljava/io/PrintWriter;

    invoke-direct {v0, p1}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;->printStackTrace(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public printStackTrace(Ljava/io/PrintWriter;)V
    .registers 4

    if-nez p1, :cond_a

    new-instance p1, Ljava/io/PrintWriter;

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const/4 v1, 0x1

    invoke-direct {p1, v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;Z)V

    :cond_a
    invoke-super {p0, p1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;->cause_:Ljava/lang/Exception;

    if-eqz v0, :cond_1e

    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    const-string v0, "StackTrace of Original Exception:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;->cause_:Ljava/lang/Exception;

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    :cond_1e
    return-void
.end method
