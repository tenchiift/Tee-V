###### Class com.google.android.exoplayer.MediaFormat (com.google.android.exoplayer.MediaFormat)
.class public final Lcom/google/android/exoplayer/MediaFormat;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/exoplayer/MediaFormat;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I

.field public final e:J

.field public final f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field public final g:Z

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:F

.field public final n:I

.field public final o:[B

.field public final p:Lcom/google/android/exoplayer/ColorInfo;

.field public final q:I

.field public final r:I

.field public final s:I

.field public final t:I

.field public final u:I

.field public final v:Ljava/lang/String;

.field public final w:J

.field public x:I

.field public y:Landroid/media/MediaFormat;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/exoplayer/MediaFormat$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/exoplayer/MediaFormat;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->d:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->l:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->m:F

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->q:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->r:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/exoplayer/MediaFormat;->w:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_64

    goto :goto_65

    :cond_64
    const/4 v2, 0x0

    :goto_65
    iput-boolean v2, p0, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->j:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->k:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->s:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->t:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->u:I

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_8f

    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    :cond_8f
    iput-object v1, p0, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->n:I

    const-class v0, Lcom/google/android/exoplayer/ColorInfo;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/google/android/exoplayer/ColorInfo;

    iput-object p1, p0, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIJIIIFII",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/List<",
            "[B>;ZIIIII[BI",
            "Lcom/google/android/exoplayer/ColorInfo;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_51

    iput-object p2, p0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iput p3, p0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    iput p4, p0, Lcom/google/android/exoplayer/MediaFormat;->d:I

    iput-wide p5, p0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    iput p7, p0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    iput p8, p0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    iput p9, p0, Lcom/google/android/exoplayer/MediaFormat;->l:I

    iput p10, p0, Lcom/google/android/exoplayer/MediaFormat;->m:F

    iput p11, p0, Lcom/google/android/exoplayer/MediaFormat;->q:I

    iput p12, p0, Lcom/google/android/exoplayer/MediaFormat;->r:I

    iput-object p13, p0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    iput-wide p14, p0, Lcom/google/android/exoplayer/MediaFormat;->w:J

    if-nez p16, :cond_28

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_2a

    :cond_28
    move-object/from16 p1, p16

    :goto_2a
    iput-object p1, p0, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    move/from16 p1, p17

    iput-boolean p1, p0, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    move/from16 p1, p18

    iput p1, p0, Lcom/google/android/exoplayer/MediaFormat;->j:I

    move/from16 p1, p19

    iput p1, p0, Lcom/google/android/exoplayer/MediaFormat;->k:I

    move/from16 p1, p20

    iput p1, p0, Lcom/google/android/exoplayer/MediaFormat;->s:I

    move/from16 p1, p21

    iput p1, p0, Lcom/google/android/exoplayer/MediaFormat;->t:I

    move/from16 p1, p22

    iput p1, p0, Lcom/google/android/exoplayer/MediaFormat;->u:I

    move-object/from16 p1, p23

    iput-object p1, p0, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    move/from16 p1, p24

    iput p1, p0, Lcom/google/android/exoplayer/MediaFormat;->n:I

    move-object/from16 p1, p25

    iput-object p1, p0, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    return-void

    :cond_51
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public static f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;
    .registers 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIJII",
            "Ljava/util/List<",
            "[B>;",
            "Ljava/lang/String;",
            "I)",
            "Lcom/google/android/exoplayer/MediaFormat;"
        }
    .end annotation

    new-instance v0, Lcom/google/android/exoplayer/MediaFormat;

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/high16 v10, -0x40800000    # -1.0f

    const-wide v14, 0x7fffffffffffffffL

    const/16 v17, 0x0

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/16 v23, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-wide/from16 v5, p4

    move/from16 v11, p6

    move/from16 v12, p7

    move-object/from16 v16, p8

    move-object/from16 v13, p9

    move/from16 v20, p10

    invoke-direct/range {v0 .. v25}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    return-object v0
.end method

.method public static g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;
    .registers 34

    new-instance v0, Lcom/google/android/exoplayer/MediaFormat;

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/4 v4, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/high16 v10, -0x40800000    # -1.0f

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/16 v23, 0x0

    move/from16 v3, p0

    move-wide/from16 v5, p1

    move-wide/from16 v14, p3

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    move-object/from16 v13, p7

    invoke-direct/range {v0 .. v25}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    return-object v0
