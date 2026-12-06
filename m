Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599038;
	b=3uRFoxYx9m0bYlDojSt6GpYibFmAcj6S4KlO1UKLmg73/MRmIwWBTVzqqEW2bI91JWMa
	 7e8xY6n9SxW179E5PXukcPTWYIdfaRN56vxuElkyvvDwXmI9a2Qz1nFDwsHG/bbB3JHbt
	 1b7i+6pAsafQcnzdm5vvsskvL00FG/FECfeD4TTwxHSdYGWUzDXEl8XlTYk4al0WSoxI9
	 Ik5ZYV3tWRJfbiOTuwiXpeWdWIg5AAMpZqMxBvazw92JG1yqyKd01HeoRKv6ACR3kN1SP
	 rXq8dnwv0qWF4+ndi9Z02oWUEj8DAj8edSGzkJ3U7/AA99tDzuaLz8zWpaOTm7wbpMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KNV2r4hBP5pzhKCiyxlDvedBJUQFUjveUH+idWSvTbk=;
	b=nzL6uSt9lg+xZkZcUUTAdAmHp2Zfk8NDfMqyHTRXxzXeSH1N36k3anIekgHSg0l61piz
	 05GMWmme6spvZ4DynnhrmVYLrgUJGZZNNJzo1c8zaOq2joCcOMbiCK/12o3TsCSk09gMp
	 0h+AQYzMbwQ2TFEf4jHChFuti6rHQj7OVobegcWxUOuWX1NlHK2FB028woR+uCP0v9XwZ
	 64zJj1SUsH3O6OplPEkZZ4wRHRTxrHZAGcTHnZOMtCGV9sWii0Ntyyk/YQ2lLwWb4FZGt
	 UEKz6s3T7gHeNXCpMwpxNFxvgCuEi4iYhYoBrhPUWYL5CKiIiRFQgcov0QjimMZQDlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/LSLLD2";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703E0606A326
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703E0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/LSLLD2
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a9be758734so2199875f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796599037; x=1797203837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNV2r4hBP5pzhKCiyxlDvedBJUQFUjveUH+idWSvTbk=;
        b=y/LSLLD2SswxjBPk2kDJAFaYHW9QoJoYSamyMqkks4+A8ojS7EuXdBJcvje4lDGASy
         DyGs0CVRqns5QVNCvJC++yYgNuDl7mPQqkDSYB+s1df/rY4sqdBQu9SwHRkzxDdGDSJZ
         Rltjn7duuisCkxLjriC1oBGRlbxgTF4BNUOicOsdvAus3IDM6zhrDCmZfA+VJ3IMO6Fk
         jG5sfDyO5+Er2+Siqwe/IesUDmHbD1mTKuUM6XyEUSxvhA/s9IFYRjEiV7UAuLnAwCnn
         5M8Rxo+OHsxjBJsmgM4VaXU7/PHq8Cix7vW9bqUi8BGbS9hoEIcHs3fnXyJxfGJgxO3a
         IOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599037; x=1797203837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KNV2r4hBP5pzhKCiyxlDvedBJUQFUjveUH+idWSvTbk=;
        b=1nwxT1tCDFT85rt4l+TZO2coOw+++6M8EscJHRDFNQhy/EhMkp5uiZiuPDlT76sH6D
         PjwPEqsWtqkOiOREO/1yzeRnlBIiDFOuzv+Ka+JzOdFOOK71LO0+ROJnGknbLxHylhGV
         WoT4kboxUeWr+gfmPNZvfc+NaVehXZZJOQwr2gXbyGg6GW0iXCYf0DZ6c2mUV4gUFb5Z
         JQRLzm+V1ncb1Si/rvuDCtBrNLa8Io4eWq0n478uus++INsc+EBzwdv5R/Kx4zr79b1G
         U3kCACA0bXLJhbmTrUv8+AbnttqzXRncc1hHBw4fu6l6jvycNBVJ6sODnVpH9M2MmecS
         yPIA==
X-Forwarded-Encrypted: i=1; AL+hErG/r3202UD9yQWwygumXkqqia39W+TXHYMsDIYMq5ffj+ku/gsYmP5hZQXYTpmaTq33C5few0Y79RQSqnKXG1rhgys=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYsvULZw4EY7+u4VSZgDFjupPrNZE1jAV/CWykAh0HJ6MWiOWA
	hKQOViKbl1lcUVmu71zgdaqiyoaewZZunh6GnhQo8S3IHlLtnAyU8JqI
