Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316753;
	b=bdLCYiIgtGiNPhv0kGIwjZCYNgShXsrpiYiq91ES5yfnJ2NUYCoZfbt5JyoBVJRbRB/6
	 qcpysb+AFleXrTkyBmlF6ra4ZEQ5IC3pgVAkldGsf3UmMyeLhJiKnS/dEs2bZZfsWCZq8
	 19fk5Nb6EqS5TSHgdyZReEK5DuK6C8HR9Avj8htHVeakGu8UDXG2y8Wz83C65wPcGLD2f
	 zfdTkHI1XMys5P76oZ+Qh+zGv9+1YjmvH9ICSpiE2FUuItJPb7MGPSNWGx7KfzaZtKNfv
	 gsQv4ld89KFFvaJiBGba+LlqHrs/X3Htj78B0JJ2U/Tmph0ZHyNxMKbjqPEmN7BT37Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316753;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CFUAMxM8O2o3A3vgy18+XjriLlQgR5Y7es3BDTdknQc=;
	b=gfoUJAyX2FpXDrACov3Z8vTYqmPH6Lwz8vr+PXb4jqBlISL50L/2+PH79AdOWI571lEk
	 G9Y3fExLgkiOJQ545AerxPEZtAxjqjenbQRHYzt56jwU2uHDiBlncqESYkPPVivoQpcWn
	 PT4IkNXzi/llen8jufm7knOdzJYNzd+BselbrreemJqaA5AcLTfSQf5TUL8ofvxUVvKkQ
	 Fa8bo62T3xsLVGqIm1cNnbGTK03dt13Tw4MZ0uRLr+ieG1CuBuNZOwmSowz+/VDqKB2G7
	 CG4Ws93RmRhUTMzSwv7KltGmULA7Y3K7UgTDs9TsDwlTJ6XLisQtN0/zh5Rj2+PH3bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PUn8BHxJ;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IQprKMTy;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81202606A333
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81202606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=PUn8BHxJ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IQprKMTy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316750;
	bh=7XD0G3j6gQYKxCgckzkuk9PIHIV4YJ4vq0Z4bO1oYBU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=PUn8BHxJhksmdxuvyLN/iLUuVerzxhOuUd/t1eOSWIZGpZcc6kkUUXfXIYKYTl3Gq
	 bOCMw3XjY23dxuGRdPS20faCv4sAVdj7WASUsTJDy3id6Xoko0XYQBX0Y//SMAx3Ks
	 s9FArY/9+uUadniQC7XJUsKI7xy9hg8Cdt7Soh2Dg/EuX7D5e9JTopLCAIiaE/AT9Z
	 ke1LNKK9M8e/OQz29E9Wkjt1uzJc/Q8p7xyQm7g4Zj0VxFTuPtcO5gagMaYvT2y1cS
	 5iSvb+ZvIELs7IeHNDZ0cd1RiSWrr/k7Jl5zuBRELxvTT1QTJUTw2Iml+15G7UDdAQ
	 SF8oeh+oCkhoQ==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id bo7owd-5Q2eul7z2l5oBMg
  for <linux-trace-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:52:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316750; bh=7XD0G3j6gQYKxCgckzkuk9PIHIV4YJ4vq0Z4bO1oYBU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=IQprKMTymSa2RHC2x3JJu7tJKhgdNiii+gGpFgXX+orcDKxTriNNvFqVzQ8EZE9lu
	 4/JC9ouob5Brkul9louFtYTCxkXXBLopOjdCLVK/CYV1JyLdAAi3NKaw34jWhRqs4p
	 Z8qwAfL2iYfp3Unj996zywH8HW4E6I1SUfvKPJ5QAX8od0ng6y5bysHz3LeNRa7zXi
	 t7wBDf6qz1pgbpGB6oFtm8OlF9TSbEiWXk52CgylcdS8d8EohpoBsI8WtuOMGW1/Z3
	 AcgfAXMPO42mmZbP7+wUbOnHdhVSDlbYRzhfAf9yCrwJzOoed9HcpFi2S+J51EPe38
	 81a2oH/sfQ3wg==
X-Session-ID: o7Xz3AxPRoW5ZaGI8sADvg
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZK/KoMlFqJZ+HmmFxKd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id o7Xz3AxPRoW5ZaGI8sADvg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:52:30 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: avoid overflow when parsing histogram map size
Date: Fri,  4 Dec 2026 01:52:29 +0900
Message-ID: <179620737571.2194197.4195351027285431589@skku.edu>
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

parse_map_size() rounds the requested size up to a power of two before
checking the supported bit range. A size above the largest representable
power of two makes roundup_pow_of_two() shift by the word size.

Use order_base_2(), which computes the required order without constructing
the power-of-two value. The existing range check then rejects the request.

Fixes: 7ef224d1d0e3 ("tracing: Add 'hist' event trigger command")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer mounts tracefs and requests ULONG_MAX as a histogram map
size. Access to tracefs requires root in the initial namespace.

The decoded trace is:

  UBSAN: shift-out-of-bounds in include/linux/log2.h:57:13
  shift exponent 64 is too large for 64-bit type 'long unsigned int'
  event_hist_trigger_parse.cold (include/linux/log2.h:57
                                 kernel/trace/trace_events_hist.c:1438
                                 kernel/trace/trace_events_hist.c:6929)
  trigger_process_regex (kernel/trace/trace_events_trigger.c:388)
  event_trigger_write (kernel/trace/trace_events_trigger.c:418)
  vfs_write (fs/read_write.c:665)

The patch was tested on v7.4-rc5, rebased onto tracing commit
175e5f3eddc6 ("tracing: Use test_bit() in event_enable_count_probe()"),
and built there.

 kernel/trace/trace_events_hist.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..4ab3baa602ad 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -1435,7 +1435,7 @@ static int parse_map_size(char *str)
 		goto out;
 	}
 
-	map_bits = ilog2(roundup_pow_of_two(size));
+	map_bits = order_base_2(size);
 	if (map_bits < TRACING_MAP_BITS_MIN ||
 	    map_bits > TRACING_MAP_BITS_MAX)
 		ret = -EINVAL;
-- 
2.43.0