.end method

.method public static h(Ljava/lang/String;JIILjava/util/List;F)Lcom/google/android/exoplayer/MediaFormat;
    .registers 33

    new-instance v0, Lcom/google/android/exoplayer/MediaFormat;

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/4 v1, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v9, -0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v13, 0x0

    const-wide v14, 0x7fffffffffffffffL

    const/16 v17, 0x0

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/16 v23, 0x0

    move-object/from16 v2, p0

    move-wide/from16 v5, p1

    move/from16 v7, p3

    move/from16 v8, p4

    move-object/from16 v16, p5

    move/from16 v10, p6

    invoke-direct/range {v0 .. v25}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    return-object v0
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;IF[BILcom/google/android/exoplayer/ColorInfo;)Lcom/google/android/exoplayer/MediaFormat;
    .registers 40
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IIJII",
            "Ljava/util/List<",
            "[B>;IF[BI",
            "Lcom/google/android/exoplayer/ColorInfo;",
            ")",
            "Lcom/google/android/exoplayer/MediaFormat;"
        }
    .end annotation

    new-instance v0, Lcom/google/android/exoplayer/MediaFormat;

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v13, 0x0

    const-wide v14, 0x7fffffffffffffffL

    const/16 v17, 0x0

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v20, -0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-wide/from16 v5, p4

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v16, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v23, p11

    move/from16 v24, p12

    move-object/from16 v25, p13

    invoke-direct/range {v0 .. v25}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    return-object v0
.end method

