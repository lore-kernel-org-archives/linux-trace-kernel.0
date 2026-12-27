Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352313;
	b=O5PqkFQoCVEk4mUdLSKJoMOALq4tUTev3+llVnQzvmT4gHlw8dKqYADdp2iYhaw/SyIK
	 g0AbhnF+J9aYE2GM6+tPfoF/liv1gho7zPOoWmBeN5aYHRssM+wiz+Uvj6vINPqkTUDk2
	 ABgYAYBYMJ7Z9AcSoqNSnfVQZIXn9A1FofKN7GzD1wq6TP6YXokMVwq4hFmtoZLZbvQMO
	 wox4h1UXaJMRNmvB93+ILcSmPr5NrJpPmB6HB+oLS5uYK+uEMlFZztsRXWYIogSmeRwuk
	 aTuIOdz+3lN3tafPlunv8CoBBq3GHaKuZ2649XWXj6roElORlpFB0GDZvW4aWJ5X80Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
	b=MQUbRneiO+7qi47EArwcGcCOcUbLs0t5jxqDisP0qUDQ07hl+dqS6meJjlFaocpVfosb
	 wgNcMcQopi+pcj5IzDX75LHeDsuAdxEp4TY7M/db4NRg6nm/2OjlNAhVZk6dkQJ4GV4sC
	 LhWgG3M+OV73khmlaXmUKaRDB9OwfefHHUoEgAIO8XOLIYnP16FUX6JFGpKXWyxiWQ1BI
	 q1GtzM8B2YHxm/jjBVBkKzZp2OTxPm49VRWeJj25cbJbG1WCY6drtwdYjmYhK1NZIFvHZ
	 RxkluSsF3dsoGaC0zJJhQ+NMLM21yKpGQPbYgd5qgI610FzwIAedJEhj0ngWx+3N84g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T1tE0/Vm";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC96606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1tE0/Vm
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b877050391so2267869a91.0
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352312; x=1798957112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
        b=T1tE0/VmxUCFajS3hj8VzTgbudbUi3CPxwSvzT26Ie1xP0Mh0hON47LEQ6X3OuSWud
         WZEcv7UYhfBTr0xWbMIteLw/KnTLEJQc/Y7XwIP44fH2+nrXmhA2cxSuQgqXnSbXAlYc
         ocLkGGG4hfGnmJnqOQ6i9euLZfCdIIObHPgnLIbiGOm5UmKZJ/PnidrXEEhxbCHBRpsO
         dHq5f+dFOF6k8Fv9NuFsGwkonCaAx6FLSs0gXBAd3br6U5MuVj9DDkTUzSSC09bUiF9V
         yYyZGCpVemkkYRGxNTZo3nHAabJe09rcdBT8OVrW2ZWKoMvMonLGOIrldUR/Vu50pqU0
         jTPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352312; x=1798957112;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IUnu4egxQnfWG0jsjCu5jCn96F4wUKI687kHuIMk0w=;
        b=b6wz2aU9dhVwcZlOPip/UDQ11ilGMfkX9jAth5gqD7xTIOYb0NQTS4bg7Nm7vqeoZa
         UiMOvq8vFGkAe2tkdsrNDyviwMTqbsD3WLL8zqaT5ox9kAc3VqJjBL0TT8IrXFoU2Bzc
         x9vKgvQqNiAfe+vj+pf554XeAE+x+tyVqxpxR2Uwkon3m/+RwBRioMrfbIHtgHozoI4r
         UWRE2MmpnPMw09evl7gFbgNatf5yJ0YUvd40fWNRaNzRf2H4VrdsM5G0eQ3Dw9+O7rbZ
         CMpovz8jbPc/IqV4hDXSpsleJLP0PPSlH0it2v18IgghryS/cbBkpLVGEvAKxmakMfq6
         i5LA==
X-Gm-Message-State: AB4q+uErAXphcKyiHlxZVql3oMh11OFiLGWLpMyRDVWurOMVdKXnm5wA
	+flGVkextA9ZDzP8MfYSBH4ogA+XiOF/MbUGnBEPi8530zjjJwl9ckHFA83+qrl7
X-Gm-Gg: AZFdTZdq89RN9nRlWQ/DrkFe3/HvI7nzU7wSH878kRa+h0QV46Ln7WrkSOhCPrarIcG
	/rGUHMAC4DPyuO8swVJxWpe8bLorey2fLn7jZCpaAjIcLqVM6Ih0cge5ByJxUmPRKzyYNDDeUYu
	BD3kQnfqLSNPFFmARcn7+s5n2KvxiLt75xpnPsJUZeCcCe5ilxJrsNrBHQNAhjFgPWrOwVhEsji
	mNLV8pWrwDxEazdi+sijvlm4qv6TIM4zCdD1YlEwyBBBsUvQDwJDm2OGQIfb0/HAUu+4CDomdZu
	bvjwcs4Re8MAYKlFbKR4qXK58l7xamuN9k6wEimdCgaA9l8pNHAK5M4XpFQkSXlSb2accEdKQyG
	A4m2GJtvL7cIXR79p/YnKWP+P/gLtGKQsXyxfkaPqpbGwCu+FdIn5ZeIWnq5q805PXHu42/gCZO
	87uAOEf4/VnuCAi7N4yluLwmW31TlNIXtmvXPTM1Y2TbNOdrlSbG6qV5I8BFuAiQODfEdyf2xpG
	hRBhqi3dExV7kp7jls1+CQlH80GZOvdKGPfA3/1tflKdJpdQNbZUn0pT9ANCisq3XQMB5juh7IT
	a1sMP8/SIprp2+/6ODUOwI7QsvMwliDRu86al+yfjisdkGobuwQXmdLgIzMLwLI=
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id 98e67ed59e1d1-3bbbb7cc8f8mr9471962a91.34.1798352312126;
        Sat, 26 Dec 2026 22:18:32 -0800 (PST)
Received: from [127.0.1.1] ([180.154.13.193])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm39647385a91.12.2026.12.26.22.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:18:31 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/3] rtla/tests: Verify instance cleanup in check()
Date: Sun, 27 Dec 2026 14:18:00 +0800
Message-ID: <a27bae8b95a6eef42644ebf1a78bcb21f72795b6.1798352280.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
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


