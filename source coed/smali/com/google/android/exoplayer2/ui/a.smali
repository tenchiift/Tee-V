###### Class com.google.android.exoplayer2.ui.a (com.google.android.exoplayer2.ui.a)
.class public final Lcom/google/android/exoplayer2/ui/a;
.super Ljava/lang/Object;


# static fields
.field public static final g:Lcom/google/android/exoplayer2/ui/a;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcom/google/android/exoplayer2/ui/a;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v1, -0x1

    const/high16 v2, -0x1000000

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/google/android/exoplayer2/ui/a;-><init>(IIIIILandroid/graphics/Typeface;)V

    sput-object v0, Lcom/google/android/exoplayer2/ui/a;->g:Lcom/google/android/exoplayer2/ui/a;

    return-void
.end method

.method public constructor <init>(IIIIILandroid/graphics/Typeface;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/exoplayer2/ui/a;->a:I

    iput p2, p0, Lcom/google/android/exoplayer2/ui/a;->b:I

    iput p3, p0, Lcom/google/android/exoplayer2/ui/a;->c:I

    iput p4, p0, Lcom/google/android/exoplayer2/ui/a;->d:I

    iput p5, p0, Lcom/google/android/exoplayer2/ui/a;->e:I

    iput-object p6, p0, Lcom/google/android/exoplayer2/ui/a;->f:Landroid/graphics/Typeface;

    return-void
.end method
