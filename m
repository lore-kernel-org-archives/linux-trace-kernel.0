Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351045;
	b=dz/grCKO6bh8VSxTWKmWuSsa2PvkKvzDzkUAGxR0KaXt2nFeUvtYa1GffaFehWRu65G3
	 Ph++Z4XzjoCscvVtcJ0WHA4KF0vq+8CED2PuPqaDlLcSvKXRsO5mppdaZEtmdIzmjQKTf
	 ghULFj1mSSfTL3AR0g/hgp3UqL7mIwlTRqqRSFIW9wJLgNpgfyrxcoxMYoye1NFWCuW44
	 KKKr5X59WXvs9Sg3caOfZysibDXQ3SuttU+UlLR5OnWJpd/f0eIzUId4QptgHGCgkkXGm
	 0SowWB+50fmMD0eNzfPKdEOhuTVQMvpRNZkrKmZC7vgShxjmD/xpgk/Zapak+88VU4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
	b=0eQgXIBijkR59J3BlgdsKDX6LvGOQzra75p4kj7x/sVFfxSi4t9B6Qn+FqY0G23nuhSo
	 FZCsOjiAx3R6gc6TjU+eWcqT7pryZuMDoECjOu1/xPaGmb+K6gPTiRLfHQY7XeOvnyM6N
	 OSxf2txWNfp+bGeXBfDiKzEwYKAtBQUTWuk/5G3e1R4yfxsUdYhZa0W2zdyDDFCMqIZAh
	 bpmuezJV9cpQP1rMkxqy5L8vf7PcLKis0fx92z5c+Cfb2qW/SvQ6wz1oAQxh1UPfp4dBq
	 S/gQr9ALdZofr6r0lIvUpE0GnAYiGg5gHmcvqlyAH6DsRF3Lhz/2h4L/MnICG9lN65w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUGFPhqZ;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC35C606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC35C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUGFPhqZ
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso1313645a91.3
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:57:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351044; x=1798955844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
        b=CUGFPhqZuuCcRZAbjpPx8guKXtnQo5jfgUUWGY9mdpk2F3J0T8Cr9TRz1H+aeBmURu
         rF3+NccVR08iZSJY0uiKwHiQh2zBxq3VsCqL4bzZDU72FmQmOQp6r8iqfdzt8bL8+6bo
         rRYteibMt7/r67EeRfCvt5fEc6G8A+tkTZulARmZPVcPBluJB5p2u4+XK1Www5UpFDN+
         8dp4QyAVUr9NcLZWTCzVuSvTvIN608qjE6Fi2eOY7IcUwR02vcqytw8XcdUevBODziNr
         KCghyviaTkhP1/DnWxygYnVqpvYPpXgJr3jc9wUoADBoQI2867RdHX+/YGeioW4pvkyZ
         dUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351044; x=1798955844;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
        b=GtJ1BDS/FJFqhju4jG4//uq9lYlvv/bv6g2ae4mWL5XzTelUf5Yhn5YE5wPM55CTcy
         iVWA/aVzarsISSqZEp7JS/FsJt/v7+fCpu2A5/kCn9qcBZPPoX5HatwIDU7QXDcW2A+G
         LyIoLdwNKkC5vPKb6oy6Ip78JEfUGtLxdQMGMOng5Ir8WZ9AeH8fKxuZiweRWuRZLQyY
         DM1bZUKlLUiuTtpDcUtOjFcdQR5XqIA9CQr/wLvgdisKDhgtFKPd4Uftvdv8qBp/CPYF
         Prof7OPQqQJyXaWPBmF4rD6QaynLkTUO7tXpmDJUjwB6aS3Tf7BkVXhfsm+aZI7MmVvz
         xBXQ==
X-Gm-Message-State: AB4q+uFKrkDomFIrBeEy0I9NPu2n7DyfzMoS62CBsq6Ispv//OnfY2Jc
	b+NoVec10uBy0IGL27hTLDWYO/iMBxZZ46t3MinZ45S/JcJLXlmj4feQguSOGkXd
