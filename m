Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639588;
	b=S4BM0DuQDcUqQfWzed7HsIfXrU8DbadbNhya66VGVf8N5LSL7GNiIVXoWUQWw01SneHy
	 BYVC6C+xWYxNq6x3fS32p95IGHDa7sKKet4zv+rhD9NpL3OjxxHhUqWUbhqe8yN5dMw5F
	 Avq7+2GqBRFCE2lF0iVn6pvVt66oRLH8D+2nLsilMO+an8y+YuLqxpvNThliwMFhHexjJ
	 Z7mgpSfQ6lidOb/Yb6K7vcilEKOlRMXQIvUqdKKB4ZsesKZShnEOX3ZLroBZhSNYR+smW
	 eFcBV83s9/kHQTvNZVl/JhwC1ce9KuLbomlSHrPvgHMh52pHWxk7vvhKPZnGe2cBtBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KNV2r4hBP5pzhKCiyxlDvedBJUQFUjveUH+idWSvTbk=;
	b=O5MAGUOq0ejQDPlPWiXjlypG0YZdhRxlhDsGgTcvJe+Va/p3JYUbzMWO6fiE+KUKR0P4
	 O+XIe0noe/D5iLxVflZQ1QO5J6tA2Lyo0j11hMTKflAFHlXPC0rJgyFvmWmSfPW2l9sgy
	 Br4jQt5AmR7lw1uaVwQohj/jdzcf/+9WiMFkqJ67/hWXcsb4pMKhZObIMJYpMGKD8a763
	 rH3xaMVsZUUCa9Uc0C4vQ+ikhUiTRq95dlmxzOsdgQNxBMeBmyGrAQxXY7rbUooYvUf0M
	 D3HyOxNMqcwDWKwaA8zQo+XCLKj+CpOD5KD1HQ8YmhcD8DUmOUVAl9UURNs+3j5kZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJjwqZl;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025D7606A339
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 025D7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULJjwqZl
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2624321f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639586; x=1797244386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNV2r4hBP5pzhKCiyxlDvedBJUQFUjveUH+idWSvTbk=;
        b=ULJjwqZlrR8GheiTIkLhyY87BnwXpgsLJeJB0X7DLqWW9OJJs0knfpaKwY7NPG2A84
         /4dr2l/LfCVl0+oCId9ubrl6VTpfeXy+TDrUs/Yk1RdiZqahJ6ICjDv4uEWFc58ErqG1
         eNnwFze3QH6bm+TuUGNlY6gaHWjW7H21sxOFFmqUFm3zoGArLM71lir3rt7mjW8Kyq8o
         f2Xx7yMBSutudcTJazwhZORBc9Y2g33I1X9VqWEdrnQ/Y4s+SV9eyakWK4AIs7+IBcW/
         j5rznJ7VMhluGyX/Q8a4e3MIsudx+vWUOaT67Iv9Qu52+l0T9JOtDcdpQ06ZM6C88VhG
         ZIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639586; x=1797244386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KNV2r4hBP5pzhKCiyxlDvedBJUQFUjveUH+idWSvTbk=;
        b=ZB/nl8Qrbe8W2UUMY1ishqGaK/515EGAhDHaa5V7NXeS7Z1DVxuinNeTioKaQE6yK3
         /jJLBryVpYmX2ct0Ixm6l5DJfnM0YSrEyLNDGg7l0dRbi9otwj/eQcQcLHwbg7Kn8C71
         3/WcPLvvmT9zUBuV+rteEcsNdu07tfMwqjTU9iomnFbCFUslDVcJjDYhIl/DPGM+KW33
         CSpjPFo4gaO6EqjNbFFJKBlcnq5Kao2BJtoPH4i59aEst2GfTqrXYgO4LL/+JFUBOngg
         3S/7m710c7SHRmpLvxeI0StOk1/RC8T682L4rcdnZzlQfnRJWw2JG0VX+lxNJ99V6YNi
         GWew==
X-Forwarded-Encrypted: i=1; AL+hErH8Kf3nmOegsb7cj8Y1OA5DqTAsyxJrh7WB0vWJAlNwSEGu7Xw0CANVFR5vru01gDFQ/B8A7SiiIH65nfohp2454WU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gBN2Nm9rhIjXgEeeq5m1N1hazTqjbDvaIFXCNA4xHznTj3C8N
	lwIZC7gRp51zWFiy/lIO4vreT7dfFghchhKMmp5jWrN468LHsFZmvdgA
X-Gm-Gg: AZFdTZcTwp+YXMVcDPaozsgYWVA3Z9Tv/7XI62cOg2i4RETCW740AnvXkyvVpK/1z9x
	ILVGd9QQdLxdCvRSuyj8mE29kK3Tel7U981ob0ojOgzlZPZCTM3CTRHK57AhnFIAbrYsQJs7LWV
	kMaXSTF+lwXLxziM8W6FPc4TW4fwkPDnNtl1Aff9DXmoj48mNwql6hthxOm/A7y0/gkHlIpBfRT
	cG3ISyf+kQ5BnNJu5+6ApOGYxLf1DV0PYw+NTQmiwZT3bS6g1NjUnIUAHgCXkDFc7RU7FXSxTyJ
	n1LwyzMbBLRJIo+adInUFqo67HjZ2GuwaEXGzMes3vvRLtQ58lEVfKFUAhzT6P5kmstifcH6jTs
	LctrlJ4SnztLhRhOieE3XGbQ8khhQuKGCcVJZJJPahbdx/UehlqSg8fb+c9IeCUb8O+arwkVuMX
	/0qWt1gur0Y+dLv8I9YtlRFzCJ6JtEdGqMv0ZkHrhH+7Q7Asw7pXlK+qXXdJDuoAUlcgqrmNWqd
	qCE4G1UBnuOlB/QsnoAf/1/+sVXAOzssqSSvCOXA+Hj1tavF+kb3tLm97byre1nxdJLMXqJuYQE
	Vtr01clszDIL6oAT5G0kF9/A0+Nh8KVAQFuPVM11bQvTFw9byElyelNqFjKhzf6EkPwxVS5ylt5
	kzZVgiNzu5PfKT29o3mNh+ro3/HxFJXwwvLhxsOGsl85+FzkdJfvjg3K51Askxzcwxo0JLiWpvK
	dYHJdnx/3eBxN4BvaoSwfIs4cqyOLFJbfPuWMNh4BCzwZc+G2ZN0uCDK/ztP/qY9J14/tSQyEip
	5qazxNTuS8ClnjFVA==
X-Received: by 2002:a05:600c:310f:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bbeb6caa00mr209217735e9.2.1796639586052;
        Mon, 07 Dec 2026 02:33:06 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-1522-cbbd-1bcd-6dbe.rev.sfr.net. [2a02:8434:fda5:4201:1522:cbbd:1bcd:6dbe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm24841047f8f.44.2026.12.07.02.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:33:05 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] tools/bootconfig: Report stdout write failures
Date: Mon,  7 Dec 2026 11:32:48 +0100
Message-ID: <9ad7345e3a5a51a572dbb35b0c8c2d452e34b71c.1796639569.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796639569.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com> <cover.1796639569.git.edumucelli@gmail.com>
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

