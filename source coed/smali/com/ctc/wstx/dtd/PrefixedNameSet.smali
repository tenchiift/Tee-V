###### Class com.ctc.wstx.dtd.PrefixedNameSet (com.ctc.wstx.dtd.PrefixedNameSet)
.class public abstract Lcom/ctc/wstx/dtd/PrefixedNameSet;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract appendNames(Ljava/lang/StringBuilder;Ljava/lang/String;)V
.end method

.method public abstract contains(Lcom/ctc/wstx/util/PrefixedName;)Z
.end method

.method public abstract hasMultiple()Z
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, ", "

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/dtd/PrefixedNameSet;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final toString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/dtd/PrefixedNameSet;->appendNames(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
