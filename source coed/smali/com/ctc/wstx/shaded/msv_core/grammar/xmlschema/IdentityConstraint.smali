###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.IdentityConstraint (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.IdentityConstraint)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final fields:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

.field public final localName:Ljava/lang/String;

.field public final namespaceURI:Ljava/lang/String;

.field public final selectors:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->namespaceURI:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->selectors:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->fields:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    return-void
.end method
