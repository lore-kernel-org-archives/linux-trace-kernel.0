Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051885;
	b=THxKYKN3tcITRErM4O9cLBpMfJ5BdzcqAn9h4+TPitlCLhwOlCqXKdG7KNRAiOTq4KHt
	 vS2B8K0GLGst9CzhT9fkegXFqo0Yy9aZOZMpLs8G6qcgCe+jWPDJU1tkQT20szTqb6+F3
	 RogvBOg+isRT/dAt7GRB5xFJdrGdb1509rv5u+pv2BWyC/2fdopdMqipNHsvvCcZBuEjm
	 lvsx6KpH8b6gd1crCoK5lwXRQidv1fZ97k/4AeeeZedGGo3SpFHjo7ES6RakbXHXHx6Ot
	 3FCwqt6Jf3k3NiCC3OZn+K6w+W10n+DrS3NDryTjoVpx/IVT+dFaxZhFyq7/yXvb4mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jNRSU8BiDhRkwuvQ3l0f6kQvcnRhRohJUxaP79bao2I=;
	b=nMOgn8GvY+BSLdCjVqi7FDifMf7PkYuOuq1LHtXjQFDmj3/jVzl1SrKgRp6p8ruKetbP
	 kLEvGRzipmtxjLNAn63MGRzokPLaqHei4z+fwge4Ak/1d1bB5zvIatG2mwIrW54+wNVu+
	 2lijcWKYaupjZTyqfYQPosaFn4eYwprLPrbm9RBPIezK/CqdIjlSYwjB3e7QjoB6SMlW0
	 R59VfhlvW2xKY84ZiTLBp3qeOTfjJv2byU+4Wz3IhJgf0qDn7UuLQhx3Nny/iDyr0roWQ
	 HIbqrUnaWDpYA1F9z9FINAwitfAVFPCR4B/iqAwXIh47soLQtLEhOO92SY32jhgr5qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOIVXlmD;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B56606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B56606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOIVXlmD
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso4134506a12.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051884; x=1796656684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jNRSU8BiDhRkwuvQ3l0f6kQvcnRhRohJUxaP79bao2I=;
        b=xOIVXlmDtu7tKxyGCFJEdUTG29zDPRUQtnn0TxLDbQweReNS+dhVknciuA167+y9mI
         OjsrtyzTUBBherBEYLREYdILbUxh4m6UUSy7E+/8pFzPIgCtEZoeouTvKZhV6Qz2Fnbx
         /X/ncHs6iVkra6yOr+QrAwSZcjBeeEjGfrmwwxiViEL2GmqjkvYeXkzw7pUqPm3F2rES
         sz6CyKAW9bH7s1l7SmDU3LNQQaSb9xP6F73I9E0RHPxkZswov9q/FN+ieEyhzyeL5Rpa
         O0hJOM4K95DGmwPmIjHoGVv3oUFPfqlnFLzhJy2KyAbLAVYLz1xN5Q42b9yIYlq0TdW5
         o0RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051884; x=1796656684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNRSU8BiDhRkwuvQ3l0f6kQvcnRhRohJUxaP79bao2I=;
        b=bUtqfjJRvPg6ialWZtcVFRiWEYu4grtY3Mlx7O1C+hFmgMJmiwCvnwg5Dk0FWEFM+R
         5amzlCFvjeWngw+n/wgjMA090xs0pvigkFytIp88IRmDWpDF33Ke0NMm3/lHaz6Chq1a
         OLBJVdzmEAQMF/m1p1awptdATFQpgEErpgQFmIyJeuF23WwYGoXFqkPaLTuc8rX12M9p
         S9NfMRUpsyoU9PM4f+TVpYIfA5wn54/hdxEP1Z8LsO9GLywpSGDjUq05Cgs47R5vvIgL
         /7D9Hj3WaPRhhHgM8l+jA+6vRCLKSMnEolCga54AlOwjSGxU0OmS86vkNHEAywxXA1HB
         sSlA==
X-Forwarded-Encrypted: i=1; AL+hErGoNMJgt2fCpO9asHmxr6l80OjYQd0dJ5eEVUpUnCx4O884FAIrysz3Y6fFKs9NdC1UTl3/vHODhXYqLz/FbZXmwiQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0Brotl3aVhe+RJFhTNTmIF00mHtftIrQblk+b0oDUwePbL67a
	eY2pFZVRhzzjr/LxQL1Qx9AMdOmLvypI31wR+mZwGw5PFh+RRxSPm11F
