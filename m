Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661631;
	b=QT530rVIIs8eZ5czCJdhAkRRpQPPFC24CdIXd2dzErtZOwJyuRaZeqqZu4ew7NNfR//k
	 WzebdkU0NvDPhBSpvLoxNnsE8m/4eHcLr5mz/9+NXxytoX/TuBMBf7Ar98HGM8iO/QMcQ
	 coba1PWQjOZPDHYvQw2lpzMHyDD4D/1ki6gnNVfR3crymllIMR65XIIfluiRAbVz3B5aE
	 tv7ZD4ERZuR8/7T+DYCs/dZdBzAE8KrOIHjxXOt2ZvY+gyvfKaJ8HMeAWAm52mqqZtaIg
	 5cz8TPU3InebanG3IeKbIPY8FOu5X8NK0aKki6PrSvCmXvgIFra5joXpbTE3LAqtqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qug7wdJ8/hELsFyuJUVLQ6nP4rKjavoDvhWnPXleBe4=;
	b=g0QzEV9+CjKC2MHoPa7/UYqOd4pzeE/wpBbSv9jyFpXsY8RScFS2BbxccpJc0RAKQRGu
	 lYOAOQjqhG/lkwdRqlqlW07J/3g1NftDLz9a0Xon0yAEveOc1y1T3itln+jLRmCKgNBc4
	 P4fNaunB6RkfqstJbMfgjQgiu2JENivmR/j9qLKcZhik9+piM2b92eR72uVl8sGLcSKEu
	 biet809hIdhf2edq9l7Nlv4trUXvqqhNvNt0kpooGw3d9E9dA8PrmO5W/NaOy8e6T+C5Y
	 dveZy43vRGQzqCkjFWd2vRvTkNFn/QehAqzInXpVS0ZfVdlDOWY75Y6jRURSfJC9lJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ACbfpTR;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C800606A32F
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C800606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ACbfpTR
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so1416677a91.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661630; x=1798266430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qug7wdJ8/hELsFyuJUVLQ6nP4rKjavoDvhWnPXleBe4=;
        b=0ACbfpTRW5XDWbW2z/gxCNRDtND1pLyU04yt2k5rD3YGw9uSlHWkZkVkjXthydE/JR
         n0+gkFKpQukZw3Li8Qo3r8Okhvar6kZEowN9GNEtW51N10X5N6RPewDoLownQQmFuWV6
         rb+QjPtQ63xI96aVj7bpH0ydJiKutkjibDay/nGXwmrKKY2BVZw3d/cYddp6LdtOqKYM
         3/rzMUu5BaIi1qUyz5apFiU/AVholdqw0yW+rMaqCT9/mPKxXNFddgPI8yvtQyWrAfsb
         SOTn0FPjI1hCkkZ5VE8VprxS5KYDHqr/V6NZk0lGNRYpfEvURP8hdb1B4lQs5cHtfJFU
         7i+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661630; x=1798266430;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qug7wdJ8/hELsFyuJUVLQ6nP4rKjavoDvhWnPXleBe4=;
        b=SkqdES4wJ7/1bfziqqvrN8ysuhW34H7KU2AyDc+YEgXkHdlflN6Qrnro1YmPUC7ejr
         GUZC0RqVgodChnLqIAXi9N+f2AY7HnulLT0eWq+eJ2qcP34Lk2iinsIJgvpML85GX7Q9
         Fb22VgTko9VpwODKGOMfq6/Hz48J6YvU2dogpGVR12nxJs4zgM5LSYqrxI5kK0POfeQ6
         LiMSjzXwcIL+lgPE0RVYJ9hk2BTvZTslapH9IXnSaVp8xhQX30BfO7uJPamCwSYpDbyO
         YHWWkcRBC4YDwlrFwJ6x1i6nuM/2ev3naC65/LjN85qK394BmDiF3dP3TT5+HluexV0n
         o8Lw==
X-Gm-Message-State: AB4q+uF4nwkm0hodccqGBD63F/2D7nrkjWO4S2hIeWLEs692N5BFERLE
	K969I/8ss+tkrw7/tb8dk0+JU3Lgs/qlC6fEec3glevFNWp/ys/Q6n6i5DYWEQBTKDU=
X-Gm-Gg: AZFdTZeiGoZOjKKmcQX4EUoUtc/Yd/pa6XUhrzE274D09G1VhtdBa0QV7T7IGmsMqaf
	TMZd++dam9zfpV8G9RHP70/+Yo47teE/0lkludec1eDaQm8JN6FeEn/1t3J9fc3VVtzLBaFd3VX
	RSB/WY0ocXEj+sdWWRCzZMdg5DF7dHO4+E7+GAdNVrvqY0zZyBnunTuYrxU7RJ+3T5zKnfOd8a+
	BidXC70P3cRKyV8bjIh7CQ1LcqZ2+qI5iY1DWGOWL/IN6VNHpV9GMLI3OF4uf18O7myQSK77NAr
	ggHtzichCd8ThfE9BEaRxqIVWGqbrRK64Wq+b806LkdNWNvwDEH6s978ZrUJEizx+ET5eSHAdxO
	TOG0mJMmxMcFzHF8jU4jPIrlfD5DPwi4J0r+DQ9Gzz+nX+DqUu8/L8bVUUXlMAJS96a7sQJk7Bz
	0/5nMvfOS6v/LdIYXSP7wS04kPBlGHbFqTZFYnD9YbEUARlLy7mklF1H6cC905KmnhwemkJ89FE
	0ncLM1JuQ/AQzX4vcgwbi/i4pov1XsZAvpHOnQ6PEXyYiVQltOUM6R2zRYU94Kx+OW9tojxwu20
	5KjEZHfMDhGlmhPPsUe5WItJLlCrQTVqnwAgfGICK4rhltSieCn0hM6kCwIjnw==
X-Received: by 2002:a17:90b:180a:b0:3b9:c166:5ca4 with SMTP id 98e67ed59e1d1-3b9c1666316mr56881a91.44.1797661629843;
        Fri, 18 Dec 2026 22:27:09 -0800 (PST)
Received: from [127.0.1.1] ([221.130.58.82])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm509965b3a.16.2026.12.18.22.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:27:09 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/3] rtla/tests: Verify instance cleanup in check()
Date: Sat, 19 Dec 2026 14:24:47 +0800
In-Reply-To: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
References: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
Message-ID: <ddc365789e5d019dd120eccfc33b1cef8d4f264e.1797661487.git.chaosheng.qu.linux@gmail.com>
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
index df98a7d8e..1cbc7b9f0 100644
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


