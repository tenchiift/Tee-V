###### Class m6.e (m6.e)
.class public final Lm6/e;
.super Lm6/f;


# instance fields
.field public final d:I

.field public final e:J

.field public final f:Z

.field public final g:Z

.field public final h:J

.field public final i:Z

.field public final j:I

.field public final k:J

.field public final l:I

.field public final m:J

.field public final n:J

.field public final o:Z

.field public final p:Z

.field public final q:Lcom/google/android/exoplayer2/drm/DrmInitData;

.field public final r:Lq9/r;

.field public final s:Lq9/r;

.field public final t:Lq9/t;

.field public final u:J

.field public final v:Lm6/e$e;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/util/List;JZJZIJIJJZZZLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/util/List;Ljava/util/List;Lm6/e$e;Ljava/util/Map;)V
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;JZJZIJIJJZZZ",
            "Lcom/google/android/exoplayer2/drm/DrmInitData;",
            "Ljava/util/List<",
            "Lm6/e$c;",
            ">;",
            "Ljava/util/List<",
            "Lm6/e$a;",
            ">;",
            "Lm6/e$e;",
            "Ljava/util/Map<",
            "Landroid/net/Uri;",
            "Lm6/e$b;",
            ">;)V"
        }
    .end annotation

    move/from16 v0, p18

    invoke-direct {p0, p2, p3, v0}, Lm6/f;-><init>(Ljava/lang/String;Ljava/util/List;Z)V

    iput p1, p0, Lm6/e;->d:I

    iput-wide p7, p0, Lm6/e;->h:J

    iput-boolean p6, p0, Lm6/e;->g:Z

    iput-boolean p9, p0, Lm6/e;->i:Z

    iput p10, p0, Lm6/e;->j:I

    move-wide p1, p11

    iput-wide p1, p0, Lm6/e;->k:J

    move/from16 p1, p13

    iput p1, p0, Lm6/e;->l:I

    move-wide/from16 p1, p14

    iput-wide p1, p0, Lm6/e;->m:J

    move-wide/from16 p1, p16

    iput-wide p1, p0, Lm6/e;->n:J

    move/from16 p1, p19

    iput-boolean p1, p0, Lm6/e;->o:Z

    move/from16 p1, p20

    iput-boolean p1, p0, Lm6/e;->p:Z

    move-object/from16 p1, p21

    iput-object p1, p0, Lm6/e;->q:Lcom/google/android/exoplayer2/drm/DrmInitData;

    invoke-static/range {p22 .. p22}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object p1

    iput-object p1, p0, Lm6/e;->r:Lq9/r;

    invoke-static/range {p23 .. p23}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object p1

    iput-object p1, p0, Lm6/e;->s:Lq9/r;

    invoke-static/range {p25 .. p25}, Lq9/t;->a(Ljava/util/Map;)Lq9/t;

    move-result-object p1

    iput-object p1, p0, Lm6/e;->t:Lq9/t;

    invoke-interface/range {p23 .. p23}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const-wide/16 p2, 0x0

    if-nez p1, :cond_52

    invoke-static/range {p23 .. p23}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm6/e$a;

    iget-wide v0, p1, Lm6/e$d;->e:J

    iget-wide v2, p1, Lm6/e$d;->c:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lm6/e;->u:J

    goto :goto_68

    :cond_52
    invoke-interface/range {p22 .. p22}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_66

    invoke-static/range {p22 .. p22}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm6/e$c;

    iget-wide v0, p1, Lm6/e$d;->e:J

    iget-wide v2, p1, Lm6/e$d;->c:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lm6/e;->u:J

    goto :goto_68

    :cond_66
    iput-wide p2, p0, Lm6/e;->u:J

    :goto_68
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p4, v0

    if-nez p1, :cond_72

    goto :goto_84

    :cond_72
    cmp-long p1, p4, p2

    if-ltz p1, :cond_7d

    iget-wide v0, p0, Lm6/e;->u:J

    invoke-static {v0, v1, p4, p5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    goto :goto_84

    :cond_7d
    iget-wide v0, p0, Lm6/e;->u:J

    add-long/2addr v0, p4

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_84
    iput-wide v0, p0, Lm6/e;->e:J

    cmp-long p1, p4, p2

    if-ltz p1, :cond_8c

    const/4 p1, 0x1

    goto :goto_8d

    :cond_8c
    const/4 p1, 0x0

    :goto_8d
    iput-boolean p1, p0, Lm6/e;->f:Z

    move-object/from16 p1, p24

    iput-object p1, p0, Lm6/e;->v:Lm6/e$e;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;)Ljava/lang/Object;
    .registers 2

    return-object p0
