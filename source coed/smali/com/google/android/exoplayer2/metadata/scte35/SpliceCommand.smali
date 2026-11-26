###### Class com.google.android.exoplayer2.metadata.scte35.SpliceCommand (com.google.android.exoplayer2.metadata.scte35.SpliceCommand)
.class public abstract Lcom/google/android/exoplayer2/metadata/scte35/SpliceCommand;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/metadata/Metadata$Entry;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic F()[B
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final synthetic b(Lc5/u0$a;)V
    .registers 2

    return-void
.end method

.method public final describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final synthetic p()Lcom/google/android/exoplayer2/Format;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SCTE-35 splice command: type="

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
