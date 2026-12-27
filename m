Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352324;
	b=z8uv3pd7YcopFCLqFryxytq37CKB56828IGjg7hFYSBNQEDIskOVcu3w7dIUlu0TZiSM
	 Jn+XsDQi/tsLv8X+rXHL0vWziEnKSBGRj3QePZxzvYj/dWLjEj98p/GQk1YzcEz8QtnRF
	 r50i9+VhSakLHd2SX8fbV/3wQeucA4MsfjLqQHzmg4ZDlTWa+R7KfG38hSHbCyXqFLxSr
	 aPH4BrAlyXvjy1sdFYBrFi02nnjr/EmVvenMJh0QjmTSuvb+VH9nhgGtBV3gM6aViXgHo
	 nHQ3ubqrchHRXVskY8Mw3tuH+JmUvNPedG4o6pyODQ4GLrIUF62SrGdU3RmPfkB6qfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P5qvJquk115JlMN6xOKppA1U06mOqtDRhpa75unagWU=;
	b=BeWu/O+AJkyBVs0r4nme36hOwaa5bfs9hbKD1rbJ64C4x950L9MtKKjck3BwtSWNBj+z
	 3nESBYiLEFJu2L+19NpIYuCDK9m7Jq+LFTVYKehjgDT4IUwReMYi7sZh8hIhFXmqV8Akm
	 vyfVXdeK9v5ZPUwFahj86PTG+5fgvFzIkqeUFQnGpfaKAq2rjDYFKOtqTsS3ofAXAXWDZ
	 jQBnahAIktTbgBd7+kZyjIUeU1FloqtgfJxOKjGnwhYBXJKghs5YS42rrUHPXRPCZwgnS
	 r60TDzVoL1XCjLI3mn9EMK6MsYSBQvXLAwVRF9w2UVWJG5dJ0WzsTuaojOnVOJzZjXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ3Bofbp;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8058A606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8058A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ3Bofbp
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso9234275ad.0
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352324; x=1798957124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P5qvJquk115JlMN6xOKppA1U06mOqtDRhpa75unagWU=;
        b=vQ3Bofbp5q4DrPlP3qjXF1dPeb0q6fi4gNiuwDCZ/kt1GY7kkV/Hbk1Pzo770xcvt1
         DPtJ/g2tWhmiWSpTWamrz+KVurBUuUYl5rRsV4Cg9MRhwQhE8LyuCcmlZphoC1Yy/zfr
         1FIqpQMa6PA4pMxHDJsUPxQfHPKOHs5MCf4hymXeQX741T5ymTX/fGJHciS3YBzujTV4
         JvIemeBczMIc/HM/h9zTOc+N6rMgi0mVzqcceH5+ZlKhhsBhYWka5G9mR9Qh5bP/dhkb
         6Qdgno7JX/uoFqB+Ia1ABLlL37Mmt8AVe69GGdW/7+t+4jSxycLTezja/qsUP/4UOrs9
         xfUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352324; x=1798957124;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5qvJquk115JlMN6xOKppA1U06mOqtDRhpa75unagWU=;
        b=yS0eQ0CWtGd3l8JXKWSEcgz426xiMcSTOoxgxtesdCEpe/gO/rYSboj6ojNsQ005s0
         QDeZbs7/+X9t3dXKHONEk/7HBZAFpxv8fzp2UoT6Iq6h40M8PvagF0TuXuO5t06duNoa
         +WVQhIgzjFCjlMyeIa0DEUQlp2nosTGQT/cRgvYd8qmFyIM4zBVhyrkBUHhRrhndgJbn
         LnyXx22OqTow4d9JsjFtJD5eWtmhtTSd/g5qbioK2Qs1FzDto1xd7S58J6InIVX0oYX5
         TMUIsor5WB3RzEvSFD6LXJL4hqmTgAEstqpLiXDho5sIZ+IQrhiNEqwLalxiEihAUlRy
         YHLA==
X-Gm-Message-State: AB4q+uFq242TQLfiZ27X67aMcLPxi/zfiwWNhscpzD8F34xjMykIz0wa
	6i3LWc/fIsj4/7BsWYpKefsHqUNDfF/azx0CxhrDBCakqPGqCYUhaV4WfHyCup9d
X-Gm-Gg: AZFdTZcSXXFkLZ6nV+3saTCnUlhtA1mIk+cG6Gv8jzxaK0OgnTjtjO8gDOK+iAKnVt2
	WEveIQfp0OQNOfYZB0mld/UhQdYDiY4O/2BPBNxQratNiuOwvsNwxieIctRwxRDYwCpYRA5maPM
	5FTjqQSMR4pPxVh5p2dU9n6CF/bg4PwYK+EPpKNHi6OGCG5Ci/9DJAp6H+uoqVxZkG3AVD1k/xw
	3sI781Sd+HVJ9tyC1aN/ys2zUXqSiSEiYlNE833K/u+waRUQCFmUATuh7BU1NiJtESs+3AwjAiA
	DeMtgZQ8UwlnpsbHPAXjFNMMaEEYFZiT6csemb40bDqfylFqSMzlFt8czAN04bu4tuVYp3z/Olp
	ba9PAmOVqlsYXy6QV1efVFuDkRJExyyntaB4p/6j+4CwqKyix8DKEu3v5S2krnbjiKaGLAzbjXB
	q12Ksulq4ZCaoBZzFTm06PfQ5fv63Tee8VKRorOlahOZiElBkp93S6uyolOsyVpBw7mVVNaxuUj
	KJL8QP6w5vRXL7w5v8XzzNzaP12bzTX29CnPA5ONtnEMyDmKZ8d94mbinTky1CKILmMBBjPLc6c
	XECFXjXXQPnFfaKrzKTYmcmwf+nX+fI9HKbE9S+BPPNjbx5RP4WztcGLub5semI=
X-Received: by 2002:a17:902:fc85:b0:2f7:26e7:d303 with SMTP id d9443c01a7336-2f7722fe83emr154827565ad.30.1798352323795;
        Sat, 26 Dec 2026 22:18:43 -0800 (PST)
Received: from [127.0.1.1] ([180.154.13.193])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm158623775ad.60.2026.12.26.22.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:18:43 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] rtla/tests: Test cleanup on SIGINT and SIGTERM
Date: Sun, 27 Dec 2026 14:18:00 +0800
Message-ID: <3cc5e70cc579e66211712c264dd51c154c1b1bfc.1798352280.git.chaosheng.qu.linux@gmail.com>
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

timeout sends SIGTERM by default, which rtla now handles through its
cleanup path.  Add tests to osnoise and timerlat that run the top tool
without a duration and let a 10 second timeout stop it.  Both the SIGTERM
and SIGINT cases use set_timeout_signal(), which passes the signal to
timeout.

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


