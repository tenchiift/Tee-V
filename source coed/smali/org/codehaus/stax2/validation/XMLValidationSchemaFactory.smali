###### Class org.codehaus.stax2.validation.XMLValidationSchemaFactory (org.codehaus.stax2.validation.XMLValidationSchemaFactory)
.class public abstract Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;
.super Ljava/lang/Object;


# static fields
.field public static final INTERNAL_ID_SCHEMA_DTD:Ljava/lang/String; = "dtd"

.field public static final INTERNAL_ID_SCHEMA_RELAXNG:Ljava/lang/String; = "relaxng"

.field public static final INTERNAL_ID_SCHEMA_TREX:Ljava/lang/String; = "trex"

.field public static final INTERNAL_ID_SCHEMA_W3C:Ljava/lang/String; = "w3c"

.field static final JAXP_PROP_FILENAME:Ljava/lang/String; = "jaxp.properties"

.field public static final P_ENABLE_CACHING:Ljava/lang/String; = "org.codehaus2.stax2.validation.enableCaching"

.field public static final P_IS_NAMESPACE_AWARE:Ljava/lang/String; = "org.codehaus2.stax2.validation.isNamespaceAware"

.field public static final SERVICE_DEFINITION_PATH:Ljava/lang/String; = "META-INF/services/org.codehaus.stax2.validation.XMLValidationSchemaFactory."

.field public static final SYSTEM_PROPERTY_FOR_IMPL:Ljava/lang/String; = "org.codehaus.stax2.validation.XMLValidationSchemaFactory."

.field static final sSchemaIds:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected final mSchemaType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->sSchemaIds:Ljava/util/HashMap;

    const-string v1, "http://www.w3.org/XML/1998/namespace"

    const-string v2, "dtd"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "http://relaxng.org/ns/structure/0.9"

    const-string v2, "relaxng"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "http://www.w3.org/2001/XMLSchema"

    const-string v2, "w3c"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "http://www.thaiopensource.com/trex"

    const-string v2, "trex"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->mSchemaType:Ljava/lang/String;

    return-void
.end method

.method private static createNewInstance(Ljava/lang/ClassLoader;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/FactoryConfigurationError;
        }
    .end annotation

    const-string v0, "XMLValidationSchemaFactory implementation \'"

    if-nez p0, :cond_d

    :try_start_4
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    goto :goto_11

    :catch_9
    move-exception p0

    goto :goto_18

    :catch_b
    move-exception p0

    goto :goto_32

    :cond_d
    invoke-virtual {p0, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    :goto_11
    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;
    :try_end_17
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_17} :catch_b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_9

    return-object p0

    :goto_18
    new-instance v1, Ljavax/xml/stream/FactoryConfigurationError;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' could not be instantiated: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p0}, Ljavax/xml/stream/FactoryConfigurationError;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1

    :goto_32
    new-instance v1, Ljavax/xml/stream/FactoryConfigurationError;

    const-string v2, "\' not found (missing jar in classpath?)"

    invoke-static {v0, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p0}, Ljavax/xml/stream/FactoryConfigurationError;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1
.end method

