###### Class com.google.android.exoplayer2.trackselection.b (com.google.android.exoplayer2.trackselection.b)
.class public interface abstract Lcom/google/android/exoplayer2/trackselection/b;
.super Ljava/lang/Object;

# interfaces
.implements Lb7/f;


# virtual methods
.method public abstract a()I
.end method

.method public abstract c(IJ)Z
.end method

.method public abstract d(IJ)Z
.end method

.method public abstract disable()V
.end method

.method public abstract f(F)V
.end method

.method public abstract g()Ljava/lang/Object;
.end method

.method public abstract j(JJLjava/util/List;[Li6/n;)V
.end method

.method public abstract k()V
.end method

.method public abstract l(JLjava/util/List;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "+",
            "Li6/m;",
            ">;)I"
        }
    .end annotation
.end method

.method public abstract n()I
.end method

.method public abstract o()Lcom/google/android/exoplayer2/Format;
.end method

.method public abstract p()I
.end method

###### Class com.google.android.exoplayer2.trackselection.b.a (com.google.android.exoplayer2.trackselection.b$a)
.class public final Lcom/google/android/exoplayer2/trackselection/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/TrackGroup;

.field public final b:[I


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/TrackGroup;[II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    iput-object p2, p0, Lcom/google/android/exoplayer2/trackselection/b$a;->b:[I

    return-void
.end method
