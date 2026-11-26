###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.CommandLineTester (com.ctc.wstx.shaded.msv_core.datatype.xsd.CommandLineTester)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/CommandLineTester;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static help()V
    .registers 2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "base <typeName>\n  set base type name.\n  this will reset all the facets you\'ve added\nadd <facet name> <facet value>\n  add facet\ntest <value>\n  test if the value is accepted by the current base type and facets\nquit\n  quit this tool"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "XML Schema Part 2 command line tool"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    new-instance p0, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    sget-object v1, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-direct {v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    :goto_1a
    :try_start_1a
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "-->"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/util/StringTokenizer;

    invoke-direct {v2, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    const-string v3, "base"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_55

    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->getTypeByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v1

    if-nez v1, :cond_4e

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "no such type"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1a

    :catch_48
    move-exception v1

    goto/16 :goto_d2

    :catch_4b
    move-exception v1

    goto/16 :goto_e3

    :cond_4e
    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    invoke-direct {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    move-object v0, v2

    goto :goto_1a

    :cond_55
    const-string v3, "add"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_6b

    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->addFacet(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    goto :goto_1a

    :cond_6b
    const-string v3, "test"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c4

    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    const-string v3, "anonymous"

    invoke-virtual {v0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v2

    invoke-interface {v2, v1, v4}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->isValid(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z

    move-result v3

    if-eqz v3, :cond_8d

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "valid value"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_8c
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_1a .. :try_end_8c} :catch_4b
    .catch Ljava/util/NoSuchElementException; {:try_start_1a .. :try_end_8c} :catch_d7
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_8c} :catch_48

    goto :goto_1a

    :cond_8d
    :try_start_8d
    invoke-interface {v2, v1, v4}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->checkValid(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "valid"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_97
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_8d .. :try_end_97} :catch_98
    .catch Ljava/util/NoSuchElementException; {:try_start_8d .. :try_end_97} :catch_d7
    .catch Ljava/lang/RuntimeException; {:try_start_8d .. :try_end_97} :catch_48

    goto :goto_1a

    :catch_98
    move-exception v1

    :try_start_99
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_a8

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "invalid: no diagnosys available"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_1a

    :cond_a8
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "invalid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_1a

    :cond_c4
    const-string v2, "quit"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_cd

    return-void

    :cond_cd
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/CommandLineTester;->help()V
    :try_end_d0
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_99 .. :try_end_d0} :catch_4b
    .catch Ljava/util/NoSuchElementException; {:try_start_99 .. :try_end_d0} :catch_d7
    .catch Ljava/lang/RuntimeException; {:try_start_99 .. :try_end_d0} :catch_48

    goto/16 :goto_1a

    :goto_d2
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_1a

    :catch_d7
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "???"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/CommandLineTester;->help()V

    goto/16 :goto_1a

    :goto_e3
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "DatatypeException: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_1a
.end method
