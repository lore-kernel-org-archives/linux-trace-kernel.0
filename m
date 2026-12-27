Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351058;
	b=lAadPymtqeTonntdMQ01bX/zgfJq8GjhKzdH5TkbgM4Y+GJOHV96IVbIKDU9DIgxeyNy
	 Fq8jag/KuZ9VyyaqLD690vXxt9+rW1bOnzEFCqjEARC0iMZ0etaRzJtQeBdDHitg0HGsz
	 7HTV0TgDOqAvMFIu34mBjQv7zArRUPS16o7WIV14hKRfgbHSszStlUbsRJOUosc5XCL2J
	 +NLrbhVAoZfVrYvacVnYvAs/92i5pjZj/QC2bEGhPVh+y4rw7bUta7lhlm3MU+JwF7Bk+
	 iexlZw1CuvwOJClOx039SdSWZOhEnwtBlx6LUJSQxZ1inr9+eKvbq2lZdvyFzjLRQww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oWt65dFkh+ypOVAOQGMBqCyvahZHrRuks3aA59j6vKI=;
	b=R4DMVxdD9XAe1XUi+Iy7pzISZaOqQE+fbeuhHro6cfBmrnXDSK3pZZMJ3RJnXHfhTsFL
	 lrRWUKaZ8eX7g/9NW1clVbTSOJ1PUCWjLc2RFtCP99V2wTbL+3cLF6ZEX5rCt+fCZHauy
	 0zanIBSUz5eci7ReciQfIi18T5CzYmOaG/6siDkmA5q2LFv0EqLVF17HmQXbYkkPiYsTw
	 TanLZyGpBx+JbALPLkczwjWVRYnNJKp4E9oNL7pCowg6dwby2dV6JsMZP8HiDhPGSjFMS
	 W7QXAbwKj6qeAs46WXVGk86LTHCS83nAViBIC/3UEx9LpiPaojiGl/JL9nKKTDsTwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6K9P3ZW;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527D6606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6K9P3ZW
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so2131308a91.0
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351058; x=1798955858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oWt65dFkh+ypOVAOQGMBqCyvahZHrRuks3aA59j6vKI=;
        b=Y6K9P3ZWGxDF161kHISph1226K8p6E7iuJRMkcFArvpmOq5Or6+9yen9Q98wUQ7A+m
         p57zU5FqSTU+rg3Is3asdkXJnObuZrZe1+jLnjZxgdoxMIkT6U02IaRyA++UQR659sPA
         N9cEg5YyWFNSM+X9EFxXhbefmE5YbFngJ3r8VEmpUghGVY6gzuxYkQgyJSoERuOMQAzC
         wkbWTWRoVWp3NqFPfNQTAwxqg43ZjPoaJyPmO0zRtTLi96LSf2ZWi9S7WEvjDjj4ODmJ
         oQdQZJLxtzMuT3T0VE61eHar5351DpUUw4/uH6m2HywIXl/nkRFSj7u4mStWTeWoMB0y
         D/aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351058; x=1798955858;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWt65dFkh+ypOVAOQGMBqCyvahZHrRuks3aA59j6vKI=;
        b=fQ7s6ft34pc6rf0M9y/hcwLPKOqGNkC+vdu0aCswycDPu+2aAGp/tRFezd1xXDgZRM
         7KUJGLDBV5S8Ko7JcBJe0NZyUz+KZNl30EKmPYXQh421paDCkhSqshQkqGEjg9zVAQB+
         Iz7QCVmozJdaNDj+AFhdZ88KwZmkEbIM+YliKbnZ+V6xsga7EUlZR+QhdjH1qaf8Zgpr
         VGN3s6hjd2OS3V1UqT7Vu+ZVebyZPYwyd1dwrlyfn+D54umZudw/SZH4yiY7DegIRJSf
         XXya7u/QvpZthf0Y+KzyP6Q9GoCUBa040o8fawSZwCwJRVoXXhT/t12+oB4fyqdS1Q3v
         O0Ug==
X-Gm-Message-State: AB4q+uEbSW394zEU7C3yjNAoHSHRrNqBdM05G6KYgv8jk0idwkZ39B12
	Bijk6hqGSPUkk79SyInxLLeeb3Z2ZohWUFjW+psNFvuKmamkwOzYv4rL6kYbDzBH
