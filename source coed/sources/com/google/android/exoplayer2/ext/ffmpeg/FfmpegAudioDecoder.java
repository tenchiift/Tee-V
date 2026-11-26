package com.google.android.exoplayer2.ext.ffmpeg;

import com.google.android.exoplayer2.Format;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import d7.j0;
import d7.x;
import f5.g;
import f5.j;
import f5.k;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.List;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
final class FfmpegAudioDecoder extends j {
    private static final int AUDIO_DECODER_ERROR_INVALID_DATA = -1;
    private static final int AUDIO_DECODER_ERROR_OTHER = -2;
    private static final int OUTPUT_BUFFER_SIZE_16BIT = 65536;
    private static final int OUTPUT_BUFFER_SIZE_32BIT = 131072;
    private volatile int channelCount;
    private final String codecName;
    private final int encoding;
    private final byte[] extraData;
    private boolean hasOutputFormat;
    private long nativeContext;
    private final int outputBufferSize;
    private volatile int sampleRate;

    public FfmpegAudioDecoder(Format format, int i10, int i11, int i12, boolean z10) throws FfmpegDecoderException {
        super(new g[i10], new k[i11]);
        if (!FfmpegLibrary.isAvailable()) {
            throw new FfmpegDecoderException("Failed to load decoder native libraries.");
        }
        String str = format.f9425l;
        String str2 = format.f9425l;
        str.getClass();
        String codecName = FfmpegLibrary.getCodecName(str2);
        codecName.getClass();
        this.codecName = codecName;
        byte[] extraData = getExtraData(str2, format.f9427n);
        this.extraData = extraData;
        this.encoding = z10 ? 4 : 2;
        this.outputBufferSize = z10 ? 131072 : 65536;
        long jFfmpegInitialize = ffmpegInitialize(codecName, extraData, z10, format.f9438z, format.f9437y);
        this.nativeContext = jFfmpegInitialize;
        if (jFfmpegInitialize == 0) {
            throw new FfmpegDecoderException("Initialization failed.");
        }
        setInitialInputBufferSize(i12);
    }

    private native int ffmpegDecode(long j, ByteBuffer byteBuffer, int i10, ByteBuffer byteBuffer2, int i11);

    private native int ffmpegGetChannelCount(long j);

    private native int ffmpegGetSampleRate(long j);

    private native long ffmpegInitialize(String str, byte[] bArr, boolean z10, int i10, int i11);

    private native void ffmpegRelease(long j);

    private native long ffmpegReset(long j, byte[] bArr);

    private static byte[] getAlacExtraData(List<byte[]> list) {
        byte[] bArr = list.get(0);
        int length = bArr.length + 12;
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(length);
        byteBufferAllocate.putInt(length);
        byteBufferAllocate.putInt(1634492771);
        byteBufferAllocate.putInt(0);
        byteBufferAllocate.put(bArr, 0, bArr.length);
        return byteBufferAllocate.array();
    }

    private static byte[] getExtraData(String str, List<byte[]> list) {
        str.getClass();
        switch (str) {
            case "audio/vorbis":
                return getVorbisExtraData(list);
            case "audio/mp4a-latm":
            case "audio/opus":
                return list.get(0);
            case "audio/alac":
                return getAlacExtraData(list);
            default:
                return null;
        }
    }

    private static byte[] getVorbisExtraData(List<byte[]> list) {
        byte[] bArr = list.get(0);
        byte[] bArr2 = list.get(1);
        byte[] bArr3 = new byte[bArr.length + bArr2.length + 6];
        bArr3[0] = (byte) (bArr.length >> 8);
        bArr3[1] = (byte) (bArr.length & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        System.arraycopy(bArr, 0, bArr3, 2, bArr.length);
        bArr3[bArr.length + 2] = 0;
        bArr3[bArr.length + 3] = 0;
        bArr3[bArr.length + 4] = (byte) (bArr2.length >> 8);
        bArr3[bArr.length + 5] = (byte) (bArr2.length & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        System.arraycopy(bArr2, 0, bArr3, bArr.length + 6, bArr2.length);
        return bArr3;
    }

    @Override // f5.j
    public g createInputBuffer() {
        return new g(2, FfmpegLibrary.getInputBufferPaddingSize());
    }

    @Override // f5.j
    public k createOutputBuffer() {
        return new k(new a(this));
    }

    @Override // f5.j
    public FfmpegDecoderException createUnexpectedDecodeException(Throwable th2) {
        return new FfmpegDecoderException("Unexpected decode error", th2);
    }

    @Override // f5.j
    public FfmpegDecoderException decode(g gVar, k kVar, boolean z10) {
        if (z10) {
            long jFfmpegReset = ffmpegReset(this.nativeContext, this.extraData);
            this.nativeContext = jFfmpegReset;
            if (jFfmpegReset == 0) {
                return new FfmpegDecoderException("Error resetting (see logcat).");
            }
        }
        ByteBuffer byteBuffer = gVar.f22713c;
        int i10 = j0.f21513a;
        int iLimit = byteBuffer.limit();
        long j = gVar.f22715e;
        int i11 = this.outputBufferSize;
        kVar.f22724b = j;
        ByteBuffer byteBuffer2 = kVar.f22728e;
        if (byteBuffer2 == null || byteBuffer2.capacity() < i11) {
            kVar.f22728e = ByteBuffer.allocateDirect(i11).order(ByteOrder.nativeOrder());
        }
        kVar.f22728e.position(0);
        kVar.f22728e.limit(i11);
        ByteBuffer byteBuffer3 = kVar.f22728e;
        int iFfmpegDecode = ffmpegDecode(this.nativeContext, byteBuffer, iLimit, byteBuffer3, this.outputBufferSize);
        if (iFfmpegDecode == -2) {
            return new FfmpegDecoderException("Error decoding (see logcat).");
        }
        if (iFfmpegDecode == -1) {
            kVar.f22699a = Integer.MIN_VALUE;
            return null;
        }
        if (iFfmpegDecode == 0) {
            kVar.f22699a = Integer.MIN_VALUE;
            return null;
        }
        if (!this.hasOutputFormat) {
            this.channelCount = ffmpegGetChannelCount(this.nativeContext);
            this.sampleRate = ffmpegGetSampleRate(this.nativeContext);
            if (this.sampleRate == 0 && "alac".equals(this.codecName)) {
                this.extraData.getClass();
                x xVar = new x(this.extraData);
                xVar.A(this.extraData.length - 4);
                this.sampleRate = xVar.t();
            }
            this.hasOutputFormat = true;
        }
        byteBuffer3.position(0);
        byteBuffer3.limit(iFfmpegDecode);
        return null;
    }

    public int getChannelCount() {
        return this.channelCount;
    }

    public int getEncoding() {
        return this.encoding;
    }

    @Override // f5.d
    public String getName() {
        return "ffmpeg" + FfmpegLibrary.getVersion() + aw.ky + this.codecName;
    }

    public int getSampleRate() {
        return this.sampleRate;
    }

    @Override // f5.j, f5.d
    public void release() {
        super.release();
        ffmpegRelease(this.nativeContext);
        this.nativeContext = 0L;
    }
}
