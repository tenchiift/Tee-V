###### Class c5.e1 (c5.e1)
.class public final Lc5/e1;
.super Ljava/lang/Object;


# static fields
.field public static final t:Lg6/q$a;


# instance fields
.field public final a:Lc5/q1;

.field public final b:Lg6/q$a;

.field public final c:J

.field public final d:J

.field public final e:I

.field public final f:Lc5/m;

.field public final g:Z

.field public final h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public final i:Lb7/i;

.field public final j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/metadata/Metadata;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Lg6/q$a;

.field public final l:Z

.field public final m:I

.field public final n:Lc5/f1;

.field public final o:Z

.field public final p:Z

.field public volatile q:J

.field public volatile r:J

.field public volatile s:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lg6/q$a;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-direct {v0, v1}, Lg6/q$a;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lc5/e1;->t:Lg6/q$a;

    return-void
.end method

.method public constructor <init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc5/q1;",
            "Lg6/q$a;",
            "JJI",
            "Lc5/m;",
            "Z",
            "Lcom/google/android/exoplayer2/source/TrackGroupArray;",
            "Lb7/i;",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/metadata/Metadata;",
            ">;",
            "Lg6/q$a;",
            "ZI",
            "Lc5/f1;",
            "JJJZZ)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/e1;->a:Lc5/q1;

    iput-object p2, p0, Lc5/e1;->b:Lg6/q$a;

    iput-wide p3, p0, Lc5/e1;->c:J

    iput-wide p5, p0, Lc5/e1;->d:J

    iput p7, p0, Lc5/e1;->e:I

    iput-object p8, p0, Lc5/e1;->f:Lc5/m;

    iput-boolean p9, p0, Lc5/e1;->g:Z

    iput-object p10, p0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iput-object p11, p0, Lc5/e1;->i:Lb7/i;

    iput-object p12, p0, Lc5/e1;->j:Ljava/util/List;

    iput-object p13, p0, Lc5/e1;->k:Lg6/q$a;

    iput-boolean p14, p0, Lc5/e1;->l:Z

    iput p15, p0, Lc5/e1;->m:I

    move-object/from16 p1, p16

    iput-object p1, p0, Lc5/e1;->n:Lc5/f1;

    move-wide/from16 p1, p17

    iput-wide p1, p0, Lc5/e1;->q:J

    move-wide/from16 p1, p19

    iput-wide p1, p0, Lc5/e1;->r:J

    move-wide/from16 p1, p21

    iput-wide p1, p0, Lc5/e1;->s:J

    move/from16 p1, p23

    iput-boolean p1, p0, Lc5/e1;->o:Z

    move/from16 p1, p24

    iput-boolean p1, p0, Lc5/e1;->p:Z

    return-void
.end method

.method public static i(Lb7/i;)Lc5/e1;
    .registers 26

    new-instance v0, Lc5/e1;

    sget-object v1, Lc5/q1;->a:Lc5/q1$a;

    sget-object v10, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    sget-object v2, Lq9/r;->b:Lq9/r$b;

    sget-object v12, Lq9/l0;->e:Lq9/l0;

    sget-object v16, Lc5/f1;->d:Lc5/f1;

    const/16 v23, 0x0

    const/16 v24, 0x0

    sget-object v2, Lc5/e1;->t:Lg6/q$a;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v5, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    move-object v13, v2

    move-object/from16 v11, p0

    invoke-direct/range {v0 .. v24}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    return-object v0
.end method