X-Gm-Gg: AZFdTZf66IMWMHm+09cDZFe5pixP2oKCi+1oY3in4gIiUWucdZy6UyS5FNLcFNMixvn
	H7LQ0Emj1mBtIGoHNwlnaklnOi9JmcANQA+pVQSvhYvJbv+c7apD4QvpPA/bmpQlW7GZ9yasxuY
	YRBQomtwB2flTtOj6SMr9DQH4kf/Ce4DKsTSZVsHQNSg3SKCGZ/NgmIXSd60eZ0FmStb3OlLhqv
	KSUdz8J+Bg4tELMACtxjESKti28DRb5mJ2/AYAN9+/iLTtbg4mr28dpRBtP37Jym5rVFmRZMpsE
	bHNNmVsR9D4SwbS56aF+MUtueF4ZQB82/34+PfMAZtA1ZkzT7/sYijnHfKI02260tjmRYk68Q52
	9J63N5l8jHDQzpqCZOSwd6cdx7aUWT0rexsLm1V1FnknR+OW/mnqpsh9UojIy++7tOo4Dcz36gm
	8NyaqsAtunbkO6E/He0YmOW2iSwXrBU/MjES1nrB2n8N694maKUr2elSBQ7zHxZ6MY6gkNai8O9
	PJhSooB8wYDPgHS0mwnQ8HBL+KnynfZOKwmV9J9dJJkEkdGux7S4GV8ugLSNj2A8Y7Gnu+Hg0XP
	PktThbafC/8fgVCwkvlTjQVK0CYLnIBz4WiwTjXrO4Ws5D3oYtsuRrzRWddOcVc=
X-Received: by 2002:a17:90b:1a8b:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3bbbb6b947emr13347475a91.42.1798351044146;
        Sat, 26 Dec 2026 21:57:24 -0800 (PST)
Received: from [127.0.1.1] ([61.173.158.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm35883287a91.5.2026.12.26.21.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:57:23 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] rtla/tests: Verify instance cleanup in check()
Date: Sun, 27 Dec 2026 13:55:57 +0800
Message-ID: <a27bae8b95a6eef42644ebf1a78bcb21f72795b6.1798350957.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

rtla removes the tracefs instance it creates when it exits, but the
runtime tests only check the exit code and output.  A leaked instance
can then be removed by reset_osnoise() before the next test, so it goes
unnoticed.

After each check(), look for the instances rtla can create and fail the
test if any of them is still present.  Also remove all of them in
reset_osnoise(), including osnoise_trace and timerlat_aa used for trace
output and auto-analysis, so an instance left by an earlier run does not
make every following test fail.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/engine.sh | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/tests/engine.sh
index df98a7d8ec3a..1cbc7b9f0388 100644
--- a/tools/tracing/rtla/tests/engine.sh
+++ b/tools/tracing/rtla/tests/engine.sh
@@ -1,5 +1,8 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
+# Tracefs instances created by rtla.
+RTLA_INSTANCES="osnoise_top osnoise_hist osnoise_trace timerlat_top timerlat_hist timerlat_aa"
+
 test_begin() {
 	# Count tests to allow the test harness to double-check if all were
 	# included correctly.
@@ -25,7 +28,7 @@ reset_osnoise() {
 	# Remove dangling instances created by previous rtla run
 	echo 0 > tracing_thresh
 	cd instances
-	for i in osnoise_top osnoise_hist timerlat_top timerlat_hist
+	for i in $RTLA_INSTANCES
 	do
 		[ ! -d "$i" ] && continue
 		rmdir "$i"
@@ -71,6 +74,16 @@ check() {
 		failbuf=''
 		fail=0
 
+		# rtla removes its instances when it exits. Make sure none were
+		# left behind, including on error and signal paths.
+		for i in $RTLA_INSTANCES
+		do
+			[ -d "/sys/kernel/tracing/instances/$i" ] || continue
+			fail=1
+			failbuf+=$(printf "# Tracefs instance %s was not removed" "$i")
+			failbuf+=$'\n'
+		done
+
 		# Test if the results matches if requested
 		if [ -n "$expected_output" ] && ! grep -qE "$expected_output" <<< "$result"
 		then
-- 
2.43.0


