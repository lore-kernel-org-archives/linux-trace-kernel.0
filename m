Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198910;
	b=z0z8TqKisjByr88bxYDuRVPP/Ufj3UAlm+idtv4TuhvLTIPbaPzO2zcoA7pgbRkU8dnT
	 Tbwfxm+xo8zGyfS+iyDq5Qkz+BVV0UUl8rjIHgO0i+7SPU8mVZgi8/3lbLlmoXOYIlM9r
	 m5qK179tvfW8herAiIsh0hv76atwxt3LXOLwv40YmPJ7dVIzpszwE2Vg7EGRC/nG0vbbt
	 kIX6990Z2EzmWIWp7AVpLTWEw0EvuPJCCuKgWLQv8Srh/Ykk35shC0ZHJnQJpHToaKJdx
	 6nQ5d0H4h/Lm5LgkwMEauhp5neFzuAsM8YT0quUgRW25ZCIcbA9bu5744pEFRL8ov8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UpQj3etI6BosVFftbCezKSSju1QpPpyDLyRXu3nBRyY=;
	b=zf2wOXvh9J8+LpS/Gvta5wtBLrsNYto57YpWRKVFa2dlNnS/5F8TqL+jgGWjnwxWph2M
	 phfx/3k0yr+RZ48a/9zXLfqy3BB3x8K3iVuWlxXXE7c8/c7OTJ4aQs8s+KR9MY0ToXWlB
	 /eGtSmrdcvVnk5cawJDsCpWdRhHEff3oHLq2mr1/ujVqZcXfYlXJ50L4YLDwOzX70SFL4
	 L5u8FPOjWJcJzUgkZyGXnxrp0WhA3EWIMSkAio/QSA/hk6yWjPvGf1qDNNXlQrifmi1ez
	 fwW7rDTm02YM/HYq1+xZWlUCY97uZk8rHa1e1sM9So4kiSCyiGmuVB+P/2j4whBL45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJnG+Nj;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D7C606A327
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D7C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYJnG+Nj
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso23548295e9.1
        for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198908; x=1797803708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UpQj3etI6BosVFftbCezKSSju1QpPpyDLyRXu3nBRyY=;
        b=FYJnG+NjO4TeigwcCTz3JDYmQigGy2sam7ek0hocuEdJ/mkyctZlgQbPQCcYUQ+yeO
         0WImRSw5LukKgLALsJkCDwVJoq7C79VE8cc4KtLUK2DFA42ZeXn9WvFqO7SHV+4CAuGp
         wEez/fPxS542lKT4WwPK3+aF5sN6mlp2DES5WygIeu1XrNSgiHBIl4yxHETeU9Oa4Jt1
         ljZJXRVD75dOJ9uKJgK/L/n4fXEPTKhApDYNjdH0ATyorH2Av+rp3KNAV7B+TRO1e2iU
         Y3Pbdblx1IiRQulpdi8RQS7a+OJRvCc1fubwMueQ+JxDbk4pUFSkL6wPCmiKo/KICfIz
         KIYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198908; x=1797803708;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpQj3etI6BosVFftbCezKSSju1QpPpyDLyRXu3nBRyY=;
        b=TAYum1zEBv72pcewiw+3NsPt6kJrGyoZ9cDJQEYb3fO25rwbp6gsHgnJjJGN4e1f+e
         s/WNPNxvxn+RNQM1AgWFQV38nNnTFmFsqiVfIdxKBC61gVC7bS4Zy65cyXWQmtSOmDrO
         F0BKUS08INrPcUAYTaS6L2Ue5RZ5ry1j00kmOSyf2qyMV7g6gRKm1ri4f0G5DmkascuD
         d1xxiznYhvOchZj5hiCvFBMqFDHoHluNchKt1lLv+X/ArUVgQriastTjlRBn2FQEF7l3
         Zs5SbQSbhMS17LqH5XWvq2j0J7CAjN7VBdNZp3yFMV+7k3mI9Of4qQ0uQEQYSBD/ostB
         Y1gw==
X-Forwarded-Encrypted: i=1; AL+hErFGugUljydqV0+OvbF+wI86wCu9gt3Me02EweeCkCoUatk56am46lwyjXt9/kkwLr2tNVouffedTv1Os9VyfUOEZNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KExbJNA/2xt8onB/VDx06WrO7ZUxPsxXBZ1DsrnUppPjfizyl
	sjBSrpxAfeSZtybD6TmM1Nt6kZ0Ami4ZrZkCP+8iB0L/yEsnug1KQcnt
