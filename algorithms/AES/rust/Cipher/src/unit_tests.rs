#[cfg(test)]
mod tests {

    use crate::{assert_supported_key_length, cipher, inv_cipher, is_supported_key_length, Block};

    #[test]
    fn key_lengths_outside_the_standard_are_unsupported() {
        assert!(is_supported_key_length(128));
        assert!(is_supported_key_length(192));
        assert!(is_supported_key_length(256));
        assert!(!is_supported_key_length(0));
        assert!(!is_supported_key_length(64));
        assert!(!is_supported_key_length(512));
    }

    #[test]
    #[should_panic(expected = "unsupported AES key length")]
    fn unsupported_key_lengths_are_rejected() {
        assert_supported_key_length(64);
    }

    #[cfg(debug_assertions)]
    #[test]
    #[should_panic(expected = "round keys")]
    fn cipher_rejects_the_wrong_number_of_round_keys() {
        let ks: [Block; 12] = [[0; 16]; 12];
        let _ = cipher(&ks, [0; 16]);
    }

    #[cfg(debug_assertions)]
    #[test]
    #[should_panic(expected = "round keys")]
    fn inv_cipher_rejects_the_wrong_number_of_round_keys() {
        let ks: [Block; 12] = [[0; 16]; 12];
        let _ = inv_cipher(&ks, [0; 16]);
    }
}
