###### Class o3.g (o3.g)
.class public final Lo3/g;
.super Ljava/lang/Object;


# instance fields
.field public a:Lo3/g$e0;

.field public final b:Lo3/b$p;

.field public final c:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/g;->a:Lo3/g$e0;

    new-instance v0, Lo3/b$p;

    invoke-direct {v0}, Lo3/b$p;-><init>()V

    iput-object v0, p0, Lo3/g;->b:Lo3/b$p;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lo3/g;->c:Ljava/util/HashMap;

    return-void
.end method

.method public static b(Lo3/g$i0;Ljava/lang/String;)Lo3/g$k0;
    .registers 5

    move-object v0, p0

    check-cast v0, Lo3/g$k0;

    iget-object v1, v0, Lo3/g$k0;->c:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    return-object v0

    :cond_c
    invoke-interface {p0}, Lo3/g$i0;->a()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_14
    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/g$m0;

    instance-of v1, v0, Lo3/g$k0;

    if-nez v1, :cond_25

    goto :goto_14

    :cond_25
    move-object v1, v0

    check-cast v1, Lo3/g$k0;

    iget-object v2, v1, Lo3/g$k0;->c:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_31

    return-object v1

    :cond_31
    instance-of v1, v0, Lo3/g$i0;

    if-eqz v1, :cond_14

    check-cast v0, Lo3/g$i0;

    invoke-static {v0, p1}, Lo3/g;->b(Lo3/g$i0;Ljava/lang/String;)Lo3/g$k0;

    move-result-object v0

    if-eqz v0, :cond_14

    return-object v0

    :cond_3e
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final a()Lo3/g$a;
    .registers 8

    iget-object v0, p0, Lo3/g;->a:Lo3/g$e0;

    iget-object v1, v0, Lo3/g$e0;->r:Lo3/g$o;

    iget-object v0, v0, Lo3/g$e0;->s:Lo3/g$o;

    const/high16 v2, -0x40800000    # -1.0f

    if-eqz v1, :cond_56

    invoke-virtual {v1}, Lo3/g$o;->g()Z

    move-result v3

    if-nez v3, :cond_56

    iget-object v3, v1, Lo3/g$o;->b:Lo3/g$c1;

    sget-object v4, Lo3/g$c1;->e:Lo3/g$c1;

    if-eq v3, v4, :cond_56

    sget-object v5, Lo3/g$c1;->b:Lo3/g$c1;

    if-eq v3, v5, :cond_56

    sget-object v6, Lo3/g$c1;->c:Lo3/g$c1;

    if-ne v3, v6, :cond_1f

    goto :goto_56

    :cond_1f
    invoke-virtual {v1}, Lo3/g$o;->c()F

    move-result v1

    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Lo3/g$o;->g()Z

    move-result v3

    if-nez v3, :cond_39

    iget-object v3, v0, Lo3/g$o;->b:Lo3/g$c1;

    if-eq v3, v4, :cond_39

    if-eq v3, v5, :cond_39

    if-ne v3, v6, :cond_34

    goto :goto_39

    :cond_34
    invoke-virtual {v0}, Lo3/g$o;->c()F

    move-result v0

    goto :goto_4f

    :cond_39
    :goto_39
    new-instance v0, Lo3/g$a;

    invoke-direct {v0, v2, v2, v2, v2}, Lo3/g$a;-><init>(FFFF)V

    return-object v0

    :cond_3f
    iget-object v0, p0, Lo3/g;->a:Lo3/g$e0;

    iget-object v0, v0, Lo3/g$q0;->o:Lo3/g$a;

    if-eqz v0, :cond_4e

    iget v2, v0, Lo3/g$a;->d:F

    mul-float v2, v2, v1

    iget v0, v0, Lo3/g$a;->c:F

    div-float v0, v2, v0

    goto :goto_4f

    :cond_4e
    move v0, v1

    :goto_4f
    new-instance v2, Lo3/g$a;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, v1, v0}, Lo3/g$a;-><init>(FFFF)V

    return-object v2

    :cond_56
    :goto_56
    new-instance v0, Lo3/g$a;

    invoke-direct {v0, v2, v2, v2, v2}, Lo3/g$a;-><init>(FFFF)V

    return-object v0
.end method

.method public final c(II)Landroid/graphics/Picture;
    .registers 8

    new-instance v0, Landroid/graphics/Picture;

    invoke-direct {v0}, Landroid/graphics/Picture;-><init>()V

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Picture;->beginRecording(II)Landroid/graphics/Canvas;

    move-result-object v1

    new-instance v2, Lo3/f;

    invoke-direct {v2}, Lo3/f;-><init>()V

    int-to-float p1, p1

    int-to-float p2, p2

    new-instance v3, Lo3/g$a;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4, p1, p2}, Lo3/g$a;-><init>(FFFF)V

    iput-object v3, v2, Lo3/f;->b:Lo3/g$a;

    new-instance p1, Lo3/h;

    invoke-direct {p1, v1}, Lo3/h;-><init>(Landroid/graphics/Canvas;)V

    invoke-virtual {p1, p0, v2}, Lo3/h;->J(Lo3/g;Lo3/f;)V

    invoke-virtual {v0}, Landroid/graphics/Picture;->endRecording()V

    return-object v0
.end method

.method public final d(Ljava/lang/String;)Lo3/g$k0;
    .registers 5

    if-nez p1, :cond_4

    goto/16 :goto_94

    :cond_4
    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_23

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v1, "\\\""

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    goto :goto_40

    :cond_23
    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v1, "\\\'"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_40
    :goto_40
    const-string v0, "\\\n"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\A"

    const-string v1, "\n"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v2, :cond_94

    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_94

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_92

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_6b

    goto :goto_92

    :cond_6b
    iget-object v0, p0, Lo3/g;->a:Lo3/g$e0;

    iget-object v0, v0, Lo3/g$k0;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    iget-object p1, p0, Lo3/g;->a:Lo3/g$e0;

    goto :goto_93

    :cond_78
    iget-object v0, p0, Lo3/g;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo3/g$k0;

    goto :goto_93

    :cond_87
    iget-object v1, p0, Lo3/g;->a:Lo3/g$e0;

    invoke-static {v1, p1}, Lo3/g;->b(Lo3/g$i0;Ljava/lang/String;)Lo3/g$k0;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v1

    goto :goto_93

    :cond_92
    :goto_92
    const/4 p1, 0x0

    :goto_93
    return-object p1

    :cond_94
    :goto_94
    const/4 p1, 0x0

    return-object p1
.end method

###### Class o3.g.a (o3.g$a)
.class public final Lo3/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:F

.field public b:F

.field public c:F

.field public d:F


# direct methods
.method public constructor <init>(FFFF)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lo3/g$a;->a:F

    iput p2, p0, Lo3/g$a;->b:F

    iput p3, p0, Lo3/g$a;->c:F

    iput p4, p0, Lo3/g$a;->d:F

    return-void
.end method

.method public constructor <init>(Lo3/g$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lo3/g$a;->a:F

    iput v0, p0, Lo3/g$a;->a:F

    iget v0, p1, Lo3/g$a;->b:F

    iput v0, p0, Lo3/g$a;->b:F

    iget v0, p1, Lo3/g$a;->c:F

    iput v0, p0, Lo3/g$a;->c:F

    iget p1, p1, Lo3/g$a;->d:F

    iput p1, p0, Lo3/g$a;->d:F

    return-void
.end method


# virtual methods
.method public final a()F
    .registers 3

    iget v0, p0, Lo3/g$a;->a:F

    iget v1, p0, Lo3/g$a;->c:F

    add-float/2addr v0, v1

    return v0
.end method

.method public final b()F
    .registers 3

    iget v0, p0, Lo3/g$a;->b:F

    iget v1, p0, Lo3/g$a;->d:F

    add-float/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lo3/g$a;->a:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lo3/g$a;->b:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lo3/g$a;->c:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lo3/g$a;->d:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.g.a0 (o3.g$a0)
.class public final Lo3/g$a0;
.super Lo3/g$k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a0"
.end annotation


# instance fields
.field public o:Lo3/g$o;

.field public p:Lo3/g$o;

.field public q:Lo3/g$o;

.field public r:Lo3/g$o;

.field public s:Lo3/g$o;

.field public t:Lo3/g$o;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$k;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "rect"

    return-object v0
.end method

###### Class o3.g.a1 (o3.g$a1)
.class public interface abstract Lo3/g$a1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a1"
.end annotation

###### Class o3.g.b (o3.g$b)
.class public final Lo3/g$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:Lo3/g$o;

.field public b:Lo3/g$o;

.field public c:Lo3/g$o;

.field public d:Lo3/g$o;

###### Class o3.g.b0 (o3.g$b0)
.class public final Lo3/g$b0;
.super Lo3/g$k0;

# interfaces
.implements Lo3/g$i0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b0"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$k0;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lo3/g$m0;",
            ">;"
        }
    .end annotation

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0
.end method

