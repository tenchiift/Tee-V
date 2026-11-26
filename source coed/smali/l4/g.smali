###### Class l4.g (l4.g)
.class public final Ll4/g;
.super Ljava/lang/Object;


# static fields
.field public static final j:I

.field public static final k:I

.field public static final l:I

.field public static final m:I

.field public static final n:I

.field public static final o:I


# instance fields
.field public final a:I

.field public final b:I

.field public final c:J

.field public final d:J

.field public final e:Lcom/google/android/exoplayer/MediaFormat;

.field public final f:[Ll4/h;

.field public final g:[J

.field public final h:[J

.field public final i:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "vide"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ll4/g;->j:I

    const-string v0, "soun"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ll4/g;->k:I

    const-string v0, "text"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ll4/g;->l:I

    const-string v0, "sbtl"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ll4/g;->m:I

    const-string v0, "subt"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ll4/g;->n:I

    const-string v0, "meta"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ll4/g;->o:I

    return-void
.end method

.method public constructor <init>(IIJJLcom/google/android/exoplayer/MediaFormat;[Ll4/h;I[J[J)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll4/g;->a:I

    iput p2, p0, Ll4/g;->b:I

    iput-wide p3, p0, Ll4/g;->c:J

    iput-wide p5, p0, Ll4/g;->d:J

    iput-object p7, p0, Ll4/g;->e:Lcom/google/android/exoplayer/MediaFormat;

    iput-object p8, p0, Ll4/g;->f:[Ll4/h;

    iput p9, p0, Ll4/g;->i:I

    iput-object p10, p0, Ll4/g;->g:[J

    iput-object p11, p0, Ll4/g;->h:[J

    return-void
.end method