X-Gm-Gg: AZFdTZcElVqcnvG/mg3Z17Ti3uhx6ctLJO4HoNkUa2LOP/YZyOv71bVq761b9aJ+w1V
	4h4+NYaJrJkvEHwWSGgSMRkf7i1/OTYmHo3ZUm0x0j7bMBSIQkBnKAML8WFNmjPonVqtX05WFRQ
	+vs4CdUPbBDqVfphTeHf6+OUHkfpFck4F+12/4Et2sGWxDED8PT+qHkZHbjBnh2+iFPFx3gqOPr
	d5wbuUu7m+rh6kbH37dc9vk0O0xvfbu6tTNSS9TtcUKFvNjCj2XtWvR3BipqJr8ktO77GQTHPZQ
	jhnu2HjSScVPX5XvaOvogY3/AxZWbX6GvSnt5QojfvrgCse1UtukHYy7UtV9c+iA/hGexP6/FEJ
	M8fAcCCGZVyrGRkelASDjOVRSTvWS/L5aKZTc9XGvnxjOiV+7XRpxfzAYnANZYksNBFom0gaQnS
	OOmGZU+5gmEUsn38nxZDCk6TLFfGh/jcjDr03qy3PZ3wotInjGJ2vKtKxSD6vsAgohF4hknyzk4
	pd3330fjPZLiSrlnu951n7u8/cPkAvpgTo3LOdG/ZTMf5x1tKcJ8aFEHBnBwkJhJEeihMhlhRFO
	ZZei6xa8EPzgQJh/tGZXLtGQQqEY+AwPcVGxqGmso3lqE4sFwy71PTaG1pggkDc=
X-Received: by 2002:a17:90b:4b8f:b0:3bc:2e3c:b7e5 with SMTP id 98e67ed59e1d1-3bc2e3cb8d8mr5954948a91.10.1798351057532;
        Sat, 26 Dec 2026 21:57:37 -0800 (PST)
Received: from [127.0.1.1] ([61.173.158.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm39994237a91.16.2026.12.26.21.57.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:57:37 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/3] rtla/tests: Test cleanup on SIGINT and SIGTERM
Date: Sun, 27 Dec 2026 13:55:57 +0800
Message-ID: <5c69ed9c8a74a9af65335b9a3589f3f0d7986f6a.1798350957.git.chaosheng.qu.linux@gmail.com>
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

timeout sends SIGTERM by default, which rtla now handles through its
cleanup path.  Add tests to osnoise and timerlat that run the top tool
without a duration and let a 10 second timeout stop it: the SIGTERM case
uses timeout's default signal, the SIGINT case uses a new
set_timeout_signal() helper.

Pass --preserve-status and expect exit code 0, and check for timeout's
"sending signal" line.  Without --preserve-status, timeout reports 124
for any exit after the signal, so an rtla that failed to shut down
cleanly would still pass.  In timerlat.t the tests are inside the
BPF/tracefs loop, so both modes are covered.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/engine.sh  | 4 ++++
 tools/tracing/rtla/tests/osnoise.t  | 9 +++++++++
 tools/tracing/rtla/tests/timerlat.t | 9 +++++++++
 3 files changed, 22 insertions(+)

diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/tests/engine.sh
index 1cbc7b9f0388..688dddbf810f 100644
--- a/tools/tracing/rtla/tests/engine.sh
+++ b/tools/tracing/rtla/tests/engine.sh
@@ -179,6 +179,10 @@ set_timeout() {
 	TIMEOUT="timeout -v -k 15s $1"
 }
 
+set_timeout_signal() {
+	TIMEOUT="timeout -v --preserve-status -k 15s -s $2 $1"
+}
+
 unset_timeout() {
 	unset TIMEOUT
 }
diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index c7ac5b0a952f..56a576a672d7 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -112,4 +112,13 @@ check_top_hist "with trace output at end" \
 check_top_q_hist "action with no threshold" \
 	"osnoise TOOL -d 1s --on-threshold shell,command='echo BAD'" 0 "" "BAD"
 
+# Signal cleanup tests
+set_timeout_signal 10s TERM
+check "cleanup on SIGTERM" \
+	"osnoise top -q -c 0" 0 "sending signal TERM"
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"osnoise top -q -c 0" 0 "sending signal INT"
+set_timeout 2m
+
 test_end
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index fe53950ca58a..de352381d57d 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -166,6 +166,15 @@ else
 		"timerlat TOOL -T 2 --bpf-action $testdir/bpf/bpf_action_map.o" \
 		1 "BPF actions are not supported in tracefs-only mode"
 fi
+
+# Signal cleanup tests
+set_timeout_signal 10s TERM
+check "cleanup on SIGTERM" \
+	"timerlat top -q -c 0" 0 "sending signal TERM"
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"timerlat top -q -c 0" 0 "sending signal INT"
+set_timeout 2m
 done
 
 test_end
-- 
2.43.0