# virtual methods
.method public final a(Lg6/q$a;)Lc5/e1;
    .registers 28

    move-object/from16 v0, p0

    new-instance v1, Lc5/e1;

    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v3, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v4, v0, Lc5/e1;->c:J

    iget-wide v6, v0, Lc5/e1;->d:J

    iget v8, v0, Lc5/e1;->e:I

    iget-object v9, v0, Lc5/e1;->f:Lc5/m;

    iget-boolean v10, v0, Lc5/e1;->g:Z

    iget-object v11, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lc5/e1;->i:Lb7/i;

    iget-object v13, v0, Lc5/e1;->j:Ljava/util/List;

    iget-boolean v15, v0, Lc5/e1;->l:Z

    iget v14, v0, Lc5/e1;->m:I

    move-object/from16 v16, v1

    iget-object v1, v0, Lc5/e1;->n:Lc5/f1;

    move-object/from16 v18, v1

    move-object/from16 v17, v2

    iget-wide v1, v0, Lc5/e1;->q:J

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lc5/e1;->r:J

    move-wide/from16 v21, v1

    iget-wide v1, v0, Lc5/e1;->s:J

    move-wide/from16 v23, v1

    iget-boolean v1, v0, Lc5/e1;->o:Z

    iget-boolean v2, v0, Lc5/e1;->p:Z

    move/from16 v25, v2

    move-object/from16 v2, v17

    move-object/from16 v17, v18

    move-wide/from16 v18, v19

    move-wide/from16 v20, v21

    move-wide/from16 v22, v23

    move/from16 v24, v1

    move-object/from16 v1, v16

    move/from16 v16, v14

    move-object/from16 v14, p1

    invoke-direct/range {v1 .. v25}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public final b(Lg6/q$a;JJJJLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;)Lc5/e1;
    .registers 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lg6/q$a;",
            "JJJJ",
            "Lcom/google/android/exoplayer2/source/TrackGroupArray;",
            "Lb7/i;",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/metadata/Metadata;",
            ">;)",
            "Lc5/e1;"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Lc5/e1;

    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget v8, v0, Lc5/e1;->e:I

    iget-object v9, v0, Lc5/e1;->f:Lc5/m;

    iget-boolean v10, v0, Lc5/e1;->g:Z

    iget-object v14, v0, Lc5/e1;->k:Lg6/q$a;

    iget-boolean v15, v0, Lc5/e1;->l:Z

    iget v3, v0, Lc5/e1;->m:I

    iget-object v4, v0, Lc5/e1;->n:Lc5/f1;

    iget-wide v5, v0, Lc5/e1;->q:J

    iget-boolean v7, v0, Lc5/e1;->o:Z

    iget-boolean v11, v0, Lc5/e1;->p:Z

    move-wide/from16 v22, p2

    move-wide/from16 v20, p8

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v16, v3

    move-object/from16 v17, v4

    move-wide/from16 v18, v5

    move/from16 v24, v7

    move/from16 v25, v11

    move-object/from16 v3, p1

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-object/from16 v11, p10

    invoke-direct/range {v1 .. v25}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    return-object v1
.end method