.method public static newInstance(Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/FactoryConfigurationError;
        }
    .end annotation

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/FactoryConfigurationError;
        }
    .end annotation

    sget-object v0, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->sSchemaIds:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "\')"

    if-eqz v0, :cond_105

    const-string p0, "org.codehaus.stax2.validation.XMLValidationSchemaFactory."

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    :try_start_13
    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_26

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_26

    invoke-static {p1, v3}, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->createNewInstance(Ljava/lang/ClassLoader;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;

    move-result-object p0
    :try_end_23
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_23} :catch_24

    return-object p0

    :catch_24
    move-exception v3

    goto :goto_27

    :cond_26
    move-object v3, v2

    :goto_27
    :try_start_27
    const-string v4, "java.home"

    invoke-static {v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    const-string v6, "lib"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    const-string v6, "jaxp.properties"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_71

    new-instance v4, Ljava/util/Properties;

    invoke-direct {v4}, Ljava/util/Properties;-><init>()V
    :try_end_4b
    .catch Ljava/lang/SecurityException; {:try_start_27 .. :try_end_4b} :catch_57

    :try_start_4b
    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_50} :catch_6a
    .catch Ljava/lang/SecurityException; {:try_start_4b .. :try_end_50} :catch_57

    :try_start_50
    invoke-virtual {v4, v6}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_6c

    :try_start_53
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_56} :catch_59
    .catch Ljava/lang/SecurityException; {:try_start_53 .. :try_end_56} :catch_57

    goto :goto_59

    :catch_57
    move-exception v3

    goto :goto_71

    :catch_59
    :goto_59
    :try_start_59
    invoke-virtual {v4, p0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_71

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_71

    invoke-static {p1, v4}, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->createNewInstance(Ljava/lang/ClassLoader;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;

    move-result-object p0
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_69} :catch_6a
    .catch Ljava/lang/SecurityException; {:try_start_59 .. :try_end_69} :catch_57

    return-object p0

    :catch_6a
    nop

    goto :goto_71

    :catchall_6c
    move-exception v4

    :try_start_6d
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_70
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_70} :catch_70
    .catch Ljava/lang/SecurityException; {:try_start_6d .. :try_end_70} :catch_57

    :catch_70
    :try_start_70
    throw v4
    :try_end_71
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_71} :catch_6a
    .catch Ljava/lang/SecurityException; {:try_start_70 .. :try_end_71} :catch_57

    :cond_71
    :goto_71
    const-string v4, "META-INF/services/org.codehaus.stax2.validation.XMLValidationSchemaFactory."

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_83

    :try_start_79
    invoke-static {v0}, Ljava/lang/ClassLoader;->getSystemResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object v4

    goto :goto_87

    :catch_7e
    nop

    goto :goto_d6

    :catch_80
    move-exception p1

    move-object v3, p1

    goto :goto_d6

    :cond_83
    invoke-virtual {p1, v0}, Ljava/lang/ClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object v4

    :goto_87
    if-eqz v4, :cond_d6

    :cond_89
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_d6

    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/URL;

    invoke-virtual {v5}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v5

    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    const-string v8, "ISO-8859-1"

    invoke-direct {v7, v5, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_a5
    .catch Ljava/lang/SecurityException; {:try_start_79 .. :try_end_a5} :catch_80
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_a5} :catch_7e

    :cond_a5
    :try_start_a5
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_c1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_a5

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7
    :try_end_ba
    .catchall {:try_start_a5 .. :try_end_ba} :catchall_bf

    const/16 v8, 0x23

    if-eq v7, v8, :cond_a5

    goto :goto_c2

    :catchall_bf
    move-exception p1

    goto :goto_d2

    :cond_c1
    move-object v5, v2

    :goto_c2
    :try_start_c2
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V

    if-eqz v5, :cond_89

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_89

    invoke-static {p1, v5}, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->createNewInstance(Ljava/lang/ClassLoader;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;

    move-result-object p0

    return-object p0

    :goto_d2
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V

    throw p1
    :try_end_d6
    .catch Ljava/lang/SecurityException; {:try_start_c2 .. :try_end_d6} :catch_80
    .catch Ljava/io/IOException; {:try_start_c2 .. :try_end_d6} :catch_7e

    :cond_d6
    :goto_d6
    const-string p1, "No XMLValidationSchemaFactory implementation class specified or accessible (via system property \'"

    const-string v2, "\', or service definition under \'"

    invoke-static {p1, p0, v2, v0, v1}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz v3, :cond_ff

    new-instance p1, Ljavax/xml/stream/FactoryConfigurationError;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " (possibly caused by: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, v3}, Ljavax/xml/stream/FactoryConfigurationError;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw p1

    :cond_ff
    new-instance p1, Ljavax/xml/stream/FactoryConfigurationError;

    invoke-direct {p1, p0}, Ljavax/xml/stream/FactoryConfigurationError;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_105
    new-instance p1, Ljavax/xml/stream/FactoryConfigurationError;

    const-string v0, "Unrecognized schema type (id \'"

    invoke-static {v0, p0, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljavax/xml/stream/FactoryConfigurationError;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public abstract createSchema(Ljava/io/File;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public createSchema(Ljava/io/InputStream;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->createSchema(Ljava/io/InputStream;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1

    return-object p1
.end method

.method public createSchema(Ljava/io/InputStream;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v0}, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->createSchema(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1

    return-object p1
.end method

.method public abstract createSchema(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public createSchema(Ljava/io/Reader;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->createSchema(Ljava/io/Reader;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1

    return-object p1
.end method

.method public abstract createSchema(Ljava/io/Reader;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract createSchema(Ljava/net/URL;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract getProperty(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public final getSchemaType()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;->mSchemaType:Ljava/lang/String;

    return-object v0
.end method

.method public abstract isPropertySupported(Ljava/lang/String;)Z
.end method

.method public abstract setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
.end method
