###### Class d9.f (d9.f)
.class public final Ld9/f;
.super Ljava/lang/Object;


# static fields
.field public static final n:I

.field public static o:Z

.field public static p:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "Landroid/text/StaticLayout;",
            ">;"
        }
    .end annotation
.end field

.field public static q:Landroid/text/TextDirectionHeuristic;


# instance fields
.field public a:Ljava/lang/CharSequence;

.field public final b:Landroid/text/TextPaint;

.field public final c:I

.field public d:I

.field public e:Landroid/text/Layout$Alignment;

.field public f:I

.field public g:F

.field public h:F

.field public i:I

.field public j:Z

.field public k:Z

.field public l:Landroid/text/TextUtils$TruncateAt;

.field public m:Lc5/b0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    sput v0, Ld9/f;->n:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld9/f;->a:Ljava/lang/CharSequence;

    iput-object p2, p0, Ld9/f;->b:Landroid/text/TextPaint;

    iput p3, p0, Ld9/f;->c:I

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    iput p1, p0, Ld9/f;->d:I

    sget-object p1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    iput-object p1, p0, Ld9/f;->e:Landroid/text/Layout$Alignment;

    const p1, 0x7fffffff

    iput p1, p0, Ld9/f;->f:I

    const/4 p1, 0x0

    iput p1, p0, Ld9/f;->g:F

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Ld9/f;->h:F

    sget p1, Ld9/f;->n:I

    iput p1, p0, Ld9/f;->i:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Ld9/f;->j:Z

    const/4 p1, 0x0

    iput-object p1, p0, Ld9/f;->l:Landroid/text/TextUtils$TruncateAt;

    return-void
.end method


