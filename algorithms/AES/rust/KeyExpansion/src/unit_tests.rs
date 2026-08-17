#[cfg(test)]
mod tests {

    use crate::key_expansion;
    use Cipher::Word;

    #[test]
    fn key_expansion_accepts_supported_key_lengths() {
        for (k, nk) in [(128, 4), (192, 6), (256, 8)] {
            let key: Vec<Word> = vec![[0; 4]; nk];
            let expanded_key = key_expansion(k, &key);
            assert_eq!(expanded_key.len(), 15);
        }
    }

    #[cfg(debug_assertions)]
    #[test]
    #[should_panic(expected = "unsupported AES key length")]
    fn key_expansion_rejects_unsupported_key_lengths() {
        let key: [Word; 4] = [[0; 4]; 4];
        let _ = key_expansion(64, &key);
    }

    #[cfg(debug_assertions)]
    #[test]
    #[should_panic(expected = "key length does not match")]
    fn key_expansion_rejects_a_key_that_does_not_match_k() {
        let key: [Word; 4] = [[0; 4]; 4];
        let _ = key_expansion(256, &key);
    }
}
