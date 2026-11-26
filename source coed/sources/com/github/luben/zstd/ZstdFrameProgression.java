package com.github.luben.zstd;

/* JADX INFO: loaded from: classes.dex */
public class ZstdFrameProgression {
    private long consumed;
    private int currentJobID;
    private long flushed;
    private long ingested;
    private int nbActiveWorkers;
    private long produced;

    public ZstdFrameProgression(long j, long j10, long j11, long j12, int i10, int i11) {
        this.ingested = j;
        this.consumed = j10;
        this.produced = j11;
        this.flushed = j12;
        this.currentJobID = i10;
        this.nbActiveWorkers = i11;
    }

    public long getConsumed() {
        return this.consumed;
    }

    public int getCurrentJobID() {
        return this.currentJobID;
    }

    public long getFlushed() {
        return this.flushed;
    }

    public long getIngested() {
        return this.ingested;
    }

    public int getNbActiveWorkers() {
        return this.nbActiveWorkers;
    }

    public long getProduced() {
        return this.produced;
    }
}