.method public final h(Lo3/g$m0;)V
    .registers 2

    return-void
.end method

.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "solidColor"

    return-object v0
.end method

###### Class o3.g.b1 (o3.g$b1)
.class public final Lo3/g$b1;
.super Lo3/g$m0;

# interfaces
.implements Lo3/g$w0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b1"
.end annotation


# instance fields
.field public c:Ljava/lang/String;


# virtual methods
.method public final d()Lo3/g$a1;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TextChild: \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lo3/g$b1;->c:Ljava/lang/String;

    const-string v2, "\'"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.g.c (o3.g$c)
.class public final Lo3/g$c;
.super Lo3/g$k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public o:Lo3/g$o;

.field public p:Lo3/g$o;

.field public q:Lo3/g$o;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$k;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "circle"

    return-object v0
.end method

###### Class o3.g.c0 (o3.g$c0)
.class public final Lo3/g$c0;
.super Lo3/g$k0;

# interfaces
.implements Lo3/g$i0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c0"
.end annotation


# instance fields
.field public h:Ljava/lang/Float;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$k0;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lo3/g$m0;",
            ">;"
        }
    .end annotation

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0
.end method

.method public final h(Lo3/g$m0;)V
    .registers 2

    return-void
.end method

.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "stop"

    return-object v0
.end method

###### Class o3.g.c1 (o3.g$c1)
.class public final enum Lo3/g$c1;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c1"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$c1;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$c1;

.field public static final enum b:Lo3/g$c1;

.field public static final enum c:Lo3/g$c1;

.field public static final enum d:Lo3/g$c1;

.field public static final enum e:Lo3/g$c1;