X-Gm-Gg: AZFdTZf38LI3SXB+u7RPZTsgTJLGP/r9+uCUebBZBpdoy8e4R8EBydoRV7KfIALp9JJ
	+ytXE7+nSz45+PoZT7sF6QF3HsVbXNoNQGC6hJa6YBc/k+pPqELyul3C97gctQUfzdLyrJ80mPP
	PPebnTCkODUcJrSpKb1u8vpAYqS3l1vEKEU1oF4lwWTQDsM3Z6kMCg7uMxeGeJ3kdvLgAdeH34e
	SauooBYj61GriDw+xi26YK6QdGFK15m/RzBDG/uYOyhOlSaYwRPgM4CzI4q1x/jehR2RgqCmjD2
	KoY+XvL19RNS832/yeVePuA2+mkmyxDopWQ7jK2rI+VMmNYpgvmDCNwT4YEChEqjYedQ+PCVwQE
	BMddkwt+sBUsE7L3PwM5jxslsQJ0cvvIXDIU2ho2DhpoDahuQL3jclaQR/wLKSvEKAWErMOD/h6
	atEda8J751JLaZz18V4WmXpTsojc99iIKVQZ+rbEwMUtk2Bcv48w3i8ICpx5OrCeVomMj3esZnG
	mr5Xt6PJ1YLBOT0Xx184lRlpgoGm9nNEZBPy4ez3WbReotQxNiDO67oeQRReghB+LsZsycLArt0
	7xMqbH4BrcvH54IyZgd03kNpWWJUQ3Ou59L/8KBlQQsJDbpNCLYHf4ZxyoFFnNL0C5JAhukWos1
	v6v2GhRDxjE1Z5Q==
X-Received: by 2002:a05:600c:468a:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc34d92bbcmr91710075e9.32.1797198907849;
        Sun, 13 Dec 2026 13:55:07 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9166sm6143022f8f.24.2026.12.13.13.55.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:55:07 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH] tracing: Close the tracer iterator after ftrace_dump() and kdb ftdump
Date: Sun, 13 Dec 2026 21:55:05 +0000
Message-ID: <20261213215505.166179-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

trace_init_iter() calls the tracer's open() callback, but neither
ftrace_dump_one() nor kdb_ftdump() calls close(). With function_graph as
the current tracer (or irqsoff/wakeup with display-graph), each sysrq-z
or kdb ftdump leaks the fgraph_data and its per-cpu area allocated by
graph_trace_open().

Fixes: b2f974d6af9a ("tracing: Open tracer when ftrace_dump_on_oops is used")
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace.c     | 8 ++++++++
 kernel/trace/trace.h     | 2 ++
 kernel/trace/trace_kdb.c | 2 ++
 3 files changed, 12 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 8014ac23a404..b2846fc34976 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -9459,6 +9459,12 @@ void trace_init_global_iter(struct trace_iterator *iter)
 	trace_init_iter(iter, &global_trace);
 }
 
+void trace_close_iter(struct trace_iterator *iter)
+{
+	if (iter->trace && iter->trace->close)
+		iter->trace->close(iter);
+}
+
 static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_mode)
 {
 	/* use static because iter can be a bit big for the stack */
@@ -9540,6 +9546,8 @@ static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_m
 	else
 		printk(KERN_TRACE "---------------------------------\n");
 
+	trace_close_iter(&iter);
+
 	tr->trace_flags |= old_userobj;
 
 	tracer_tracing_enable(tr);
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index ff08474d6e79..7fb3ad859277 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -799,6 +799,8 @@ void *trace_find_next_entry_inc(struct trace_iterator *iter);
 
 void trace_init_global_iter(struct trace_iterator *iter);
 
+void trace_close_iter(struct trace_iterator *iter);
+
 void tracing_iter_reset(struct trace_iterator *iter, int cpu);
 
 unsigned long trace_total_entries_cpu(struct trace_array *tr, int cpu);
diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
index b30795f34079..e135a9eaca1d 100644
--- a/kernel/trace/trace_kdb.c
+++ b/kernel/trace/trace_kdb.c
@@ -130,6 +130,8 @@ static int kdb_ftdump(int argc, const char **argv)
 
 	ftrace_dump_buf(skip_entries, cpu_file);
 
+	trace_close_iter(&iter);
+
 	tracer_tracing_enable(iter.tr);
 
 	kdb_trap_printk--;
-- 
2.55.0

