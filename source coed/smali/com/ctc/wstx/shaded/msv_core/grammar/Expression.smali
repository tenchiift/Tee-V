###### Class com.ctc.wstx.shaded.msv_core.grammar.Expression (com.ctc.wstx.shaded.msv_core.grammar.Expression)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field public static final epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field public static final nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field private static final serialVersionUID:J = -0x7e77d17b1ca81b1L


# instance fields
.field private transient cachedHashCode:I

.field private epsilonReducibility:Ljava/lang/Boolean;

.field private expandedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field public transient verifierTag:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression$EpsilonExpression;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression$EpsilonExpression;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression$NullSetExpression;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression$NullSetExpression;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression$AnyStringExpression;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression$AnyStringExpression;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->expandedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->verifierTag:Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->cachedHashCode:I

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->expandedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->verifierTag:Ljava/lang/Object;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->setHashCode(I)V

    return-void
.end method

.method public static hashCode(Ljava/lang/Object;I)I
    .registers 2

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, p1

    return p0
.end method

.method public static hashCode(Ljava/lang/Object;Ljava/lang/Object;I)I
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    add-int/2addr p1, p0

    add-int/2addr p1, p2

    return p1
.end method

.method private final setHashCode(I)V
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    xor-int/2addr p1, v0

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->cachedHashCode:I

    return-void
.end method


# virtual methods
.method public abstract calcEpsilonReducibility()Z
.end method

.method public abstract calcHashCode()I
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->expandedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-nez v0, :cond_10

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Z)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->expandedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_10
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->expandedExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->cachedHashCode:I

    return v0
.end method

.method public isEpsilonReducible()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilonReducibility:Ljava/lang/Boolean;

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->calcEpsilonReducibility()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_f

    :cond_d
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_f
    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilonReducibility:Ljava/lang/Boolean;

    :cond_11
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilonReducibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final peelOccurence()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    instance-of v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    if-eqz v0, :cond_1d

    move-object v0, p0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v1, v2, :cond_14

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->peelOccurence()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    return-object v0

    :cond_14
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v2, :cond_1d

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->peelOccurence()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    return-object v0

    :cond_1d
    instance-of v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;

    if-eqz v0, :cond_2b

    move-object v0, p0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->peelOccurence()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    return-object v0

    :cond_2b
    return-object p0
.end method

.method public readResolve()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->calcHashCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->setHashCode(I)V

    return-object p0
.end method

.method public abstract visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public abstract visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public abstract visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

.method public abstract visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;)Z
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorBoolean;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;)Z

    move-result p1

    return p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.Expression.AnyStringExpression (com.ctc.wstx.shaded.msv_core.grammar.Expression$AnyStringExpression)
.class Lcom/ctc/wstx/shaded/msv_core/grammar/Expression$AnyStringExpression;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AnyStringExpression"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;-><init>()V

    return-void
.end method


# virtual methods
.method public calcEpsilonReducibility()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final calcHashCode()I
    .registers 2

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public readResolve()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;->onAnyString()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;->onAnyString()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;->onAnyString()V

    return-void
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;)Z
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;->onAnyString()Z

    move-result p1

    return p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.Expression.EpsilonExpression (com.ctc.wstx.shaded.msv_core.grammar.Expression$EpsilonExpression)
.class Lcom/ctc/wstx/shaded/msv_core/grammar/Expression$EpsilonExpression;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EpsilonExpression"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;-><init>()V

    return-void
.end method


# virtual methods
.method public calcEpsilonReducibility()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final calcHashCode()I
    .registers 2

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public readResolve()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;->onEpsilon()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;->onEpsilon()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;->onEpsilon()V

    return-void
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;)Z
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;->onEpsilon()Z

    move-result p1

    return p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.Expression.NullSetExpression (com.ctc.wstx.shaded.msv_core.grammar.Expression$NullSetExpression)
.class Lcom/ctc/wstx/shaded/msv_core/grammar/Expression$NullSetExpression;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NullSetExpression"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;-><init>()V

    return-void
.end method


# virtual methods
.method public calcEpsilonReducibility()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final calcHashCode()I
    .registers 2

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public readResolve()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;->onNullSet()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;->onNullSet()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;->onNullSet()V

    return-void
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;)Z
    .registers 2

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorBoolean;->onNullSet()Z

    move-result p1

    return p1
.end method