# virtual methods
.method public final a()Landroid/text/StaticLayout;
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ld9/f$a;
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, Ld9/f;->a:Ljava/lang/CharSequence;

    if-nez v0, :cond_a

    const-string v0, ""

    iput-object v0, v1, Ld9/f;->a:Ljava/lang/CharSequence;

    :cond_a
    iget v0, v1, Ld9/f;->c:I

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget-object v3, v1, Ld9/f;->a:Ljava/lang/CharSequence;

    iget v4, v1, Ld9/f;->f:I

    iget-object v5, v1, Ld9/f;->b:Landroid/text/TextPaint;

    const/4 v6, 0x1

    if-ne v4, v6, :cond_21

    int-to-float v4, v0

    iget-object v7, v1, Ld9/f;->l:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v5, v4, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    :cond_21
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    iget v7, v1, Ld9/f;->d:I

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    iput v4, v1, Ld9/f;->d:I

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/16 v10, 0x17

    if-lt v7, v10, :cond_9d

    iget-boolean v11, v1, Ld9/f;->k:Z

    if-eqz v11, :cond_42

    iget v11, v1, Ld9/f;->f:I

    if-ne v11, v6, :cond_42

    sget-object v11, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    iput-object v11, v1, Ld9/f;->e:Landroid/text/Layout$Alignment;

    :cond_42
    invoke-static {v3, v2, v4, v5, v0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    iget-object v2, v1, Ld9/f;->e:Landroid/text/Layout$Alignment;

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    iget-boolean v2, v1, Ld9/f;->j:Z

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    iget-boolean v2, v1, Ld9/f;->k:Z

    if-eqz v2, :cond_57

    sget-object v2, Landroid/text/TextDirectionHeuristics;->RTL:Landroid/text/TextDirectionHeuristic;

    goto :goto_59

    :cond_57
    sget-object v2, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;

    :goto_59
    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setTextDirection(Landroid/text/TextDirectionHeuristic;)Landroid/text/StaticLayout$Builder;

    iget-object v2, v1, Ld9/f;->l:Landroid/text/TextUtils$TruncateAt;

    if-eqz v2, :cond_63

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    :cond_63
    iget v2, v1, Ld9/f;->f:I

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    iget v2, v1, Ld9/f;->g:F

    cmpl-float v3, v2, v9

    if-nez v3, :cond_74

    iget v3, v1, Ld9/f;->h:F

    cmpl-float v3, v3, v8

    if-eqz v3, :cond_79

    :cond_74
    iget v3, v1, Ld9/f;->h:F

    invoke-virtual {v0, v2, v3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    :cond_79
    iget v2, v1, Ld9/f;->f:I

    if-le v2, v6, :cond_82

    iget v2, v1, Ld9/f;->i:I

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setHyphenationFrequency(I)Landroid/text/StaticLayout$Builder;

    :cond_82
    iget-object v2, v1, Ld9/f;->m:Lc5/b0;

    if-eqz v2, :cond_98

    iget-object v2, v2, Lc5/b0;->a:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/material/textfield/TextInputLayout;

    if-lt v7, v10, :cond_96

    iget-object v2, v2, Lcom/google/android/material/textfield/TextInputLayout;->u:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getBreakStrategy()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout$Builder;->setBreakStrategy(I)Landroid/text/StaticLayout$Builder;

    goto :goto_98

    :cond_96
    sget-object v2, Lcom/google/android/material/textfield/TextInputLayout;->D0:[[I

    :cond_98
    :goto_98
    invoke-virtual {v0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v0

    return-object v0

    :cond_9d
    sget-boolean v4, Ld9/f;->o:Z

    const/16 v11, 0xc

    const/16 v12, 0xb

    const/16 v13, 0xa

    const/16 v14, 0x9

    const/16 v15, 0x8

    const/16 v16, 0x7

    const/16 v17, 0x6

    const/16 v18, 0x5

    const/16 v19, 0x4

    const/16 v20, 0x3

    const/16 v21, 0x2

    const/16 v22, 0x0

    const/16 v2, 0xd

    if-eqz v4, :cond_bc

    goto :goto_10a

    :cond_bc
    :try_start_bc
    iget-boolean v4, v1, Ld9/f;->k:Z

    if-eqz v4, :cond_c4

    if-lt v7, v10, :cond_c4

    const/4 v4, 0x1

    goto :goto_c5

    :cond_c4
    const/4 v4, 0x0

    :goto_c5
    if-eqz v4, :cond_cd

    sget-object v4, Landroid/text/TextDirectionHeuristics;->RTL:Landroid/text/TextDirectionHeuristic;

    goto :goto_cf

    :catch_ca
    move-exception v0

    goto/16 :goto_16d

    :cond_cd
    sget-object v4, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;

    :goto_cf
    sput-object v4, Ld9/f;->q:Landroid/text/TextDirectionHeuristic;

    new-array v4, v2, [Ljava/lang/Class;

    const-class v7, Ljava/lang/CharSequence;

    aput-object v7, v4, v22

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v4, v6

    aput-object v7, v4, v21

    const-class v10, Landroid/text/TextPaint;

    aput-object v10, v4, v20

    aput-object v7, v4, v19

    const-class v10, Landroid/text/Layout$Alignment;

    aput-object v10, v4, v18

    const-class v10, Landroid/text/TextDirectionHeuristic;

    aput-object v10, v4, v17

    sget-object v10, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v10, v4, v16

    aput-object v10, v4, v15

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v10, v4, v14

    const-class v10, Landroid/text/TextUtils$TruncateAt;

    aput-object v10, v4, v13

    aput-object v7, v4, v12

    aput-object v7, v4, v11

    const-class v7, Landroid/text/StaticLayout;

    invoke-virtual {v7, v4}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    sput-object v4, Ld9/f;->p:Ljava/lang/reflect/Constructor;

    invoke-virtual {v4, v6}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    sput-boolean v6, Ld9/f;->o:Z
    :try_end_10a
    .catch Ljava/lang/Exception; {:try_start_bc .. :try_end_10a} :catch_ca

    :goto_10a
    :try_start_10a
    sget-object v4, Ld9/f;->p:Ljava/lang/reflect/Constructor;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v10, v1, Ld9/f;->d:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v24, 0x1

    iget-object v6, v1, Ld9/f;->e:Landroid/text/Layout$Alignment;

    sget-object v25, Ld9/f;->q:Landroid/text/TextDirectionHeuristic;

    invoke-virtual/range {v25 .. v25}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/16 v26, 0xc

    iget-boolean v11, v1, Ld9/f;->j:Z

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v27, 0xb

    iget v12, v1, Ld9/f;->f:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v22

    aput-object v7, v2, v24

    aput-object v10, v2, v21

    aput-object v5, v2, v20

    aput-object v23, v2, v19

    aput-object v6, v2, v18

    aput-object v25, v2, v17

    aput-object v8, v2, v16

    aput-object v9, v2, v15

    aput-object v11, v2, v14

    const/4 v3, 0x0

    aput-object v3, v2, v13

    aput-object v0, v2, v27

    aput-object v12, v2, v26

    invoke-virtual {v4, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/text/StaticLayout;
    :try_end_165
    .catch Ljava/lang/Exception; {:try_start_10a .. :try_end_165} :catch_166

    return-object v0

    :catch_166
    move-exception v0

    new-instance v2, Ld9/f$a;

    invoke-direct {v2, v0}, Ld9/f$a;-><init>(Ljava/lang/Exception;)V

    throw v2

    :goto_16d
    new-instance v2, Ld9/f$a;

    invoke-direct {v2, v0}, Ld9/f$a;-><init>(Ljava/lang/Exception;)V

    throw v2
.end method

###### Class d9.f.a (d9.f$a)
.class public final Ld9/f$a;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Exception;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error thrown initializing StaticLayout "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
