###### Class z4.b (z4.b)
.class public final Lz4/b;
.super Lu4/b;


# instance fields
.field public final i:J

.field public final j:J


# direct methods
.method public constructor <init>(JJLandroid/text/SpannableStringBuilder;Landroid/text/Layout$Alignment;FIIFIF)V
    .registers 22

    move-object v0, p0

    move-object v1, p5

    move-object v2, p6

    move/from16 v3, p7

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move/from16 v7, p11

    move/from16 v8, p12

    invoke-direct/range {v0 .. v8}, Lu4/b;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIF)V

    iput-wide p1, p0, Lz4/b;->i:J

    iput-wide p3, p0, Lz4/b;->j:J

    return-void
.end method

###### Class z4.b.a (z4.b$a)
.class public final synthetic Lz4/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Landroid/text/Layout$Alignment;->values()[Landroid/text/Layout$Alignment;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lz4/b$a;->a:[I

    :try_start_9
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lz4/b$a;->a:[I

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lz4/b$a;->a:[I

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method

###### Class z4.b.C0404b (z4.b$b)
.class public final Lz4/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:J

.field public b:J

.field public c:Landroid/text/SpannableStringBuilder;

.field public d:Landroid/text/Layout$Alignment;

.field public e:F

.field public f:I

.field public g:I

.field public h:F

.field public i:I

.field public j:F


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Lz4/b$b;->b()V

    return-void
.end method


# virtual methods
.method public final a()Lz4/b;
    .registers 18

    move-object/from16 v0, p0

    iget v1, v0, Lz4/b$b;->h:F

    const/4 v2, 0x1

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_48

    iget v1, v0, Lz4/b$b;->i:I

    const/high16 v2, -0x80000000

    if-ne v1, v2, :cond_48

    iget-object v1, v0, Lz4/b$b;->d:Landroid/text/Layout$Alignment;

    if-nez v1, :cond_16

    iput v2, v0, Lz4/b$b;->i:I

    goto :goto_48

    :cond_16
    sget-object v2, Lz4/b$a;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_46

    const/4 v4, 0x2

    if-eq v1, v4, :cond_43

    const/4 v3, 0x3

    if-eq v1, v3, :cond_40

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unrecognized alignment: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lz4/b$b;->d:Landroid/text/Layout$Alignment;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "WebvttCueBuilder"

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iput v2, v0, Lz4/b$b;->i:I

    goto :goto_48

    :cond_40
    iput v4, v0, Lz4/b$b;->i:I

    goto :goto_48

    :cond_43
    iput v3, v0, Lz4/b$b;->i:I

    goto :goto_48

    :cond_46
    iput v2, v0, Lz4/b$b;->i:I

    :cond_48
    :goto_48
    new-instance v4, Lz4/b;

    iget-wide v5, v0, Lz4/b$b;->a:J

    iget-wide v7, v0, Lz4/b$b;->b:J

    iget-object v9, v0, Lz4/b$b;->c:Landroid/text/SpannableStringBuilder;

    iget-object v10, v0, Lz4/b$b;->d:Landroid/text/Layout$Alignment;

    iget v11, v0, Lz4/b$b;->e:F

    iget v12, v0, Lz4/b$b;->f:I

    iget v13, v0, Lz4/b$b;->g:I

    iget v14, v0, Lz4/b$b;->h:F

    iget v15, v0, Lz4/b$b;->i:I

    iget v1, v0, Lz4/b$b;->j:F

    move/from16 v16, v1

    invoke-direct/range {v4 .. v16}, Lz4/b;-><init>(JJLandroid/text/SpannableStringBuilder;Landroid/text/Layout$Alignment;FIIFIF)V

    return-object v4
.end method

.method public final b()V
    .registers 3

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lz4/b$b;->a:J

    iput-wide v0, p0, Lz4/b$b;->b:J

    const/4 v0, 0x0

    iput-object v0, p0, Lz4/b$b;->c:Landroid/text/SpannableStringBuilder;

    iput-object v0, p0, Lz4/b$b;->d:Landroid/text/Layout$Alignment;

    const/4 v0, 0x1

    iput v0, p0, Lz4/b$b;->e:F

    const/high16 v1, -0x80000000

    iput v1, p0, Lz4/b$b;->f:I

    iput v1, p0, Lz4/b$b;->g:I

    iput v0, p0, Lz4/b$b;->h:F

    iput v1, p0, Lz4/b$b;->i:I

    iput v0, p0, Lz4/b$b;->j:F

    return-void
.end method