.method public static final j(Landroid/media/MediaFormat;Ljava/lang/String;I)V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x10
    .end annotation

    const/4 v0, -0x1

    if-eq p2, v0, :cond_6

    invoke-virtual {p0, p1, p2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_6
    return-void
.end method


# virtual methods
.method public final a()Lcom/google/android/exoplayer/MediaFormat;
    .registers 28

    move-object/from16 v0, p0

    new-instance v1, Lcom/google/android/exoplayer/MediaFormat;

    iget v2, v0, Lcom/google/android/exoplayer/MediaFormat;->n:I

    iget-object v3, v0, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    move/from16 v25, v2

    move-object/from16 v26, v3

    iget-object v3, v0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    const/4 v5, -0x1

    iget-wide v6, v0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/high16 v11, -0x40800000    # -1.0f

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v14, 0x0

    const-wide v15, 0x7fffffffffffffffL

    const/16 v17, 0x0

    const/16 v18, 0x1

    iget v2, v0, Lcom/google/android/exoplayer/MediaFormat;->j:I

    iget v4, v0, Lcom/google/android/exoplayer/MediaFormat;->k:I

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/16 v23, -0x1

    const/16 v24, 0x0

    move/from16 v19, v2

    move/from16 v20, v4

    const/4 v2, 0x0

    const/4 v4, -0x1

    invoke-direct/range {v1 .. v26}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    return-object v1
.end method

.method public final c(II)Lcom/google/android/exoplayer/MediaFormat;
    .registers 33

    move-object/from16 v0, p0

    new-instance v1, Lcom/google/android/exoplayer/MediaFormat;

    iget v2, v0, Lcom/google/android/exoplayer/MediaFormat;->n:I

    iget-object v3, v0, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    move/from16 v25, v2

    iget-object v2, v0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    move-object/from16 v26, v3

    iget-object v3, v0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget v4, v0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    iget v5, v0, Lcom/google/android/exoplayer/MediaFormat;->d:I

    iget-wide v6, v0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    iget v8, v0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    iget v9, v0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    iget v10, v0, Lcom/google/android/exoplayer/MediaFormat;->l:I

    iget v11, v0, Lcom/google/android/exoplayer/MediaFormat;->m:F

    iget v12, v0, Lcom/google/android/exoplayer/MediaFormat;->q:I

    iget v13, v0, Lcom/google/android/exoplayer/MediaFormat;->r:I

    iget-object v14, v0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    move-object v15, v1

    move-object/from16 v16, v2

    iget-wide v1, v0, Lcom/google/android/exoplayer/MediaFormat;->w:J

    move-wide/from16 v17, v1

    iget-object v1, v0, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    iget-boolean v2, v0, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    move-object/from16 v19, v1

    iget v1, v0, Lcom/google/android/exoplayer/MediaFormat;->j:I

    move/from16 v20, v1

    iget v1, v0, Lcom/google/android/exoplayer/MediaFormat;->k:I

    move/from16 v21, v1

    iget v1, v0, Lcom/google/android/exoplayer/MediaFormat;->s:I

    move/from16 v22, v1

    iget-object v1, v0, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    move/from16 v23, p2

    move-object/from16 v24, v1

    move-object v1, v15

    move/from16 v27, v22

    move/from16 v22, p1

    move-wide/from16 v28, v17

    move/from16 v18, v2

    move-object/from16 v2, v16

    move-wide/from16 v15, v28

    move-object/from16 v17, v19

    move/from16 v19, v20

    move/from16 v20, v21

    move/from16 v21, v27

    invoke-direct/range {v1 .. v26}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    move-object v15, v1

    return-object v15
.end method

.method public final describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final e(II)Lcom/google/android/exoplayer/MediaFormat;
    .registers 33

    move-object/from16 v0, p0

    new-instance v1, Lcom/google/android/exoplayer/MediaFormat;

    iget v2, v0, Lcom/google/android/exoplayer/MediaFormat;->n:I

    iget-object v3, v0, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    move/from16 v25, v2

    iget-object v2, v0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    move-object/from16 v26, v3

    iget-object v3, v0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget v4, v0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    iget v5, v0, Lcom/google/android/exoplayer/MediaFormat;->d:I

    iget-wide v6, v0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    iget v8, v0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    iget v9, v0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    iget v10, v0, Lcom/google/android/exoplayer/MediaFormat;->l:I

    iget v11, v0, Lcom/google/android/exoplayer/MediaFormat;->m:F

    iget v12, v0, Lcom/google/android/exoplayer/MediaFormat;->q:I

    iget v13, v0, Lcom/google/android/exoplayer/MediaFormat;->r:I

    iget-object v14, v0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    move-object v15, v1

    move-object/from16 v16, v2

    iget-wide v1, v0, Lcom/google/android/exoplayer/MediaFormat;->w:J

    move-wide/from16 v17, v1

    iget-object v1, v0, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    iget-boolean v2, v0, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    move-object/from16 v19, v1

    iget v1, v0, Lcom/google/android/exoplayer/MediaFormat;->s:I

    move/from16 v21, v1

    iget v1, v0, Lcom/google/android/exoplayer/MediaFormat;->t:I

    move/from16 v22, v1

    iget v1, v0, Lcom/google/android/exoplayer/MediaFormat;->u:I

    move/from16 v23, v1

    iget-object v1, v0, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    move/from16 v20, p2

    move-object/from16 v24, v1

    move-object v1, v15

    move-object/from16 v27, v19

    move/from16 v19, p1

    move-wide/from16 v28, v17

    move/from16 v18, v2

    move-object/from16 v2, v16

    move-wide/from16 v15, v28

    move-object/from16 v17, v27

    invoke-direct/range {v1 .. v26}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    move-object v15, v1

    return-object v15
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 10

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_de

    const-class v2, Lcom/google/android/exoplayer/MediaFormat;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_11

    goto/16 :goto_de

    :cond_11
    check-cast p1, Lcom/google/android/exoplayer/MediaFormat;

    iget-object v2, p1, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    iget-boolean v3, p0, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    iget-boolean v4, p1, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->c:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->d:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->d:I

    if-ne v3, v4, :cond_de

    iget-wide v3, p0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    iget-wide v5, p1, Lcom/google/android/exoplayer/MediaFormat;->e:J

    cmp-long v7, v3, v5

    if-nez v7, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->h:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->i:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->l:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->l:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->m:F

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->m:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->j:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->j:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->k:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->k:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->q:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->q:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->r:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->r:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->s:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->s:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->t:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->t:I

    if-ne v3, v4, :cond_de

    iget v3, p0, Lcom/google/android/exoplayer/MediaFormat;->u:I

    iget v4, p1, Lcom/google/android/exoplayer/MediaFormat;->u:I

    if-ne v3, v4, :cond_de

    iget-wide v3, p0, Lcom/google/android/exoplayer/MediaFormat;->w:J

    iget-wide v5, p1, Lcom/google/android/exoplayer/MediaFormat;->w:J

    cmp-long v7, v3, v5

    if-nez v7, :cond_de

    iget-object v3, p0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    iget-object v4, p1, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    invoke-static {v3, v4}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_de

    iget-object v3, p0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    iget-object v4, p1, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    invoke-static {v3, v4}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_de

    iget-object v3, p0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget-object v4, p1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-static {v3, v4}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_de

    iget-object v3, p0, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ne v4, v5, :cond_de

    iget-object v4, p0, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    iget-object v5, p1, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    invoke-static {v4, v5}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_de

    iget-object v4, p0, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    iget-object v5, p1, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_de

    iget v4, p0, Lcom/google/android/exoplayer/MediaFormat;->n:I

    iget p1, p1, Lcom/google/android/exoplayer/MediaFormat;->n:I

    if-eq v4, p1, :cond_c0

    goto :goto_de

    :cond_c0
    const/4 p1, 0x0

    :goto_c1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-ge p1, v4, :cond_dd

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_da

    return v1

    :cond_da
    add-int/lit8 p1, p1, 0x1

    goto :goto_c1

    :cond_dd
    return v0

    :cond_de
    :goto_de
    return v1
.end method

.method public final hashCode()I
    .registers 5

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->x:I

    if-nez v0, :cond_b1

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    if-nez v1, :cond_b

    const/4 v1, 0x0

    goto :goto_f

    :cond_b
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_f
    const/16 v2, 0x20f

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget-object v1, p0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    if-nez v1, :cond_1a

    const/4 v1, 0x0

    goto :goto_1e

    :cond_1a
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1e
    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget v1, p0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget v1, p0, Lcom/google/android/exoplayer/MediaFormat;->d:I

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget v1, p0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget v1, p0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget v1, p0, Lcom/google/android/exoplayer/MediaFormat;->l:I

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x1f

    iget v1, p0, Lcom/google/android/exoplayer/MediaFormat;->m:F

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    long-to-int v3, v2

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v2, p0, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    if-eqz v2, :cond_50

    const/16 v2, 0x4cf

    goto :goto_52

    :cond_50
    const/16 v2, 0x4d5

    :goto_52
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->j:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->k:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->q:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->r:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->s:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->t:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->u:I

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    if-nez v2, :cond_7e

    const/4 v2, 0x0

    goto :goto_82

    :cond_7e
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_82
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lcom/google/android/exoplayer/MediaFormat;->w:J

    long-to-int v3, v2

    add-int/2addr v1, v3

    :goto_89
    iget-object v2, p0, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_a1

    mul-int/lit8 v1, v1, 0x1f

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_89

    :cond_a1
    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/google/android/exoplayer/MediaFormat;->n:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/google/android/exoplayer/MediaFormat;->x:I

    :cond_b1
    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->x:I

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MediaFormat("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->d:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->l:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->m:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->q:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->r:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->j:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->k:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->s:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/exoplayer/MediaFormat;->t:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/google/android/exoplayer/MediaFormat;->u:I

    const-string v2, ")"

    invoke-static {v0, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->d:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-wide v0, p0, Lcom/google/android/exoplayer/MediaFormat;->e:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->l:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->m:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->q:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->r:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/google/android/exoplayer/MediaFormat;->w:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    iget-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    iget-boolean v0, p0, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->j:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->k:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->s:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->t:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->u:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    if-eqz v0, :cond_6a

    const/4 v1, 0x1

    goto :goto_6b

    :cond_6a
    const/4 v1, 0x0

    :goto_6b
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz v0, :cond_73

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    :cond_73
    iget v0, p0, Lcom/google/android/exoplayer/MediaFormat;->n:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

###### Class com.google.android.exoplayer.MediaFormat.a (com.google.android.exoplayer.MediaFormat$a)
.class public final Lcom/google/android/exoplayer/MediaFormat$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/google/android/exoplayer/MediaFormat;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lcom/google/android/exoplayer/MediaFormat;

    invoke-direct {v0, p1}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/exoplayer/MediaFormat;

    return-object p1
.end method