.method public final c(Z)Lc5/e1;
    .registers 30

    move-object/from16 v0, p0

    new-instance v1, Lc5/e1;

    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v3, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v4, v0, Lc5/e1;->c:J

    iget-wide v6, v0, Lc5/e1;->d:J

    iget v8, v0, Lc5/e1;->e:I

    iget-object v9, v0, Lc5/e1;->f:Lc5/m;

    iget-boolean v10, v0, Lc5/e1;->g:Z

    iget-object v11, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lc5/e1;->i:Lb7/i;

    iget-object v13, v0, Lc5/e1;->j:Ljava/util/List;

    iget-object v14, v0, Lc5/e1;->k:Lg6/q$a;

    iget-boolean v15, v0, Lc5/e1;->l:Z

    move-object/from16 v16, v1

    iget v1, v0, Lc5/e1;->m:I

    move/from16 v17, v1

    iget-object v1, v0, Lc5/e1;->n:Lc5/f1;

    move-object/from16 v19, v1

    move-object/from16 v18, v2

    iget-wide v1, v0, Lc5/e1;->q:J

    move-wide/from16 v20, v1

    iget-wide v1, v0, Lc5/e1;->r:J

    move-wide/from16 v22, v1

    iget-wide v1, v0, Lc5/e1;->s:J

    move-wide/from16 v24, v1

    iget-boolean v1, v0, Lc5/e1;->p:Z

    move-object/from16 v2, v18

    move-wide/from16 v26, v24

    move/from16 v24, p1

    move/from16 v25, v1

    move-object/from16 v1, v16

    move/from16 v16, v17

    move-object/from16 v17, v19

    move-wide/from16 v18, v20

    move-wide/from16 v20, v22

    move-wide/from16 v22, v26

    invoke-direct/range {v1 .. v25}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public final d(IZ)Lc5/e1;
    .registers 29

    move-object/from16 v0, p0

    new-instance v1, Lc5/e1;

    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v3, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v4, v0, Lc5/e1;->c:J

    iget-wide v6, v0, Lc5/e1;->d:J

    iget v8, v0, Lc5/e1;->e:I

    iget-object v9, v0, Lc5/e1;->f:Lc5/m;

    iget-boolean v10, v0, Lc5/e1;->g:Z

    iget-object v11, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lc5/e1;->i:Lb7/i;

    iget-object v13, v0, Lc5/e1;->j:Ljava/util/List;

    iget-object v14, v0, Lc5/e1;->k:Lg6/q$a;

    iget-object v15, v0, Lc5/e1;->n:Lc5/f1;

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    iget-wide v1, v0, Lc5/e1;->q:J

    move-wide/from16 v18, v1

    iget-wide v1, v0, Lc5/e1;->r:J

    move-wide/from16 v20, v1

    iget-wide v1, v0, Lc5/e1;->s:J

    move-wide/from16 v22, v1

    iget-boolean v1, v0, Lc5/e1;->o:Z

    iget-boolean v2, v0, Lc5/e1;->p:Z

    move/from16 v24, v1

    move/from16 v25, v2

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move/from16 v16, p1

    move-object/from16 v17, v15

    move/from16 v15, p2

    invoke-direct/range {v1 .. v25}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public final e(Lc5/m;)Lc5/e1;
    .registers 28

    move-object/from16 v0, p0

    new-instance v1, Lc5/e1;

    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v3, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v4, v0, Lc5/e1;->c:J

    iget-wide v6, v0, Lc5/e1;->d:J

    iget v8, v0, Lc5/e1;->e:I

    iget-boolean v10, v0, Lc5/e1;->g:Z

    iget-object v11, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lc5/e1;->i:Lb7/i;

    iget-object v13, v0, Lc5/e1;->j:Ljava/util/List;

    iget-object v14, v0, Lc5/e1;->k:Lg6/q$a;

    iget-boolean v15, v0, Lc5/e1;->l:Z

    iget v9, v0, Lc5/e1;->m:I

    move-object/from16 v16, v1

    iget-object v1, v0, Lc5/e1;->n:Lc5/f1;

    move-object/from16 v18, v1

    move-object/from16 v17, v2

    iget-wide v1, v0, Lc5/e1;->q:J

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lc5/e1;->r:J

    move-wide/from16 v21, v1

    iget-wide v1, v0, Lc5/e1;->s:J

    move-wide/from16 v23, v1

    iget-boolean v1, v0, Lc5/e1;->o:Z

    iget-boolean v2, v0, Lc5/e1;->p:Z

    move/from16 v25, v2

    move-object/from16 v2, v17

    move-object/from16 v17, v18

    move-wide/from16 v18, v19

    move-wide/from16 v20, v21

    move-wide/from16 v22, v23

    move/from16 v24, v1

    move-object/from16 v1, v16

    move/from16 v16, v9

    move-object/from16 v9, p1

    invoke-direct/range {v1 .. v25}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public final f(Lc5/f1;)Lc5/e1;
    .registers 30

    move-object/from16 v0, p0

    new-instance v1, Lc5/e1;

    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v3, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v4, v0, Lc5/e1;->c:J

    iget-wide v6, v0, Lc5/e1;->d:J

    iget v8, v0, Lc5/e1;->e:I

    iget-object v9, v0, Lc5/e1;->f:Lc5/m;

    iget-boolean v10, v0, Lc5/e1;->g:Z

    iget-object v11, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lc5/e1;->i:Lb7/i;

    iget-object v13, v0, Lc5/e1;->j:Ljava/util/List;

    iget-object v14, v0, Lc5/e1;->k:Lg6/q$a;

    iget-boolean v15, v0, Lc5/e1;->l:Z

    move-object/from16 v16, v1

    iget v1, v0, Lc5/e1;->m:I

    move/from16 v18, v1

    move-object/from16 v17, v2

    iget-wide v1, v0, Lc5/e1;->q:J

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lc5/e1;->r:J

    move-wide/from16 v21, v1

    iget-wide v1, v0, Lc5/e1;->s:J

    move-wide/from16 v23, v1

    iget-boolean v1, v0, Lc5/e1;->o:Z

    iget-boolean v2, v0, Lc5/e1;->p:Z

    move-wide/from16 v26, v23

    move/from16 v24, v1

    move-object/from16 v1, v16

    move/from16 v16, v18

    move-wide/from16 v18, v19

    move-wide/from16 v20, v21

    move-wide/from16 v22, v26

    move/from16 v25, v2

    move-object/from16 v2, v17

    move-object/from16 v17, p1

    invoke-direct/range {v1 .. v25}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public final g(I)Lc5/e1;
    .registers 28

    move-object/from16 v0, p0

    new-instance v1, Lc5/e1;

    iget-object v2, v0, Lc5/e1;->a:Lc5/q1;

    iget-object v3, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v4, v0, Lc5/e1;->c:J

    iget-wide v6, v0, Lc5/e1;->d:J

    iget-object v9, v0, Lc5/e1;->f:Lc5/m;

    iget-boolean v10, v0, Lc5/e1;->g:Z

    iget-object v11, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lc5/e1;->i:Lb7/i;

    iget-object v13, v0, Lc5/e1;->j:Ljava/util/List;

    iget-object v14, v0, Lc5/e1;->k:Lg6/q$a;

    iget-boolean v15, v0, Lc5/e1;->l:Z

    iget v8, v0, Lc5/e1;->m:I

    move-object/from16 v16, v1

    iget-object v1, v0, Lc5/e1;->n:Lc5/f1;

    move-object/from16 v18, v1

    move-object/from16 v17, v2

    iget-wide v1, v0, Lc5/e1;->q:J

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lc5/e1;->r:J

    move-wide/from16 v21, v1

    iget-wide v1, v0, Lc5/e1;->s:J

    move-wide/from16 v23, v1

    iget-boolean v1, v0, Lc5/e1;->o:Z

    iget-boolean v2, v0, Lc5/e1;->p:Z

    move/from16 v25, v2

    move-object/from16 v2, v17

    move-object/from16 v17, v18

    move-wide/from16 v18, v19

    move-wide/from16 v20, v21

    move-wide/from16 v22, v23

    move/from16 v24, v1

    move-object/from16 v1, v16

    move/from16 v16, v8

    move/from16 v8, p1

    invoke-direct/range {v1 .. v25}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public final h(Lc5/q1;)Lc5/e1;
    .registers 30

    move-object/from16 v0, p0

    new-instance v1, Lc5/e1;

    iget-object v3, v0, Lc5/e1;->b:Lg6/q$a;

    iget-wide v4, v0, Lc5/e1;->c:J

    iget-wide v6, v0, Lc5/e1;->d:J

    iget v8, v0, Lc5/e1;->e:I

    iget-object v9, v0, Lc5/e1;->f:Lc5/m;

    iget-boolean v10, v0, Lc5/e1;->g:Z

    iget-object v11, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v12, v0, Lc5/e1;->i:Lb7/i;

    iget-object v13, v0, Lc5/e1;->j:Ljava/util/List;

    iget-object v14, v0, Lc5/e1;->k:Lg6/q$a;

    iget-boolean v15, v0, Lc5/e1;->l:Z

    iget v2, v0, Lc5/e1;->m:I

    move-object/from16 v16, v1

    iget-object v1, v0, Lc5/e1;->n:Lc5/f1;

    move-object/from16 v18, v1

    move/from16 v17, v2

    iget-wide v1, v0, Lc5/e1;->q:J

    move-wide/from16 v19, v1

    iget-wide v1, v0, Lc5/e1;->r:J

    move-wide/from16 v21, v1

    iget-wide v1, v0, Lc5/e1;->s:J

    move-wide/from16 v23, v1

    iget-boolean v1, v0, Lc5/e1;->o:Z

    iget-boolean v2, v0, Lc5/e1;->p:Z

    move-wide/from16 v26, v23

    move/from16 v24, v1

    move-object/from16 v1, v16

    move/from16 v16, v17

    move-object/from16 v17, v18

    move-wide/from16 v18, v19

    move-wide/from16 v20, v21

    move-wide/from16 v22, v26

    move/from16 v25, v2

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v25}, Lc5/e1;-><init>(Lc5/q1;Lg6/q$a;JJILc5/m;ZLcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/i;Ljava/util/List;Lg6/q$a;ZILc5/f1;JJJZZ)V

    move-object/from16 v16, v1

    return-object v16
.end method
