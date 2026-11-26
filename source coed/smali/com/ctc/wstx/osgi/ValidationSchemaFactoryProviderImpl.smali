###### Class com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl (com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl)
.class public abstract Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/osgi/Stax2ValidationSchemaFactoryProvider;


# instance fields
.field final mSchemaType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;->mSchemaType:Ljava/lang/String;

    return-void
.end method

.method public static createAll()[Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl$DTD;

    invoke-direct {v0}, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl$DTD;-><init>()V

    new-instance v1, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl$RelaxNG;

    invoke-direct {v1}, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl$RelaxNG;-><init>()V

    new-instance v2, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl$W3CSchema;

    invoke-direct {v2}, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl$W3CSchema;-><init>()V

    const/4 v3, 0x3

    new-array v3, v3, [Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    return-object v3
.end method


# virtual methods
.method public abstract createValidationSchemaFactory()Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;
.end method

.method public getProperties()Ljava/util/Properties;
    .registers 4

    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    const-string v1, "org.codehaus.stax2.implName"

    invoke-static {}, Lcom/ctc/wstx/api/ValidatorConfig;->getImplName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "org.codehaus.stax2.implVersion"

    invoke-static {}, Lcom/ctc/wstx/api/ValidatorConfig;->getImplVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "org.codehaus.stax2.validation.schemaType"

    iget-object v2, p0, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;->mSchemaType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    return-object v0
.end method

.method public getSchemaType()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;->mSchemaType:Ljava/lang/String;

    return-object v0
.end method

###### Class com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl.DTD (com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl$DTD)
.class final Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl$DTD;
.super Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DTD"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "http://www.w3.org/XML/1998/namespace"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public createValidationSchemaFactory()Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/dtd/DTDSchemaFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/dtd/DTDSchemaFactory;-><init>()V

    return-object v0
.end method

###### Class com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl.RelaxNG (com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl$RelaxNG)
.class final Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl$RelaxNG;
.super Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RelaxNG"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "http://relaxng.org/ns/structure/0.9"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public createValidationSchemaFactory()Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/msv/RelaxNGSchemaFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/msv/RelaxNGSchemaFactory;-><init>()V

    return-object v0
.end method

###### Class com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl.W3CSchema (com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl$W3CSchema)
.class final Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl$W3CSchema;
.super Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "W3CSchema"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "http://www.w3.org/2001/XMLSchema"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public createValidationSchemaFactory()Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/msv/W3CSchemaFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/msv/W3CSchemaFactory;-><init>()V

    return-object v0
.end method
