###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Op (com.ctc.wstx.shaded.msv_core.datatype.regexp.Op)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
.super Ljava/lang/Object;


# static fields
.field static final ANCHOR:I = 0x5

.field static final BACKREFERENCE:I = 0x10

.field static final CAPTURE:I = 0xf

.field static final CHAR:I = 0x1

.field static final CLOSURE:I = 0x7

.field static final CONDITION:I = 0x1a

.field static final COUNT:Z = false

.field static final DOT:I = 0x0

.field static final INDEPENDENT:I = 0x18

.field static final LOOKAHEAD:I = 0x14

.field static final LOOKBEHIND:I = 0x16

.field static final MODIFIER:I = 0x19

.field static final NEGATIVELOOKAHEAD:I = 0x15

.field static final NEGATIVELOOKBEHIND:I = 0x17

.field static final NONGREEDYCLOSURE:I = 0x8

.field static final NONGREEDYQUESTION:I = 0xa

.field static final NRANGE:I = 0x4

.field static final QUESTION:I = 0x9

.field static final RANGE:I = 0x3

.field static final STRING:I = 0x6

.field static final UNION:I = 0xb

.field static nofinstances:I


# instance fields
.field next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

.field type:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    return-void
.end method

.method public static createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;-><init>(II)V

    return-object v0
.end method

.method public static createBackReference(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    const/16 v1, 0x10

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;-><init>(II)V

    return-object v0
.end method

.method public static createCapture(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    const/16 v1, 0xf

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;-><init>(II)V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object v0
.end method

.method public static createChar(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;-><init>(II)V

    return-object v0
.end method

.method public static createClosure(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;

    const/4 v1, 0x7

    const/4 v2, -0x1

    invoke-direct {v0, v1, p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;-><init>(III)V

    return-object v0
.end method

.method public static createCondition(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;
    .registers 11

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;

    const/16 v1, 0x1a

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;-><init>(IILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V

    iput-object p0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object v0
.end method

.method public static createDot()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;-><init>(I)V

    return-object v0
.end method

.method public static createIndependent(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;-><init>(I)V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;->setChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V

    iput-object p0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object v0
.end method

.method public static createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;-><init>(I)V

    invoke-virtual {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;->setChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object v0
.end method

.method public static createModifier(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;II)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;
    .registers 6

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;

    const/16 v1, 0x19

    invoke-direct {v0, v1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;-><init>(III)V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;->setChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V

    iput-object p0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object v0
.end method

.method public static createNonGreedyClosure()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;-><init>(I)V

    return-object v0
.end method

.method public static createQuestion(Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    if-eqz p0, :cond_7

    const/16 p0, 0xa

    goto :goto_9

    :cond_7
    const/16 p0, 0x9

    :goto_9
    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;-><init>(I)V

    return-object v0
.end method

.method public static createRange(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$RangeOp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$RangeOp;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$RangeOp;-><init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    return-object v0
.end method

.method public static createString(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$StringOp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$StringOp;

    const/4 v1, 0x6

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$StringOp;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

.method public static createUnion(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;

    const/16 v1, 0xb

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method public elementAt(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    .registers 4

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Internal Error: type="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    .registers 4

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal Error: type="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getData()I
    .registers 4

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal Error: type="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getData2()I
    .registers 4

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal Error: type="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal Error: type="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 4

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal Error: type="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Op.CharOp (com.ctc.wstx.shaded.msv_core.datatype.regexp.Op$CharOp)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CharOp"
.end annotation


# instance fields
.field charData:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;-><init>(I)V

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;->charData:I

    return-void
.end method


# virtual methods
.method public getData()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;->charData:I

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Op.ChildOp (com.ctc.wstx.shaded.msv_core.datatype.regexp.Op$ChildOp)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ChildOp"
.end annotation


# instance fields
.field child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object v0
.end method

.method public setChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;->child:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Op.ConditionOp (com.ctc.wstx.shaded.msv_core.datatype.regexp.Op$ConditionOp)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConditionOp"
.end annotation


# instance fields
.field condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

.field no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

.field refNumber:I

.field yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;


# direct methods
.method public constructor <init>(IILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;-><init>(I)V

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iput-object p5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Op.ModifierOp (com.ctc.wstx.shaded.msv_core.datatype.regexp.Op$ModifierOp)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ModifierOp"
.end annotation


# instance fields
.field v1:I

.field v2:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;-><init>(I)V

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;->v1:I

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;->v2:I

    return-void
.end method


# virtual methods
.method public getData()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;->v1:I

    return v0
.end method

.method public getData2()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;->v2:I

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Op.RangeOp (com.ctc.wstx.shaded.msv_core.datatype.regexp.Op$RangeOp)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$RangeOp;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RangeOp"
.end annotation


# instance fields
.field tok:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;


# direct methods
.method public constructor <init>(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;-><init>(I)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$RangeOp;->tok:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-void
.end method


# virtual methods
.method public getToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$RangeOp;->tok:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Op.StringOp (com.ctc.wstx.shaded.msv_core.datatype.regexp.Op$StringOp)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$StringOp;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StringOp"
.end annotation


# instance fields
.field string:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;-><init>(I)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$StringOp;->string:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$StringOp;->string:Ljava/lang/String;

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Op.UnionOp (com.ctc.wstx.shaded.msv_core.datatype.regexp.Op$UnionOp)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnionOp"
.end annotation


# instance fields
.field branches:Ljava/util/Vector;


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;-><init>(I)V

    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1, p2}, Ljava/util/Vector;-><init>(I)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;->branches:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addElement(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;->branches:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public elementAt(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;->branches:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object p1
.end method

.method public size()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;->branches:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method