.end method

###### Class m6.e.a (m6.e$a)
.class public final Lm6/e$a;
.super Lm6/e$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final l:Z

.field public final m:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lm6/e$c;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZZZ)V
    .registers 18

    invoke-direct/range {p0 .. p15}, Lm6/e$d;-><init>(Ljava/lang/String;Lm6/e$c;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZ)V

    move/from16 p1, p16

    iput-boolean p1, p0, Lm6/e$a;->l:Z

    move/from16 p1, p17

    iput-boolean p1, p0, Lm6/e$a;->m:Z

    return-void
.end method

###### Class m6.e.b (m6.e$b)
.class public final Lm6/e$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:J

.field public final b:I


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p2, p0, Lm6/e$b;->a:J

    iput p1, p0, Lm6/e$b;->b:I

    return-void
.end method

###### Class m6.e.c (m6.e$c)
.class public final Lm6/e$c;
.super Lm6/e$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final l:Ljava/lang/String;

.field public final m:Lq9/r;


# direct methods
.method public constructor <init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;)V
    .registers 27

    sget-object v0, Lq9/r;->b:Lq9/r$b;

    sget-object v18, Lq9/l0;->e:Lq9/l0;

    const/4 v3, 0x0

    const-string v4, ""

    const-wide/16 v5, 0x0

    const/4 v7, -0x1

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v10, 0x0

    const/16 v17, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v13, p2

    move-wide/from16 v15, p4

    move-object/from16 v11, p6

    move-object/from16 v12, p7

    invoke-direct/range {v1 .. v18}, Lm6/e$c;-><init>(Ljava/lang/String;Lm6/e$c;Ljava/lang/String;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZLjava/util/List;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lm6/e$c;Ljava/lang/String;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZLjava/util/List;)V
    .registers 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lm6/e$c;",
            "Ljava/lang/String;",
            "JIJ",
            "Lcom/google/android/exoplayer2/drm/DrmInitData;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JJZ",
            "Ljava/util/List<",
            "Lm6/e$a;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p4

    move/from16 v5, p6

    move-wide/from16 v6, p7

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move-object/from16 v10, p11

    move-wide/from16 v11, p12

    move-wide/from16 v13, p14

    move/from16 v15, p16

    invoke-direct/range {v0 .. v15}, Lm6/e$d;-><init>(Ljava/lang/String;Lm6/e$c;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZ)V

    move-object/from16 v1, p3

    iput-object v1, v0, Lm6/e$c;->l:Ljava/lang/String;

    invoke-static/range {p17 .. p17}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v1

    iput-object v1, v0, Lm6/e$c;->m:Lq9/r;

    return-void
.end method

###### Class m6.e.d (m6.e$d)
.class public Lm6/e$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lm6/e$c;

.field public final c:J

.field public final d:I

.field public final e:J

.field public final f:Lcom/google/android/exoplayer2/drm/DrmInitData;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:J

.field public final j:J

.field public final k:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lm6/e$c;JIJLcom/google/android/exoplayer2/drm/DrmInitData;Ljava/lang/String;Ljava/lang/String;JJZ)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm6/e$d;->a:Ljava/lang/String;

    iput-object p2, p0, Lm6/e$d;->b:Lm6/e$c;

    iput-wide p3, p0, Lm6/e$d;->c:J

    iput p5, p0, Lm6/e$d;->d:I

    iput-wide p6, p0, Lm6/e$d;->e:J

    iput-object p8, p0, Lm6/e$d;->f:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-object p9, p0, Lm6/e$d;->g:Ljava/lang/String;

    iput-object p10, p0, Lm6/e$d;->h:Ljava/lang/String;

    iput-wide p11, p0, Lm6/e$d;->i:J

    iput-wide p13, p0, Lm6/e$d;->j:J

    iput-boolean p15, p0, Lm6/e$d;->k:Z

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 7

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-wide v2, p0, Lm6/e$d;->e:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long p1, v2, v0

    if-gez p1, :cond_18

    const/4 p1, -0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

###### Class m6.e.C0277e (m6.e$e)
.class public final Lm6/e$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:J

.field public final b:Z

.field public final c:J

.field public final d:J

.field public final e:Z


# direct methods
.method public constructor <init>(JZJJZ)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lm6/e$e;->a:J

    iput-boolean p3, p0, Lm6/e$e;->b:Z

    iput-wide p4, p0, Lm6/e$e;->c:J

    iput-wide p6, p0, Lm6/e$e;->d:J

    iput-boolean p8, p0, Lm6/e$e;->e:Z

    return-void
.end method
