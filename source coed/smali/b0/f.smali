###### Class b0.f (b0.f)
.class public Lb0/f;
.super Ljava/lang/Object;

# interfaces
.implements Lb0/d;


# instance fields
.field public a:Lb0/p;

.field public b:Z

.field public c:Z

.field public final d:Lb0/p;

.field public e:Lb0/f$a;

.field public f:I

.field public g:I

.field public h:I

.field public i:Lb0/g;

.field public j:Z

.field public final k:Ljava/util/ArrayList;

.field public final l:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lb0/p;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lb0/f;->a:Lb0/p;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lb0/f;->b:Z

    iput-boolean v1, p0, Lb0/f;->c:Z

    sget-object v2, Lb0/f$a;->a:Lb0/f$a;

    iput-object v2, p0, Lb0/f;->e:Lb0/f$a;

    const/4 v2, 0x1

    iput v2, p0, Lb0/f;->h:I

    iput-object v0, p0, Lb0/f;->i:Lb0/g;

    iput-boolean v1, p0, Lb0/f;->j:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb0/f;->k:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb0/f;->l:Ljava/util/ArrayList;

    iput-object p1, p0, Lb0/f;->d:Lb0/p;

    return-void
.end method


# virtual methods
.method public final a(Lb0/d;)V
    .registers 9

    iget-object p1, p0, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_8
    if-ge v2, v0, :cond_17

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lb0/f;

    iget-boolean v3, v3, Lb0/f;->j:Z

    if-nez v3, :cond_8

    goto :goto_6c

    :cond_17
    const/4 v0, 0x1

    iput-boolean v0, p0, Lb0/f;->c:Z

    iget-object v2, p0, Lb0/f;->a:Lb0/p;

    if-eqz v2, :cond_21

    invoke-interface {v2, p0}, Lb0/d;->a(Lb0/d;)V

    :cond_21
    iget-boolean v2, p0, Lb0/f;->b:Z

    if-eqz v2, :cond_2b

    iget-object p1, p0, Lb0/f;->d:Lb0/p;

    invoke-virtual {p1, p0}, Lb0/p;->a(Lb0/d;)V

    return-void

    :cond_2b
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v3

    const/4 v3, 0x0

    :goto_32
    if-ge v3, v2, :cond_45

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Lb0/f;

    instance-of v6, v5, Lb0/g;

    if-eqz v6, :cond_41

    goto :goto_32

    :cond_41
    add-int/lit8 v1, v1, 0x1

    move-object v4, v5

    goto :goto_32

    :cond_45
    if-eqz v4, :cond_65

    if-ne v1, v0, :cond_65

    iget-boolean p1, v4, Lb0/f;->j:Z

    if-eqz p1, :cond_65

    iget-object p1, p0, Lb0/f;->i:Lb0/g;

    if-eqz p1, :cond_5d

    iget-boolean v0, p1, Lb0/f;->j:Z

    if-eqz v0, :cond_6c

    iget v0, p0, Lb0/f;->h:I

    iget p1, p1, Lb0/f;->g:I

    mul-int v0, v0, p1

    iput v0, p0, Lb0/f;->f:I

    :cond_5d
    iget p1, v4, Lb0/f;->g:I

    iget v0, p0, Lb0/f;->f:I

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lb0/f;->d(I)V

    :cond_65
    iget-object p1, p0, Lb0/f;->a:Lb0/p;

    if-eqz p1, :cond_6c

    invoke-interface {p1, p0}, Lb0/d;->a(Lb0/d;)V

    :cond_6c
    :goto_6c
    return-void
.end method

.method public final b(Lb0/p;)V
    .registers 3

    iget-object v0, p0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean v0, p0, Lb0/f;->j:Z

    if-eqz v0, :cond_c

    invoke-interface {p1, p1}, Lb0/d;->a(Lb0/d;)V

    :cond_c
    return-void
.end method

.method public final c()V
    .registers 2

    iget-object v0, p0, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lb0/f;->j:Z

    iput v0, p0, Lb0/f;->g:I

    iput-boolean v0, p0, Lb0/f;->c:Z

    iput-boolean v0, p0, Lb0/f;->b:Z

    return-void
.end method

.method public d(I)V
    .registers 5

    iget-boolean v0, p0, Lb0/f;->j:Z

    if-eqz v0, :cond_5

    goto :goto_1f

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lb0/f;->j:Z

    iput p1, p0, Lb0/f;->g:I

    iget-object p1, p0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_11
    if-ge v1, v0, :cond_1f

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lb0/d;

    invoke-interface {v2, v2}, Lb0/d;->a(Lb0/d;)V

    goto :goto_11

    :cond_1f
    :goto_1f
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lb0/f;->d:Lb0/p;

    iget-object v1, v1, Lb0/p;->b:La0/h;

    iget-object v1, v1, La0/h;->j0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lb0/f;->e:Lb0/f$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lb0/f;->j:Z

    if-eqz v1, :cond_28

    iget v1, p0, Lb0/f;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_2a

    :cond_28
    const-string v1, "unresolved"

    :goto_2a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ") <t="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":d="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class b0.f.a (b0.f$a)
.class public final enum Lb0/f$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lb0/f$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lb0/f$a;

.field public static final enum b:Lb0/f$a;

.field public static final enum c:Lb0/f$a;

.field public static final enum d:Lb0/f$a;

.field public static final enum e:Lb0/f$a;

.field public static final enum f:Lb0/f$a;

.field public static final enum g:Lb0/f$a;

.field public static final enum h:Lb0/f$a;

.field public static final synthetic i:[Lb0/f$a;


# direct methods
.method static constructor <clinit>()V
    .registers 17

    new-instance v0, Lb0/f$a;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lb0/f$a;->a:Lb0/f$a;

    new-instance v1, Lb0/f$a;

    const-string v3, "HORIZONTAL_DIMENSION"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lb0/f$a;->b:Lb0/f$a;

    new-instance v3, Lb0/f$a;

    const-string v5, "VERTICAL_DIMENSION"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lb0/f$a;->c:Lb0/f$a;

    new-instance v5, Lb0/f$a;

    const-string v7, "LEFT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lb0/f$a;->d:Lb0/f$a;

    new-instance v7, Lb0/f$a;

    const-string v9, "RIGHT"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lb0/f$a;->e:Lb0/f$a;

    new-instance v9, Lb0/f$a;

    const-string v11, "TOP"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lb0/f$a;->f:Lb0/f$a;

    new-instance v11, Lb0/f$a;

    const-string v13, "BOTTOM"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lb0/f$a;->g:Lb0/f$a;

    new-instance v13, Lb0/f$a;

    const-string v15, "BASELINE"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lb0/f$a;->h:Lb0/f$a;

    const/16 v15, 0x8

    new-array v15, v15, [Lb0/f$a;

    aput-object v0, v15, v16

    aput-object v1, v15, v4

    aput-object v3, v15, v6

    aput-object v5, v15, v8

    aput-object v7, v15, v10

    aput-object v9, v15, v12

    aput-object v11, v15, v14

    aput-object v13, v15, v2

    sput-object v15, Lb0/f$a;->i:[Lb0/f$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lb0/f$a;
    .registers 2

    const-class v0, Lb0/f$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lb0/f$a;

    return-object p0
.end method

.method public static values()[Lb0/f$a;
    .registers 1

    sget-object v0, Lb0/f$a;->i:[Lb0/f$a;

    invoke-virtual {v0}, [Lb0/f$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lb0/f$a;

    return-object v0
.end method
