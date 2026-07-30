package htb.signetry.model;

public final class ReferenceModel {

    private final byte[] bytes;
    private final String seal;

    public ReferenceModel(byte[] bytes, String seal) {
        this.bytes = bytes;
        this.seal = seal;
    }

    public byte[] bytes() {
        return bytes;
    }

    public String seal() {
        return seal;
    }
}