X-Gm-Gg: AZFdTZdSoOGusohO5TWtUGlVOnDkSRq1AKfa3JpRy8JM24fnve0QWZQRioQFTbhkj00
	bhFGOTQNmjyFbwhreHN6M2D5hpfLG0hu0Y/DV6/G2rv+ynkcUYigkoFOw32vIglNDRQG3fyPRBn
	f/eU/wJ7FwlXlV17COYuPtukefYV25Wgqnj+Pb/cfwq0ZzPnkNthGVfUhwD4M7MQDHHqkY/pFqY
	jVBpPwZaVJyWqDOr9zHKCZj4ztlCoZP6f83UitFJzIL6luYGrfLQ9gfMfyFkyLTFMVZQBN8JpEi
	6+SbphKjrEXrWclt7WG/cMG6n9CpNhwfkwa5B+p/TKSpQs8ImHUoUbJNzVpA4T2yIKNZviwgCaE
	1iOfKXFhyhoeJRUSIxbgam9jGJtny2B9uRxQ/Nw6c57qSM8CSIXL35nklk6fHBVXCCe61Zu1KUy
	f7uCK3Odbqvi/C1LLapzxjLVqqP6bmVWiWUlSYE13U6cI6ecMHl1Q9sHXpynSWCGCAPVYlteBpB
	vRJzqgIgYqav0Fsch8TMXuZhcPIoL08C/UPUdEeyTPiIUEK7e7yw49ruwtfF74vdld9UwzxTKK5
	BZaB8JkudXO/xJRsOvMw6GOiE4k3CRI4JppwLhNv+svZ+ckA8OX6GWaGLPDzH5+m
X-Received: by 2002:a05:6a21:170f:b0:3e2:7643:3098 with SMTP id adf61e73a8af0-4014c34e75amr38237433637.67.1796051883589;
        Mon, 30 Nov 2026 07:18:03 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm17888499b3a.44.2026.11.30.07.17.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:18:03 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	kpsingh@kernel.org,
	matt@bobrowski.net,
	ihor.solodrai@linux.dev,
	emil@etsalapatis.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf] bpf: Take the RCU lock inside the raw_tp recursion guard
Date: Mon, 30 Nov 2026 15:17:50 +0000
Message-ID: <20261130151752.1529419-1-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__bpf_trace_run() takes the RCU read lock before
bpf_prog_get_recursion_context() and drops it after
bpf_prog_put_recursion_context(). With lockdep, rcu_read_unlock() hits
the lock_release tracepoint, so a raw_tp program attached there runs
again from its own unlock until the stack overflows, even when the
program is empty. lock_acquire recurses the same way.

Disable migration first, check the recursion guard, and take the RCU
read lock inside it.

Fixes: f7d327654b88 ("bpf: Have __bpf_trace_run() use rcu_read_lock_dont_migrate()")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 kernel/trace/bpf_trace.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 19e6b51bb2f0..69cc4d23ff3d 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2134,33 +2134,31 @@ void __bpf_trace_run(struct bpf_raw_tp_link *link, u64 *args)
 	struct bpf_run_ctx *old_run_ctx;
 	struct bpf_trace_run_ctx run_ctx;
 
-	if (sleepable) {
+	if (sleepable)
 		scp = rcu_read_lock_tasks_trace();
-		migrate_disable();
-	} else {
-		rcu_read_lock_dont_migrate();
-	}
+	migrate_disable();
 
 	if (unlikely(!bpf_prog_get_recursion_context(prog))) {
 		bpf_prog_inc_misses_counter(prog);
 		goto out;
 	}
 
+	if (!sleepable)
+		rcu_read_lock();
 	run_ctx.bpf_cookie = link->cookie;
 	old_run_ctx = bpf_set_run_ctx(&run_ctx.run_ctx);
 
 	(void)bpf_prog_run(prog, args);
 
 	bpf_reset_run_ctx(old_run_ctx);
+	if (!sleepable)
+		rcu_read_unlock();
 out:
 	bpf_prog_put_recursion_context(prog);
 
-	if (sleepable) {
-		migrate_enable();
+	migrate_enable();
+	if (sleepable)
 		rcu_read_unlock_tasks_trace(scp);
-	} else {
-		rcu_read_unlock_migrate();
-	}
 }
 
 #define UNPACK(...)			__VA_ARGS__
-- 
2.56.1

