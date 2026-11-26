###### Class i6.a (i6.a)
.class public abstract Li6/a;
.super Li6/m;


# instance fields
.field public final k:J

.field public final l:J

.field public m:Li6/c;

.field public n:[I


# direct methods
.method public constructor <init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V
    .registers 28

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-wide/from16 v10, p14

    invoke-direct/range {v0 .. v11}, Li6/m;-><init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJ)V

    move-wide/from16 p1, p10

    iput-wide p1, p0, Li6/a;->k:J

    move-wide/from16 p1, p12

    iput-wide p1, p0, Li6/a;->l:J

    return-void
.end method


# virtual methods
.method public final e(I)I
    .registers 3

    iget-object v0, p0, Li6/a;->n:[I

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    aget p1, v0, p1

    return p1
.end method
