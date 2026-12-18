rule Suspicious_Bash_Reverse_Shell {
    meta:
        description = "Detects common Linux Bash reverse shell syntax"
        severity = "high"
    strings:
        $s1 = "bash -i" nocase
        $s2 = "/dev/tcp/" nocase
    condition:
        all of them
}

rule Suspicious_PHP_Webshell {
    meta:
        description = "Detects obfuscated PHP webshell patterns"
        severity = "high"
    strings:
        $php = "<?php" nocase
        $eval = "eval(" nocase
        $b64 = "base64_decode(" nocase
    condition:
        $php and $eval and $b64
}

rule Suspicious_Ransomware_Note {
    meta:
        description = "Detects simulated ransomware demand note"
        severity = "high"
    strings:
        $r1 = "YOUR FILES HAVE BEEN ENCRYPTED" nocase
        $r2 = "BITCOIN" nocase
        $r3 = "DECRYPT" nocase
    condition:
        2 of them
}
