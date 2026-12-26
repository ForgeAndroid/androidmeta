import java.io.StreamTokenizer;
import java.io.StringReader;
import java.util.Arrays;

public class Bench {
    static native long run(Object input, int kind, int n);
    static final int N = 1_000_000;

    public static void main(String[] args) {
        System.load(args[0]);
        StreamTokenizer tokenizer = new StreamTokenizer(new StringReader(""));
        tokenizer.ttype = 123;
        Object[] inputs = {"androidmeta", null, tokenizer};
        String[] labels = {"String.length", "Math.abs", "StreamTokenizer.ttype"};
        long[] expected = {11L * N, (long) N * (N - 1) / 2, 123L * N};
        long[][] samples = new long[3][7];
        for (int round = -2; round < 7; round++) {
            for (int kind = 0; kind < inputs.length; kind++) {
                long start = System.nanoTime();
                long sum = run(inputs[kind], kind, N);
                long elapsed = System.nanoTime() - start;
                if (sum != expected[kind]) throw new AssertionError(labels[kind] + ": " + sum);
                if (round >= 0) samples[kind][round] = elapsed;
            }
        }
        for (int i = 0; i < samples.length; i++) {
            Arrays.sort(samples[i]);
            System.out.printf("%s %.3f ms %s%n", labels[i], samples[i][3] / 1e6, Arrays.toString(samples[i]));
        }
    }
}