.field public static final synthetic f:[Lo3/g$c1;


# direct methods
.method static constructor <clinit>()V
    .registers 19

    new-instance v0, Lo3/g$c1;

    const-string v1, "px"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$c1;->a:Lo3/g$c1;

    new-instance v1, Lo3/g$c1;

    const-string v3, "em"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$c1;->b:Lo3/g$c1;

    new-instance v3, Lo3/g$c1;

    const-string v5, "ex"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/g$c1;->c:Lo3/g$c1;

    new-instance v5, Lo3/g$c1;

    const-string v7, "in"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v7, Lo3/g$c1;

    const-string v9, "cm"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v9, Lo3/g$c1;

    const-string v11, "mm"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v11, Lo3/g$c1;

    const-string v13, "pt"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lo3/g$c1;->d:Lo3/g$c1;

    new-instance v13, Lo3/g$c1;

    const-string v15, "pc"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v15, Lo3/g$c1;

    const/16 v17, 0x7

    const-string v2, "percent"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lo3/g$c1;->e:Lo3/g$c1;

    const/16 v2, 0x9

    new-array v2, v2, [Lo3/g$c1;

    aput-object v0, v2, v16

    aput-object v1, v2, v18

    aput-object v3, v2, v6

    aput-object v5, v2, v8

    aput-object v7, v2, v10

    aput-object v9, v2, v12

    aput-object v11, v2, v14

    aput-object v13, v2, v17

    aput-object v15, v2, v4

    sput-object v2, Lo3/g$c1;->f:[Lo3/g$c1;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$c1;
    .registers 2

    const-class v0, Lo3/g$c1;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$c1;

    return-object p0
.end method

.method public static values()[Lo3/g$c1;
    .registers 1

    sget-object v0, Lo3/g$c1;->f:[Lo3/g$c1;

    invoke-virtual {v0}, [Lo3/g$c1;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$c1;

    return-object v0
.end method

###### Class o3.g.d (o3.g$d)
.class public final Lo3/g$d;
.super Lo3/g$l;

# interfaces
.implements Lo3/g$s;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public o:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$l;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "clipPath"

    return-object v0
.end method

###### Class o3.g.d0 (o3.g$d0)
.class public final Lo3/g$d0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d0"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lo3/g$d0$e;,
        Lo3/g$d0$i;,
        Lo3/g$d0$h;,
        Lo3/g$d0$g;,
        Lo3/g$d0$f;,
        Lo3/g$d0$b;,
        Lo3/g$d0$d;,
        Lo3/g$d0$c;,
        Lo3/g$d0$a;
    }
.end annotation


# instance fields
.field public A:Ljava/lang/Boolean;

.field public B:Ljava/lang/Boolean;

.field public C:Lo3/g$n0;

.field public D:Ljava/lang/Float;

.field public E:Ljava/lang/String;

.field public F:Lo3/g$d0$a;

.field public G:Ljava/lang/String;

.field public H:Lo3/g$n0;

.field public I:Ljava/lang/Float;

.field public J:Lo3/g$n0;

.field public K:Ljava/lang/Float;

.field public L:Lo3/g$d0$i;

.field public M:Lo3/g$d0$e;

.field public a:J

.field public b:Lo3/g$n0;

.field public c:Lo3/g$d0$a;

.field public d:Ljava/lang/Float;

.field public e:Lo3/g$n0;

.field public f:Ljava/lang/Float;

.field public g:Lo3/g$o;

.field public h:Lo3/g$d0$c;

.field public i:Lo3/g$d0$d;

.field public j:Ljava/lang/Float;

.field public k:[Lo3/g$o;

.field public l:Lo3/g$o;

.field public m:Ljava/lang/Float;

.field public n:Lo3/g$e;

.field public o:Ljava/util/ArrayList;

.field public p:Lo3/g$o;

.field public q:Ljava/lang/Integer;

.field public r:Lo3/g$d0$b;

.field public s:Lo3/g$d0$g;

.field public t:Lo3/g$d0$h;

.field public u:Lo3/g$d0$f;

.field public v:Ljava/lang/Boolean;

.field public w:Lo3/g$b;

.field public x:Ljava/lang/String;

.field public y:Ljava/lang/String;

.field public z:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lo3/g$d0;->a:J

    return-void
.end method

.method public static a()Lo3/g$d0;
    .registers 8

    new-instance v0, Lo3/g$d0;

    invoke-direct {v0}, Lo3/g$d0;-><init>()V

    const-wide/16 v1, -0x1

    iput-wide v1, v0, Lo3/g$d0;->a:J

    sget-object v1, Lo3/g$e;->b:Lo3/g$e;

    iput-object v1, v0, Lo3/g$d0;->b:Lo3/g$n0;

    sget-object v2, Lo3/g$d0$a;->a:Lo3/g$d0$a;

    iput-object v2, v0, Lo3/g$d0;->c:Lo3/g$d0$a;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iput-object v4, v0, Lo3/g$d0;->d:Ljava/lang/Float;

    const/4 v5, 0x0

    iput-object v5, v0, Lo3/g$d0;->e:Lo3/g$n0;

    iput-object v4, v0, Lo3/g$d0;->f:Ljava/lang/Float;

    new-instance v6, Lo3/g$o;

    invoke-direct {v6, v3}, Lo3/g$o;-><init>(F)V

    iput-object v6, v0, Lo3/g$d0;->g:Lo3/g$o;

    sget-object v3, Lo3/g$d0$c;->a:Lo3/g$d0$c;

    iput-object v3, v0, Lo3/g$d0;->h:Lo3/g$d0$c;

    sget-object v3, Lo3/g$d0$d;->a:Lo3/g$d0$d;

    iput-object v3, v0, Lo3/g$d0;->i:Lo3/g$d0$d;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, v0, Lo3/g$d0;->j:Ljava/lang/Float;

    iput-object v5, v0, Lo3/g$d0;->k:[Lo3/g$o;

    new-instance v3, Lo3/g$o;

    const/4 v6, 0x0

    invoke-direct {v3, v6}, Lo3/g$o;-><init>(F)V

    iput-object v3, v0, Lo3/g$d0;->l:Lo3/g$o;

    iput-object v4, v0, Lo3/g$d0;->m:Ljava/lang/Float;

    iput-object v1, v0, Lo3/g$d0;->n:Lo3/g$e;

    iput-object v5, v0, Lo3/g$d0;->o:Ljava/util/ArrayList;

    new-instance v3, Lo3/g$o;

    const/high16 v6, 0x41400000    # 12.0f

    sget-object v7, Lo3/g$c1;->d:Lo3/g$c1;

    invoke-direct {v3, v6, v7}, Lo3/g$o;-><init>(FLo3/g$c1;)V

    iput-object v3, v0, Lo3/g$d0;->p:Lo3/g$o;

    const/16 v3, 0x190

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v0, Lo3/g$d0;->q:Ljava/lang/Integer;

    sget-object v3, Lo3/g$d0$b;->a:Lo3/g$d0$b;

    iput-object v3, v0, Lo3/g$d0;->r:Lo3/g$d0$b;

    sget-object v3, Lo3/g$d0$g;->a:Lo3/g$d0$g;

    iput-object v3, v0, Lo3/g$d0;->s:Lo3/g$d0$g;

    sget-object v3, Lo3/g$d0$h;->a:Lo3/g$d0$h;

    iput-object v3, v0, Lo3/g$d0;->t:Lo3/g$d0$h;

    sget-object v3, Lo3/g$d0$f;->a:Lo3/g$d0$f;

    iput-object v3, v0, Lo3/g$d0;->u:Lo3/g$d0$f;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$d0;->v:Ljava/lang/Boolean;

    iput-object v5, v0, Lo3/g$d0;->w:Lo3/g$b;

    iput-object v5, v0, Lo3/g$d0;->x:Ljava/lang/String;

    iput-object v5, v0, Lo3/g$d0;->y:Ljava/lang/String;

    iput-object v5, v0, Lo3/g$d0;->z:Ljava/lang/String;

    iput-object v3, v0, Lo3/g$d0;->A:Ljava/lang/Boolean;

    iput-object v3, v0, Lo3/g$d0;->B:Ljava/lang/Boolean;

    iput-object v1, v0, Lo3/g$d0;->C:Lo3/g$n0;

    iput-object v4, v0, Lo3/g$d0;->D:Ljava/lang/Float;

    iput-object v5, v0, Lo3/g$d0;->E:Ljava/lang/String;

    iput-object v2, v0, Lo3/g$d0;->F:Lo3/g$d0$a;

    iput-object v5, v0, Lo3/g$d0;->G:Ljava/lang/String;

    iput-object v5, v0, Lo3/g$d0;->H:Lo3/g$n0;

    iput-object v4, v0, Lo3/g$d0;->I:Ljava/lang/Float;

    iput-object v5, v0, Lo3/g$d0;->J:Lo3/g$n0;

    iput-object v4, v0, Lo3/g$d0;->K:Ljava/lang/Float;

    sget-object v1, Lo3/g$d0$i;->a:Lo3/g$d0$i;

    iput-object v1, v0, Lo3/g$d0;->L:Lo3/g$d0$i;

    sget-object v1, Lo3/g$d0$e;->a:Lo3/g$d0$e;

    iput-object v1, v0, Lo3/g$d0;->M:Lo3/g$d0$e;

    return-object v0
.end method


# virtual methods
.method public final clone()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/g$d0;

    iget-object v1, p0, Lo3/g$d0;->k:[Lo3/g$o;

    if-eqz v1, :cond_12

    invoke-virtual {v1}, [Lo3/g$o;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lo3/g$o;

    iput-object v1, v0, Lo3/g$d0;->k:[Lo3/g$o;

    :cond_12
    return-object v0
.end method

###### Class o3.g.d0.a (o3.g$d0$a)
.class public final enum Lo3/g$d0$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$d0$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$d0$a;

.field public static final enum b:Lo3/g$d0$a;

.field public static final synthetic c:[Lo3/g$d0$a;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lo3/g$d0$a;

    const-string v1, "NonZero"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$d0$a;->a:Lo3/g$d0$a;

    new-instance v1, Lo3/g$d0$a;

    const-string v3, "EvenOdd"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$d0$a;->b:Lo3/g$d0$a;

    const/4 v3, 0x2

    new-array v3, v3, [Lo3/g$d0$a;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lo3/g$d0$a;->c:[Lo3/g$d0$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$d0$a;
    .registers 2

    const-class v0, Lo3/g$d0$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$d0$a;

    return-object p0
.end method

.method public static values()[Lo3/g$d0$a;
    .registers 1

    sget-object v0, Lo3/g$d0$a;->c:[Lo3/g$d0$a;

    invoke-virtual {v0}, [Lo3/g$d0$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$d0$a;

    return-object v0
.end method

###### Class o3.g.d0.b (o3.g$d0$b)
.class public final enum Lo3/g$d0$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$d0$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$d0$b;

.field public static final enum b:Lo3/g$d0$b;

.field public static final enum c:Lo3/g$d0$b;

.field public static final synthetic d:[Lo3/g$d0$b;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lo3/g$d0$b;

    const-string v1, "Normal"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$d0$b;->a:Lo3/g$d0$b;

    new-instance v1, Lo3/g$d0$b;

    const-string v3, "Italic"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$d0$b;->b:Lo3/g$d0$b;

    new-instance v3, Lo3/g$d0$b;

    const-string v5, "Oblique"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/g$d0$b;->c:Lo3/g$d0$b;

    const/4 v5, 0x3

    new-array v5, v5, [Lo3/g$d0$b;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lo3/g$d0$b;->d:[Lo3/g$d0$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$d0$b;
    .registers 2

    const-class v0, Lo3/g$d0$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$d0$b;

    return-object p0
.end method

.method public static values()[Lo3/g$d0$b;
    .registers 1

    sget-object v0, Lo3/g$d0$b;->d:[Lo3/g$d0$b;

    invoke-virtual {v0}, [Lo3/g$d0$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$d0$b;

    return-object v0
.end method

###### Class o3.g.d0.c (o3.g$d0$c)
.class public final enum Lo3/g$d0$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$d0$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$d0$c;

.field public static final enum b:Lo3/g$d0$c;

.field public static final enum c:Lo3/g$d0$c;

.field public static final synthetic d:[Lo3/g$d0$c;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lo3/g$d0$c;

    const-string v1, "Butt"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$d0$c;->a:Lo3/g$d0$c;

    new-instance v1, Lo3/g$d0$c;

    const-string v3, "Round"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$d0$c;->b:Lo3/g$d0$c;

    new-instance v3, Lo3/g$d0$c;

    const-string v5, "Square"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/g$d0$c;->c:Lo3/g$d0$c;

    const/4 v5, 0x3

    new-array v5, v5, [Lo3/g$d0$c;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lo3/g$d0$c;->d:[Lo3/g$d0$c;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$d0$c;
    .registers 2

    const-class v0, Lo3/g$d0$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$d0$c;

    return-object p0
.end method

.method public static values()[Lo3/g$d0$c;
    .registers 1

    sget-object v0, Lo3/g$d0$c;->d:[Lo3/g$d0$c;

    invoke-virtual {v0}, [Lo3/g$d0$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$d0$c;

    return-object v0
.end method

###### Class o3.g.d0.d (o3.g$d0$d)
.class public final enum Lo3/g$d0$d;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$d0$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$d0$d;

.field public static final enum b:Lo3/g$d0$d;

.field public static final enum c:Lo3/g$d0$d;

.field public static final synthetic d:[Lo3/g$d0$d;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lo3/g$d0$d;

    const-string v1, "Miter"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$d0$d;->a:Lo3/g$d0$d;

    new-instance v1, Lo3/g$d0$d;

    const-string v3, "Round"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$d0$d;->b:Lo3/g$d0$d;

    new-instance v3, Lo3/g$d0$d;

    const-string v5, "Bevel"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/g$d0$d;->c:Lo3/g$d0$d;

    const/4 v5, 0x3

    new-array v5, v5, [Lo3/g$d0$d;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lo3/g$d0$d;->d:[Lo3/g$d0$d;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$d0$d;
    .registers 2

    const-class v0, Lo3/g$d0$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$d0$d;

    return-object p0
.end method

.method public static values()[Lo3/g$d0$d;
    .registers 1

    sget-object v0, Lo3/g$d0$d;->d:[Lo3/g$d0$d;

    invoke-virtual {v0}, [Lo3/g$d0$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$d0$d;

    return-object v0
.end method

###### Class o3.g.d0.e (o3.g$d0$e)
.class public final enum Lo3/g$d0$e;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$d0$e;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$d0$e;

.field public static final enum b:Lo3/g$d0$e;

.field public static final enum c:Lo3/g$d0$e;

.field public static final synthetic d:[Lo3/g$d0$e;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lo3/g$d0$e;

    const-string v1, "auto"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$d0$e;->a:Lo3/g$d0$e;

    new-instance v1, Lo3/g$d0$e;

    const-string v3, "optimizeQuality"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$d0$e;->b:Lo3/g$d0$e;

    new-instance v3, Lo3/g$d0$e;

    const-string v5, "optimizeSpeed"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/g$d0$e;->c:Lo3/g$d0$e;

    const/4 v5, 0x3

    new-array v5, v5, [Lo3/g$d0$e;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lo3/g$d0$e;->d:[Lo3/g$d0$e;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$d0$e;
    .registers 2

    const-class v0, Lo3/g$d0$e;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$d0$e;

    return-object p0
.end method

.method public static values()[Lo3/g$d0$e;
    .registers 1

    sget-object v0, Lo3/g$d0$e;->d:[Lo3/g$d0$e;

    invoke-virtual {v0}, [Lo3/g$d0$e;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$d0$e;

    return-object v0
.end method

###### Class o3.g.d0.f (o3.g$d0$f)
.class public final enum Lo3/g$d0$f;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$d0$f;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$d0$f;

.field public static final enum b:Lo3/g$d0$f;

.field public static final enum c:Lo3/g$d0$f;

.field public static final synthetic d:[Lo3/g$d0$f;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lo3/g$d0$f;

    const-string v1, "Start"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$d0$f;->a:Lo3/g$d0$f;

    new-instance v1, Lo3/g$d0$f;

    const-string v3, "Middle"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$d0$f;->b:Lo3/g$d0$f;

    new-instance v3, Lo3/g$d0$f;

    const-string v5, "End"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/g$d0$f;->c:Lo3/g$d0$f;

    const/4 v5, 0x3

    new-array v5, v5, [Lo3/g$d0$f;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lo3/g$d0$f;->d:[Lo3/g$d0$f;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$d0$f;
    .registers 2

    const-class v0, Lo3/g$d0$f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$d0$f;

    return-object p0
.end method

.method public static values()[Lo3/g$d0$f;
    .registers 1

    sget-object v0, Lo3/g$d0$f;->d:[Lo3/g$d0$f;

    invoke-virtual {v0}, [Lo3/g$d0$f;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$d0$f;

    return-object v0
.end method

###### Class o3.g.d0.EnumC0291g (o3.g$d0$g)
.class public final enum Lo3/g$d0$g;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "g"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$d0$g;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$d0$g;

.field public static final enum b:Lo3/g$d0$g;

.field public static final enum c:Lo3/g$d0$g;

.field public static final enum d:Lo3/g$d0$g;

.field public static final enum e:Lo3/g$d0$g;

.field public static final synthetic f:[Lo3/g$d0$g;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    new-instance v0, Lo3/g$d0$g;

    const-string v1, "None"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$d0$g;->a:Lo3/g$d0$g;

    new-instance v1, Lo3/g$d0$g;

    const-string v3, "Underline"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$d0$g;->b:Lo3/g$d0$g;

    new-instance v3, Lo3/g$d0$g;

    const-string v5, "Overline"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/g$d0$g;->c:Lo3/g$d0$g;

    new-instance v5, Lo3/g$d0$g;

    const-string v7, "LineThrough"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lo3/g$d0$g;->d:Lo3/g$d0$g;

    new-instance v7, Lo3/g$d0$g;

    const-string v9, "Blink"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lo3/g$d0$g;->e:Lo3/g$d0$g;

    const/4 v9, 0x5

    new-array v9, v9, [Lo3/g$d0$g;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lo3/g$d0$g;->f:[Lo3/g$d0$g;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$d0$g;
    .registers 2

    const-class v0, Lo3/g$d0$g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$d0$g;

    return-object p0
.end method

.method public static values()[Lo3/g$d0$g;
    .registers 1

    sget-object v0, Lo3/g$d0$g;->f:[Lo3/g$d0$g;

    invoke-virtual {v0}, [Lo3/g$d0$g;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$d0$g;

    return-object v0
.end method

###### Class o3.g.d0.h (o3.g$d0$h)
.class public final enum Lo3/g$d0$h;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "h"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$d0$h;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$d0$h;

.field public static final enum b:Lo3/g$d0$h;

.field public static final synthetic c:[Lo3/g$d0$h;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lo3/g$d0$h;

    const-string v1, "LTR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$d0$h;->a:Lo3/g$d0$h;

    new-instance v1, Lo3/g$d0$h;

    const-string v3, "RTL"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$d0$h;->b:Lo3/g$d0$h;

    const/4 v3, 0x2

    new-array v3, v3, [Lo3/g$d0$h;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lo3/g$d0$h;->c:[Lo3/g$d0$h;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$d0$h;
    .registers 2

    const-class v0, Lo3/g$d0$h;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$d0$h;

    return-object p0
.end method

.method public static values()[Lo3/g$d0$h;
    .registers 1

    sget-object v0, Lo3/g$d0$h;->c:[Lo3/g$d0$h;

    invoke-virtual {v0}, [Lo3/g$d0$h;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$d0$h;

    return-object v0
.end method

###### Class o3.g.d0.i (o3.g$d0$i)
.class public final enum Lo3/g$d0$i;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "i"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$d0$i;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$d0$i;

.field public static final enum b:Lo3/g$d0$i;

.field public static final synthetic c:[Lo3/g$d0$i;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lo3/g$d0$i;

    const-string v1, "None"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/g$d0$i;->a:Lo3/g$d0$i;

    new-instance v1, Lo3/g$d0$i;

    const-string v3, "NonScalingStroke"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$d0$i;->b:Lo3/g$d0$i;

    const/4 v3, 0x2

    new-array v3, v3, [Lo3/g$d0$i;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lo3/g$d0$i;->c:[Lo3/g$d0$i;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$d0$i;
    .registers 2

    const-class v0, Lo3/g$d0$i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$d0$i;

    return-object p0
.end method

.method public static values()[Lo3/g$d0$i;
    .registers 1

    sget-object v0, Lo3/g$d0$i;->c:[Lo3/g$d0$i;

    invoke-virtual {v0}, [Lo3/g$d0$i;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$d0$i;

    return-object v0
.end method

###### Class o3.g.d1 (o3.g$d1)
.class public final Lo3/g$d1;
.super Lo3/g$l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d1"
.end annotation


# instance fields
.field public o:Ljava/lang/String;

.field public p:Lo3/g$o;

.field public q:Lo3/g$o;

.field public r:Lo3/g$o;

.field public s:Lo3/g$o;


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "use"

    return-object v0
.end method

###### Class o3.g.e (o3.g$e)
.class public final Lo3/g$e;
.super Lo3/g$n0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# static fields
.field public static final b:Lo3/g$e;

.field public static final c:Lo3/g$e;


# instance fields
.field public final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo3/g$e;

    const/high16 v1, -0x1000000

    invoke-direct {v0, v1}, Lo3/g$e;-><init>(I)V

    sput-object v0, Lo3/g$e;->b:Lo3/g$e;

    new-instance v0, Lo3/g$e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lo3/g$e;-><init>(I)V

    sput-object v0, Lo3/g$e;->c:Lo3/g$e;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lo3/g$e;->a:I

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lo3/g$e;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "#%08x"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.g.e0 (o3.g$e0)
.class public final Lo3/g$e0;
.super Lo3/g$q0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e0"
.end annotation


# instance fields
.field public p:Lo3/g$o;

.field public q:Lo3/g$o;

.field public r:Lo3/g$o;

.field public s:Lo3/g$o;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$o0;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "svg"

    return-object v0
.end method

###### Class o3.g.e1 (o3.g$e1)
.class public final Lo3/g$e1;
.super Lo3/g$q0;

# interfaces
.implements Lo3/g$s;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e1"
.end annotation


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "view"

    return-object v0
.end method

###### Class o3.g.f (o3.g$f)
.class public final Lo3/g$f;
.super Lo3/g$n0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# static fields
.field public static final a:Lo3/g$f;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lo3/g$f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo3/g$f;->a:Lo3/g$f;

    return-void
.end method

###### Class o3.g.f0 (o3.g$f0)
.class public interface abstract Lo3/g$f0;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f0"
.end annotation


# virtual methods
.method public abstract b()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract c()Ljava/lang/String;
.end method

.method public abstract e(Ljava/util/HashSet;)V
.end method

.method public abstract f()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract g(Ljava/util/HashSet;)V
.end method

.method public abstract i(Ljava/util/HashSet;)V
.end method

.method public abstract j(Ljava/lang/String;)V
.end method

.method public abstract k(Ljava/util/HashSet;)V
.end method

.method public abstract m()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract n()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

###### Class o3.g.C0292g (o3.g$g)
.class public final Lo3/g$g;
.super Lo3/g$l;

# interfaces
.implements Lo3/g$s;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "defs"

    return-object v0
.end method

###### Class o3.g.g0 (o3.g$g0)
.class public abstract Lo3/g$g0;
.super Lo3/g$j0;

# interfaces
.implements Lo3/g$i0;
.implements Lo3/g$f0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "g0"
.end annotation


# instance fields
.field public i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lo3/g$m0;",
            ">;"
        }
    .end annotation
.end field

.field public j:Ljava/util/HashSet;

.field public k:Ljava/lang/String;

.field public l:Ljava/util/HashSet;

.field public m:Ljava/util/HashSet;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lo3/g$j0;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lo3/g$g0;->i:Ljava/util/List;

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/g$g0;->j:Ljava/util/HashSet;

    iput-object v0, p0, Lo3/g$g0;->k:Ljava/lang/String;

    iput-object v0, p0, Lo3/g$g0;->l:Ljava/util/HashSet;

    iput-object v0, p0, Lo3/g$g0;->m:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lo3/g$m0;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lo3/g$g0;->i:Ljava/util/List;

    return-object v0
.end method

.method public final b()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lo3/g$g0;->k:Ljava/lang/String;

    return-object v0
.end method

.method public final e(Ljava/util/HashSet;)V
    .registers 2

    iput-object p1, p0, Lo3/g$g0;->j:Ljava/util/HashSet;

    return-void
.end method

.method public final f()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lo3/g$g0;->j:Ljava/util/HashSet;

    return-object v0
.end method

.method public final g(Ljava/util/HashSet;)V
    .registers 2

    return-void
.end method

.method public h(Lo3/g$m0;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    iget-object v0, p0, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final i(Ljava/util/HashSet;)V
    .registers 2

    iput-object p1, p0, Lo3/g$g0;->m:Ljava/util/HashSet;

    return-void
.end method

.method public final j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lo3/g$g0;->k:Ljava/lang/String;

    return-void
.end method

.method public final k(Ljava/util/HashSet;)V
    .registers 2

    iput-object p1, p0, Lo3/g$g0;->l:Ljava/util/HashSet;

    return-void
.end method

.method public final m()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lo3/g$g0;->l:Ljava/util/HashSet;

    return-object v0
.end method

.method public final n()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lo3/g$g0;->m:Ljava/util/HashSet;

    return-object v0
.end method

###### Class o3.g.h (o3.g$h)
.class public final Lo3/g$h;
.super Lo3/g$k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# instance fields
.field public o:Lo3/g$o;

.field public p:Lo3/g$o;

.field public q:Lo3/g$o;

.field public r:Lo3/g$o;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$k;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "ellipse"

    return-object v0
.end method

###### Class o3.g.h0 (o3.g$h0)
.class public abstract Lo3/g$h0;
.super Lo3/g$j0;

# interfaces
.implements Lo3/g$f0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "h0"
.end annotation


# instance fields
.field public i:Ljava/util/HashSet;

.field public j:Ljava/lang/String;

.field public k:Ljava/util/HashSet;

.field public l:Ljava/util/HashSet;

.field public m:Ljava/util/HashSet;


# virtual methods
.method public final b()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lo3/g$h0;->k:Ljava/util/HashSet;

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lo3/g$h0;->j:Ljava/lang/String;

    return-object v0
.end method

.method public final e(Ljava/util/HashSet;)V
    .registers 2

    iput-object p1, p0, Lo3/g$h0;->i:Ljava/util/HashSet;

    return-void
.end method

.method public final f()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lo3/g$h0;->i:Ljava/util/HashSet;

    return-object v0
.end method

.method public final g(Ljava/util/HashSet;)V
    .registers 2

    iput-object p1, p0, Lo3/g$h0;->k:Ljava/util/HashSet;

    return-void
.end method

.method public final i(Ljava/util/HashSet;)V
    .registers 2

    iput-object p1, p0, Lo3/g$h0;->m:Ljava/util/HashSet;

    return-void
.end method

.method public final j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lo3/g$h0;->j:Ljava/lang/String;

    return-void
.end method

.method public final k(Ljava/util/HashSet;)V
    .registers 2

    iput-object p1, p0, Lo3/g$h0;->l:Ljava/util/HashSet;

    return-void
.end method

.method public final m()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lo3/g$h0;->l:Ljava/util/HashSet;

    return-object v0
.end method

.method public final n()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lo3/g$h0;->m:Ljava/util/HashSet;

    return-object v0
.end method

###### Class o3.g.i (o3.g$i)
.class public abstract Lo3/g$i;
.super Lo3/g$k0;

# interfaces
.implements Lo3/g$i0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "i"
.end annotation


# instance fields
.field public h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lo3/g$m0;",
            ">;"
        }
    .end annotation
.end field

.field public i:Ljava/lang/Boolean;

.field public j:Landroid/graphics/Matrix;

.field public k:Lo3/g$j;

.field public l:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lo3/g$k0;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lo3/g$i;->h:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lo3/g$m0;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lo3/g$i;->h:Ljava/util/List;

    return-object v0
.end method

.method public final h(Lo3/g$m0;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    instance-of v0, p1, Lo3/g$c0;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lo3/g$i;->h:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_a
    new-instance v0, Lo3/i;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Gradient elements cannot contain "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " elements."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class o3.g.i0 (o3.g$i0)
.class public interface abstract Lo3/g$i0;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "i0"
.end annotation


# virtual methods
.method public abstract a()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lo3/g$m0;",
            ">;"
        }
    .end annotation
.end method

.method public abstract h(Lo3/g$m0;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation
.end method

###### Class o3.g.j (o3.g$j)
.class public final enum Lo3/g$j;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "j"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/g$j;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/g$j;

.field public static final enum b:Lo3/g$j;

.field public static final synthetic c:[Lo3/g$j;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lo3/g$j;

    const-string v1, "pad"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/g$j;

    const-string v3, "reflect"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/g$j;->a:Lo3/g$j;

    new-instance v3, Lo3/g$j;

    const-string v5, "repeat"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/g$j;->b:Lo3/g$j;

    const/4 v5, 0x3

    new-array v5, v5, [Lo3/g$j;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lo3/g$j;->c:[Lo3/g$j;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/g$j;
    .registers 2

    const-class v0, Lo3/g$j;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/g$j;

    return-object p0
.end method

.method public static values()[Lo3/g$j;
    .registers 1

    sget-object v0, Lo3/g$j;->c:[Lo3/g$j;

    invoke-virtual {v0}, [Lo3/g$j;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/g$j;

    return-object v0
.end method

###### Class o3.g.j0 (o3.g$j0)
.class public abstract Lo3/g$j0;
.super Lo3/g$k0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "j0"
.end annotation


# instance fields
.field public h:Lo3/g$a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lo3/g$k0;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/g$j0;->h:Lo3/g$a;

    return-void
.end method

###### Class o3.g.k (o3.g$k)
.class public abstract Lo3/g$k;
.super Lo3/g$h0;

# interfaces
.implements Lo3/g$m;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "k"
.end annotation


# instance fields
.field public n:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lo3/g$j0;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/g$h0;->i:Ljava/util/HashSet;

    iput-object v0, p0, Lo3/g$h0;->j:Ljava/lang/String;

    iput-object v0, p0, Lo3/g$h0;->k:Ljava/util/HashSet;

    iput-object v0, p0, Lo3/g$h0;->l:Ljava/util/HashSet;

    iput-object v0, p0, Lo3/g$h0;->m:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public final l(Landroid/graphics/Matrix;)V
    .registers 2

    iput-object p1, p0, Lo3/g$k;->n:Landroid/graphics/Matrix;

    return-void
.end method

###### Class o3.g.k0 (o3.g$k0)
.class public abstract Lo3/g$k0;
.super Lo3/g$m0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "k0"
.end annotation


# instance fields
.field public c:Ljava/lang/String;

.field public d:Ljava/lang/Boolean;

.field public e:Lo3/g$d0;

.field public f:Lo3/g$d0;

.field public g:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lo3/g$m0;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/g$k0;->c:Ljava/lang/String;

    iput-object v0, p0, Lo3/g$k0;->d:Ljava/lang/Boolean;

    iput-object v0, p0, Lo3/g$k0;->e:Lo3/g$d0;

    iput-object v0, p0, Lo3/g$k0;->f:Lo3/g$d0;

    iput-object v0, p0, Lo3/g$k0;->g:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lo3/g$m0;->o()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.g.l (o3.g$l)
.class public Lo3/g$l;
.super Lo3/g$g0;

# interfaces
.implements Lo3/g$m;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "l"
.end annotation


# instance fields
.field public n:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$g0;-><init>()V

    return-void
.end method


# virtual methods
.method public final l(Landroid/graphics/Matrix;)V
    .registers 2

    iput-object p1, p0, Lo3/g$l;->n:Landroid/graphics/Matrix;

    return-void
.end method

.method public o()Ljava/lang/String;
    .registers 2

    const-string v0, "group"

    return-object v0
.end method

###### Class o3.g.l0 (o3.g$l0)
.class public final Lo3/g$l0;
.super Lo3/g$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "l0"
.end annotation


# instance fields
.field public m:Lo3/g$o;

.field public n:Lo3/g$o;

.field public o:Lo3/g$o;

.field public p:Lo3/g$o;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$i;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "linearGradient"

    return-object v0
.end method

###### Class o3.g.m (o3.g$m)
.class public interface abstract Lo3/g$m;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "m"
.end annotation


# virtual methods
.method public abstract l(Landroid/graphics/Matrix;)V
.end method

###### Class o3.g.m0 (o3.g$m0)
.class public Lo3/g$m0;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "m0"
.end annotation


# instance fields
.field public a:Lo3/g;

.field public b:Lo3/g$i0;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public o()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

###### Class o3.g.n (o3.g$n)
.class public final Lo3/g$n;
.super Lo3/g$o0;

# interfaces
.implements Lo3/g$m;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "n"
.end annotation


# instance fields
.field public o:Ljava/lang/String;

.field public p:Lo3/g$o;

.field public q:Lo3/g$o;

.field public r:Lo3/g$o;

.field public s:Lo3/g$o;

.field public t:Landroid/graphics/Matrix;


# virtual methods
.method public final l(Landroid/graphics/Matrix;)V
    .registers 2

    iput-object p1, p0, Lo3/g$n;->t:Landroid/graphics/Matrix;

    return-void
.end method

.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "image"

    return-object v0
.end method

###### Class o3.g.n0 (o3.g$n0)
.class public abstract Lo3/g$n0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "n0"
.end annotation

###### Class o3.g.o (o3.g$o)
.class public final Lo3/g$o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "o"
.end annotation


# instance fields
.field public final a:F

.field public final b:Lo3/g$c1;


# direct methods
.method public constructor <init>(F)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lo3/g$o;->a:F

    sget-object p1, Lo3/g$c1;->a:Lo3/g$c1;

    iput-object p1, p0, Lo3/g$o;->b:Lo3/g$c1;

    return-void
.end method

.method public constructor <init>(FLo3/g$c1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lo3/g$o;->a:F

    iput-object p2, p0, Lo3/g$o;->b:Lo3/g$c1;

    return-void
.end method


# virtual methods
.method public final a(Lo3/h;)F
    .registers 7

    iget-object v0, p0, Lo3/g$o;->b:Lo3/g$c1;

    sget-object v1, Lo3/g$c1;->e:Lo3/g$c1;

    if-ne v0, v1, :cond_36

    iget-object p1, p1, Lo3/h;->c:Lo3/h$g;

    iget-object v0, p1, Lo3/h$g;->g:Lo3/g$a;

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    iget-object v0, p1, Lo3/h$g;->f:Lo3/g$a;

    :goto_f
    iget p1, p0, Lo3/g$o;->a:F

    if-nez v0, :cond_14

    return p1

    :cond_14
    iget v1, v0, Lo3/g$a;->c:F

    iget v0, v0, Lo3/g$a;->d:F

    const/high16 v2, 0x42c80000    # 100.0f

    cmpl-float v3, v1, v0

    if-nez v3, :cond_22

    mul-float p1, p1, v1

    :goto_20
    div-float/2addr p1, v2

    return p1

    :cond_22
    mul-float v1, v1, v1

    mul-float v0, v0, v0

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v3, 0x3ff6a09e667f3bccL    # 1.414213562373095

    div-double/2addr v0, v3

    double-to-float v0, v0

    mul-float p1, p1, v0

    goto :goto_20

    :cond_36
    invoke-virtual {p0, p1}, Lo3/g$o;->d(Lo3/h;)F

    move-result p1

    return p1
.end method

.method public final b(Lo3/h;F)F
    .registers 5

    iget-object v0, p0, Lo3/g$o;->b:Lo3/g$c1;

    sget-object v1, Lo3/g$c1;->e:Lo3/g$c1;

    if-ne v0, v1, :cond_e

    iget p1, p0, Lo3/g$o;->a:F

    mul-float p1, p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p1, p2

    return p1

    :cond_e
    invoke-virtual {p0, p1}, Lo3/g$o;->d(Lo3/h;)F

    move-result p1

    return p1
.end method

.method public final c()F
    .registers 5

    iget-object v0, p0, Lo3/g$o;->b:Lo3/g$c1;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    iget v1, p0, Lo3/g$o;->a:F

    if-eqz v0, :cond_35

    const/4 v2, 0x3

    const/high16 v3, 0x42c00000    # 96.0f

    if-eq v0, v2, :cond_33

    const/4 v2, 0x4

    if-eq v0, v2, :cond_2d

    const/4 v2, 0x5

    if-eq v0, v2, :cond_27

    const/4 v2, 0x6

    if-eq v0, v2, :cond_22

    const/4 v2, 0x7

    if-eq v0, v2, :cond_1c

    goto :goto_35

    :cond_1c
    mul-float v1, v1, v3

    const/high16 v0, 0x40c00000    # 6.0f

    :goto_20
    div-float/2addr v1, v0

    return v1

    :cond_22
    mul-float v1, v1, v3

    const/high16 v0, 0x42900000    # 72.0f

    goto :goto_20

    :cond_27
    mul-float v1, v1, v3

    const v0, 0x41cb3333    # 25.4f

    goto :goto_20

    :cond_2d
    mul-float v1, v1, v3

    const v0, 0x40228f5c    # 2.54f

    goto :goto_20

    :cond_33
    mul-float v1, v1, v3

    :cond_35
    :goto_35
    return v1
.end method

.method public final d(Lo3/h;)F
    .registers 5

    iget-object v0, p0, Lo3/g$o;->b:Lo3/g$c1;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/high16 v1, 0x42c00000    # 96.0f

    iget v2, p0, Lo3/g$o;->a:F

    packed-switch v0, :pswitch_data_66

    goto :goto_19

    :pswitch_e
    iget-object p1, p1, Lo3/h;->c:Lo3/h$g;

    iget-object v0, p1, Lo3/h$g;->g:Lo3/g$a;

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    iget-object v0, p1, Lo3/h$g;->f:Lo3/g$a;

    :goto_17
    if-nez v0, :cond_1a

    :goto_19
    return v2

    :cond_1a
    iget p1, v0, Lo3/g$a;->c:F

    mul-float v2, v2, p1

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr v2, p1

    return v2

    :pswitch_22
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    mul-float v2, v2, v1

    const/high16 p1, 0x40c00000    # 6.0f

    div-float/2addr v2, p1

    return v2

    :pswitch_2b
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    mul-float v2, v2, v1

    const/high16 p1, 0x42900000    # 72.0f

    div-float/2addr v2, p1

    return v2

    :pswitch_34
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    mul-float v2, v2, v1

    const p1, 0x41cb3333    # 25.4f

    div-float/2addr v2, p1

    return v2

    :pswitch_3e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    mul-float v2, v2, v1

    const p1, 0x40228f5c    # 2.54f

    div-float/2addr v2, p1

    return v2

    :pswitch_48
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    mul-float v2, v2, v1

    return v2

    :pswitch_4e
    iget-object p1, p1, Lo3/h;->c:Lo3/h$g;

    iget-object p1, p1, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    :goto_59
    mul-float p1, p1, v2

    return p1

    :pswitch_5c
    iget-object p1, p1, Lo3/h;->c:Lo3/h$g;

    iget-object p1, p1, Lo3/h$g;->d:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result p1

    goto :goto_59

    nop

    :pswitch_data_66
    .packed-switch 0x1
        :pswitch_5c
        :pswitch_4e
        :pswitch_48
        :pswitch_3e
        :pswitch_34
        :pswitch_2b
        :pswitch_22
        :pswitch_e
    .end packed-switch
.end method

.method public final e(Lo3/h;)F
    .registers 4

    iget-object v0, p0, Lo3/g$o;->b:Lo3/g$c1;

    sget-object v1, Lo3/g$c1;->e:Lo3/g$c1;

    if-ne v0, v1, :cond_1c

    iget-object p1, p1, Lo3/h;->c:Lo3/h$g;

    iget-object v0, p1, Lo3/h$g;->g:Lo3/g$a;

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    iget-object v0, p1, Lo3/h$g;->f:Lo3/g$a;

    :goto_f
    iget p1, p0, Lo3/g$o;->a:F

    if-nez v0, :cond_14

    return p1

    :cond_14
    iget v0, v0, Lo3/g$a;->d:F

    mul-float p1, p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    return p1

    :cond_1c
    invoke-virtual {p0, p1}, Lo3/g$o;->d(Lo3/h;)F

    move-result p1

    return p1
.end method

.method public final f()Z
    .registers 3

    iget v0, p0, Lo3/g$o;->a:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public final g()Z
    .registers 3

    iget v0, p0, Lo3/g$o;->a:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lo3/g$o;->a:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo3/g$o;->b:Lo3/g$c1;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.g.o0 (o3.g$o0)
.class public abstract Lo3/g$o0;
.super Lo3/g$g0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "o0"
.end annotation


# instance fields
.field public n:Lo3/e;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lo3/g$g0;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/g$o0;->n:Lo3/e;

    return-void
.end method

###### Class o3.g.p (o3.g$p)
.class public final Lo3/g$p;
.super Lo3/g$k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "p"
.end annotation


# instance fields
.field public o:Lo3/g$o;

.field public p:Lo3/g$o;

.field public q:Lo3/g$o;

.field public r:Lo3/g$o;


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "line"

    return-object v0
.end method

###### Class o3.g.p0 (o3.g$p0)
.class public final Lo3/g$p0;
.super Lo3/g$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "p0"
.end annotation


# instance fields
.field public m:Lo3/g$o;

.field public n:Lo3/g$o;

.field public o:Lo3/g$o;

.field public p:Lo3/g$o;

.field public q:Lo3/g$o;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$i;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "radialGradient"

    return-object v0
.end method

###### Class o3.g.q (o3.g$q)
.class public final Lo3/g$q;
.super Lo3/g$q0;

# interfaces
.implements Lo3/g$s;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "q"
.end annotation


# instance fields
.field public p:Z

.field public q:Lo3/g$o;

.field public r:Lo3/g$o;

.field public s:Lo3/g$o;

.field public t:Lo3/g$o;

.field public u:Ljava/lang/Float;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$o0;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "marker"

    return-object v0
.end method

###### Class o3.g.q0 (o3.g$q0)
.class public abstract Lo3/g$q0;
.super Lo3/g$o0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "q0"
.end annotation


# instance fields
.field public o:Lo3/g$a;

###### Class o3.g.r (o3.g$r)
.class public final Lo3/g$r;
.super Lo3/g$g0;

# interfaces
.implements Lo3/g$s;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "r"
.end annotation


# instance fields
.field public n:Ljava/lang/Boolean;

.field public o:Ljava/lang/Boolean;

.field public p:Lo3/g$o;

.field public q:Lo3/g$o;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$g0;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "mask"

    return-object v0
.end method

###### Class o3.g.r0 (o3.g$r0)
.class public final Lo3/g$r0;
.super Lo3/g$l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "r0"
.end annotation


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "switch"

    return-object v0
.end method

###### Class o3.g.s (o3.g$s)
.class public interface abstract Lo3/g$s;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "s"
.end annotation

###### Class o3.g.s0 (o3.g$s0)
.class public final Lo3/g$s0;
.super Lo3/g$q0;

# interfaces
.implements Lo3/g$s;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "s0"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$o0;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "symbol"

    return-object v0
.end method

###### Class o3.g.t (o3.g$t)
.class public final Lo3/g$t;
.super Lo3/g$n0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "t"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lo3/g$n0;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lo3/g$n0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo3/g$t;->a:Ljava/lang/String;

    iput-object p2, p0, Lo3/g$t;->b:Lo3/g$n0;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lo3/g$t;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo3/g$t;->b:Lo3/g$n0;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.g.t0 (o3.g$t0)
.class public final Lo3/g$t0;
.super Lo3/g$x0;

# interfaces
.implements Lo3/g$w0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "t0"
.end annotation


# instance fields
.field public n:Ljava/lang/String;

.field public o:Lo3/g$a1;


# virtual methods
.method public final d()Lo3/g$a1;
    .registers 2

    iget-object v0, p0, Lo3/g$t0;->o:Lo3/g$a1;

    return-object v0
.end method

.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "tref"

    return-object v0
.end method

###### Class o3.g.u (o3.g$u)
.class public final Lo3/g$u;
.super Lo3/g$k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "u"
.end annotation


# instance fields
.field public o:Lo3/g$v;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$k;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "path"

    return-object v0
.end method

###### Class o3.g.u0 (o3.g$u0)
.class public final Lo3/g$u0;
.super Lo3/g$z0;

# interfaces
.implements Lo3/g$w0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "u0"
.end annotation


# instance fields
.field public r:Lo3/g$a1;


# virtual methods
.method public final d()Lo3/g$a1;
    .registers 2

    iget-object v0, p0, Lo3/g$u0;->r:Lo3/g$a1;

    return-object v0
.end method

.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "tspan"

    return-object v0
.end method

###### Class o3.g.v (o3.g$v)
.class public final Lo3/g$v;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/g$w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "v"
.end annotation


# instance fields
.field public a:[B

.field public b:I

.field public c:[F

.field public d:I


# virtual methods
.method public final a(FFFF)V
    .registers 9

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lo3/g$v;->f(B)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lo3/g$v;->g(I)V

    iget-object v1, p0, Lo3/g$v;->c:[F

    iget v2, p0, Lo3/g$v;->d:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lo3/g$v;->d:I

    aput p1, v1, v2

    add-int/lit8 p1, v2, 0x2

    iput p1, p0, Lo3/g$v;->d:I

    aput p2, v1, v3

    add-int/lit8 p2, v2, 0x3

    iput p2, p0, Lo3/g$v;->d:I

    aput p3, v1, p1

    add-int/2addr v2, v0

    iput v2, p0, Lo3/g$v;->d:I

    aput p4, v1, p2

    return-void
.end method

.method public final b(FF)V
    .registers 7

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lo3/g$v;->f(B)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lo3/g$v;->g(I)V

    iget-object v1, p0, Lo3/g$v;->c:[F

    iget v2, p0, Lo3/g$v;->d:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lo3/g$v;->d:I

    aput p1, v1, v2

    add-int/2addr v2, v0

    iput v2, p0, Lo3/g$v;->d:I

    aput p2, v1, v3

    return-void
.end method

.method public final c(FFFFFF)V
    .registers 11

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lo3/g$v;->f(B)V

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lo3/g$v;->g(I)V

    iget-object v1, p0, Lo3/g$v;->c:[F

    iget v2, p0, Lo3/g$v;->d:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lo3/g$v;->d:I

    aput p1, v1, v2

    add-int/lit8 p1, v2, 0x2

    iput p1, p0, Lo3/g$v;->d:I

    aput p2, v1, v3

    add-int/lit8 p2, v2, 0x3

    iput p2, p0, Lo3/g$v;->d:I

    aput p3, v1, p1

    add-int/lit8 p1, v2, 0x4

    iput p1, p0, Lo3/g$v;->d:I

    aput p4, v1, p2

    add-int/lit8 p2, v2, 0x5

    iput p2, p0, Lo3/g$v;->d:I

    aput p5, v1, p1

    add-int/2addr v2, v0

    iput v2, p0, Lo3/g$v;->d:I

    aput p6, v1, p2

    return-void
.end method

.method public final close()V
    .registers 2

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lo3/g$v;->f(B)V

    return-void
.end method

.method public final d(FFFZZFF)V
    .registers 10

    if-eqz p4, :cond_4

    const/4 p4, 0x2

    goto :goto_5

    :cond_4
    const/4 p4, 0x0

    :goto_5
    or-int/lit8 p4, p4, 0x4

    or-int/2addr p4, p5

    int-to-byte p4, p4

    invoke-virtual {p0, p4}, Lo3/g$v;->f(B)V

    const/4 p4, 0x5

    invoke-virtual {p0, p4}, Lo3/g$v;->g(I)V

    iget-object p5, p0, Lo3/g$v;->c:[F

    iget v0, p0, Lo3/g$v;->d:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lo3/g$v;->d:I

    aput p1, p5, v0

    add-int/lit8 p1, v0, 0x2

    iput p1, p0, Lo3/g$v;->d:I

    aput p2, p5, v1

    add-int/lit8 p2, v0, 0x3

    iput p2, p0, Lo3/g$v;->d:I

    aput p3, p5, p1

    add-int/lit8 p1, v0, 0x4

    iput p1, p0, Lo3/g$v;->d:I

    aput p6, p5, p2

    add-int/2addr v0, p4

    iput v0, p0, Lo3/g$v;->d:I

    aput p7, p5, p1

    return-void
.end method

.method public final e(FF)V
    .registers 7

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lo3/g$v;->f(B)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lo3/g$v;->g(I)V

    iget-object v1, p0, Lo3/g$v;->c:[F

    iget v2, p0, Lo3/g$v;->d:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lo3/g$v;->d:I

    aput p1, v1, v2

    add-int/2addr v2, v0

    iput v2, p0, Lo3/g$v;->d:I

    aput p2, v1, v3

    return-void
.end method

.method public final f(B)V
    .registers 6

    iget v0, p0, Lo3/g$v;->b:I

    iget-object v1, p0, Lo3/g$v;->a:[B

    array-length v2, v1

    if-ne v0, v2, :cond_13

    array-length v0, v1

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [B

    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lo3/g$v;->a:[B

    :cond_13
    iget-object v0, p0, Lo3/g$v;->a:[B

    iget v1, p0, Lo3/g$v;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lo3/g$v;->b:I

    aput-byte p1, v0, v1

    return-void
.end method

.method public final g(I)V
    .registers 5

    iget-object v0, p0, Lo3/g$v;->c:[F

    array-length v1, v0

    iget v2, p0, Lo3/g$v;->d:I

    add-int/2addr v2, p1

    if-ge v1, v2, :cond_14

    array-length p1, v0

    mul-int/lit8 p1, p1, 0x2

    new-array p1, p1, [F

    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object p1, p0, Lo3/g$v;->c:[F

    :cond_14
    return-void
.end method

.method public final h(Lo3/g$w;)V
    .registers 14

    const/4 v8, 0x0

    const/4 v0, 0x0

    const/4 v9, 0x0

    :goto_3
    iget v1, p0, Lo3/g$v;->b:I

    if-ge v9, v1, :cond_a6

    iget-object v1, p0, Lo3/g$v;->a:[B

    aget-byte v1, v1, v9

    if-eqz v1, :cond_95

    const/4 v2, 0x1

    if-eq v1, v2, :cond_87

    const/4 v3, 0x2

    if-eq v1, v3, :cond_62

    const/4 v3, 0x3

    if-eq v1, v3, :cond_4c

    const/16 v3, 0x8

    if-eq v1, v3, :cond_48

    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_20

    const/4 v4, 0x1

    goto :goto_21

    :cond_20
    const/4 v4, 0x0

    :goto_21
    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_27

    const/4 v5, 0x1

    goto :goto_28

    :cond_27
    const/4 v5, 0x0

    :goto_28
    iget-object v1, p0, Lo3/g$v;->c:[F

    add-int/lit8 v2, v0, 0x1

    move-object v3, v1

    aget v1, v3, v0

    add-int/lit8 v6, v0, 0x2

    aget v2, v3, v2

    add-int/lit8 v7, v0, 0x3

    aget v6, v3, v6

    add-int/lit8 v10, v0, 0x4

    aget v7, v3, v7

    add-int/lit8 v11, v0, 0x5

    aget v0, v3, v10

    move v3, v6

    move v6, v7

    move v7, v0

    move-object v0, p1

    invoke-interface/range {v0 .. v7}, Lo3/g$w;->d(FFFZZFF)V

    move v0, v11

    goto :goto_a2

    :cond_48
    invoke-interface {p1}, Lo3/g$w;->close()V

    goto :goto_a2

    :cond_4c
    iget-object v2, p0, Lo3/g$v;->c:[F

    add-int/lit8 v3, v0, 0x1

    aget v4, v2, v0

    add-int/lit8 v5, v0, 0x2

    aget v3, v2, v3

    add-int/lit8 v6, v0, 0x3

    aget v5, v2, v5

    add-int/lit8 v0, v0, 0x4

    aget v2, v2, v6

    invoke-interface {p1, v4, v3, v5, v2}, Lo3/g$w;->a(FFFF)V

    goto :goto_a2

    :cond_62
    iget-object v2, p0, Lo3/g$v;->c:[F

    add-int/lit8 v3, v0, 0x1

    aget v1, v2, v0

    add-int/lit8 v4, v0, 0x2

    aget v3, v2, v3

    add-int/lit8 v5, v0, 0x3

    aget v4, v2, v4

    add-int/lit8 v6, v0, 0x4

    aget v5, v2, v5

    add-int/lit8 v7, v0, 0x5

    aget v6, v2, v6

    add-int/lit8 v10, v0, 0x6

    aget v0, v2, v7

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v0

    move-object v0, p1

    invoke-interface/range {v0 .. v6}, Lo3/g$w;->c(FFFFFF)V

    move v0, v10

    goto :goto_a2

    :cond_87
    iget-object v2, p0, Lo3/g$v;->c:[F

    add-int/lit8 v3, v0, 0x1

    aget v4, v2, v0

    add-int/lit8 v0, v0, 0x2

    aget v2, v2, v3

    invoke-interface {p1, v4, v2}, Lo3/g$w;->e(FF)V

    goto :goto_a2

    :cond_95
    iget-object v2, p0, Lo3/g$v;->c:[F

    add-int/lit8 v3, v0, 0x1

    aget v4, v2, v0

    add-int/lit8 v0, v0, 0x2

    aget v2, v2, v3

    invoke-interface {p1, v4, v2}, Lo3/g$w;->b(FF)V

    :goto_a2
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_3

    :cond_a6
    return-void
.end method

###### Class o3.g.v0 (o3.g$v0)
.class public final Lo3/g$v0;
.super Lo3/g$z0;

# interfaces
.implements Lo3/g$a1;
.implements Lo3/g$m;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "v0"
.end annotation


# instance fields
.field public r:Landroid/graphics/Matrix;


# virtual methods
.method public final l(Landroid/graphics/Matrix;)V
    .registers 2

    iput-object p1, p0, Lo3/g$v0;->r:Landroid/graphics/Matrix;

    return-void
.end method

.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "text"

    return-object v0
.end method

###### Class o3.g.w (o3.g$w)
.class public interface abstract Lo3/g$w;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "w"
.end annotation


# virtual methods
.method public abstract a(FFFF)V
.end method

.method public abstract b(FF)V
.end method

.method public abstract c(FFFFFF)V
.end method

.method public abstract close()V
.end method

.method public abstract d(FFFZZFF)V
.end method

.method public abstract e(FF)V
.end method

###### Class o3.g.w0 (o3.g$w0)
.class public interface abstract Lo3/g$w0;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "w0"
.end annotation


# virtual methods
.method public abstract d()Lo3/g$a1;
.end method

###### Class o3.g.x (o3.g$x)
.class public final Lo3/g$x;
.super Lo3/g$q0;

# interfaces
.implements Lo3/g$s;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "x"
.end annotation


# instance fields
.field public p:Ljava/lang/Boolean;

.field public q:Ljava/lang/Boolean;

.field public r:Landroid/graphics/Matrix;

.field public s:Lo3/g$o;

.field public t:Lo3/g$o;

.field public u:Lo3/g$o;

.field public v:Lo3/g$o;

.field public w:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$o0;-><init>()V

    return-void
.end method


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "pattern"

    return-object v0
.end method

###### Class o3.g.x0 (o3.g$x0)
.class public abstract Lo3/g$x0;
.super Lo3/g$g0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "x0"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$g0;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Lo3/g$m0;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/i;
        }
    .end annotation

    instance-of v0, p1, Lo3/g$w0;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lo3/g$g0;->i:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_a
    new-instance v0, Lo3/i;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Text content elements cannot contain "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " elements."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class o3.g.y (o3.g$y)
.class public Lo3/g$y;
.super Lo3/g$k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "y"
.end annotation


# instance fields
.field public o:[F


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lo3/g$k;-><init>()V

    return-void
.end method


# virtual methods
.method public o()Ljava/lang/String;
    .registers 2

    const-string v0, "polyline"

    return-object v0
.end method

###### Class o3.g.y0 (o3.g$y0)
.class public final Lo3/g$y0;
.super Lo3/g$x0;

# interfaces
.implements Lo3/g$w0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "y0"
.end annotation


# instance fields
.field public n:Ljava/lang/String;

.field public o:Lo3/g$o;

.field public p:Lo3/g$a1;


# virtual methods
.method public final d()Lo3/g$a1;
    .registers 2

    iget-object v0, p0, Lo3/g$y0;->p:Lo3/g$a1;

    return-object v0
.end method

.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "textPath"

    return-object v0
.end method

###### Class o3.g.z (o3.g$z)
.class public final Lo3/g$z;
.super Lo3/g$y;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "z"
.end annotation


# virtual methods
.method public final o()Ljava/lang/String;
    .registers 2

    const-string v0, "polygon"

    return-object v0
.end method

###### Class o3.g.z0 (o3.g$z0)
.class public abstract Lo3/g$z0;
.super Lo3/g$x0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "z0"
.end annotation


# instance fields
.field public n:Ljava/util/ArrayList;

.field public o:Ljava/util/ArrayList;

.field public p:Ljava/util/ArrayList;

.field public q:Ljava/util/ArrayList;