X-Gm-Gg: AZFdTZcPZ2HPfTp3GUQ6pDnolXHci3i3Y5adC1AazzMa9sR7lPb0CUj08mBrx1s0M2W
	8PZJgn4havI+ILgtoSJqxlg5SI3U7LJ5Yhy6iYDm7z00pk5Yri0XCmyfkKQt0w7BzFRzhCj2cxK
	zSAibPKkvyc4crh/Wd1N7qWGZOtq2SoZvgpa3KoTll/Ob9lLXfLDKcLZ7kNytZNvhfGBxgTb940
	NlZhi3BHXRwcRg2+Amam9EHFV+FjabDm76KnlNk3MaaSvyr/vhwOBY+YeKPN1oEvJiizvXW3t3G
	lnMRLHdgpAPchk/Jsp1DPcTO+T+vpFp6Xpy65KT39cKfTZPQw4KAHpNkU97FKcqlij8zlR/HG3i
	TdEYk4LaHHrWjudUcYtDrU5d/jgAeLgV3Yfhs9mChxW04u8nhFhDWe31XS+HwBZkiW6Fiv8bIBp
	P6HfC2R5ltp0Wzhm1uGCHtYKVT6dO/iX8VFI9Rbse/G5/B+UJLRQgZtUXCyKF9PUVwRupXMKS0o
	nHk/UNt42x0x90VKUmbtlMQ1kOFWQmB8PnGAwyWDNac9zZdvpn77pE+41jUxcMfIRQeKYKTn8Bl
	frKkc12hKF9yLNCBQM9kdN5qLkGFkExl2XP5D+FzhhPYqdu8yxUxdMUQqsW20URScjqPgojcGHm
	J/tCelgulZwSUhiHk/HHXgi7Y6snXfBX71gL2bM4m/3zmyrA9rNGlenK5GRXXeG3A7eNSnEo338
	nG4VgJJbEXyg4ucULL0Zb9MJbqDUk4NWpK6RL70RGffHWHhEKXtjP8G2BeB7czpgAejho/QIBSx
	ZrroZPuOCErBaOz4c7DWsad87oKePhIiT4OjJw=
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr16746261f8f.9.1796599036865;
        Sun, 06 Dec 2026 15:17:16 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm19709978f8f.25.2026.12.06.15.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:17:16 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] tools/bootconfig: Report stdout write failures
Date: Mon,  7 Dec 2026 00:17:05 +0100
Message-ID: <854a0fcabbee3a00833efbbd556fe8f2fc0cbc9f.1796599025.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796599025.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The display modes can return success even when their standard output
cannot be written. A small valid configuration sent to /dev/full shows
the same false success with compact output, -l and -C. Scripts can then
treat incomplete output as a usable result.

Flush stdout before returning success from the display path and account
for errors reported by the stream earlier. Leave successful output
unchanged. Add regressions for all three display modes.

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/main.c             | 10 ++++++++--
 tools/bootconfig/test-bootconfig.sh | 13 +++++++++++++
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index c85e58fcb6b0b7..1a0ac55ba3eaca 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -560,7 +560,7 @@ int main(int argc, char **argv)
 	char *apply = NULL;
 	bool render_cmdline = false;
 	bool delete = false, list = false;
-	int opt;
+	int opt, ret;
 
 	while ((opt = getopt(argc, argv, "hda:lC")) != -1) {
 		switch (opt) {
@@ -599,5 +599,11 @@ int main(int argc, char **argv)
 	else if (delete)
 		return delete_xbc(path);
 
-	return show_xbc(path, list, render_cmdline);
+	ret = show_xbc(path, list, render_cmdline);
+	if (!ret && (fflush(stdout) == EOF || ferror(stdout))) {
+		pr_err("Failed to write bootconfig output.\n");
+		return -EIO;
+	}
+
+	return ret;
 }
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index a93a40d11d278f..05d88b20a251fc 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -280,6 +280,19 @@ for i in samples/good-* ; do
 done
 
 
+bootconfig_to_full() {
+  "$BOOTCONF" "$@" > /dev/full
+}
+
+if [ -c /dev/full ]; then
+  echo "Report errors writing bootconfig output"
+  printf "%s\n" "kernel.bootconfig_output_test = on" > "$TEMPCONF"
+  xfail bootconfig_to_full "$TEMPCONF"
+  xfail bootconfig_to_full -l "$TEMPCONF"
+  xfail bootconfig_to_full -C "$TEMPCONF"
+fi
+
+
 echo
 echo "=== Summary ==="
 echo "# of Passed: $(expr $NO - $NG - 1)"
-- 
2.53.0

