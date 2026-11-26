###### Class com.google.android.exoplayer2.metadata.id3.Id3Frame (com.google.android.exoplayer2.metadata.id3.Id3Frame)
.class public abstract Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/metadata/Metadata$Entry;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final synthetic F()[B
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public synthetic b(Lc5/u0$a;)V
    .registers 2

    return-void
.end method

.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final synthetic p()Lcom/google/android/exoplayer2/Format;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;->a:Ljava/lang/String;

    return-object v0
.end method
