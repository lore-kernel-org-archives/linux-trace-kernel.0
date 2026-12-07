Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659892;
	b=ZoUieQchONmpJZX+BqQYTr8WQlovX4dfVke2qUKukJS9vY1lCIAyHqX2+16WmbLj9azP
	 69kqcSL0hTNEbZLTwL0oHBWJtya9zjsYzbU2gUkH5n4yEg9ISlc75ycNyDUkzoJAn1Smi
	 slAKZ+RvtRtb7FYKdbL/wWBq5Jrj7I+L4Z+54mTE52fnVfjSCsEjiolDg9NWCLDUAKW5f
	 viGhgWt1lkqljbvKnLXQ/EGYvkq4eRQEvk/+Mvf9OrUGMVdyjaZm9ZHU9KWN8XBJ9snUE
	 T1VrYzNwgZFWNweAxKUjm7W76cXFzWs9zD0czFYg3e0mMQFrQ+37DgG0xCxGpjnSV6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659892;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=iwIu14CGXTLU3+VF62CR3IcFP2T6CmnivGaT9yG/+3Q=;
	b=I5reItVIRipMAAb9/EtEFe9muT4R+aOPJx394Br2glsZY8R2ahoxAzQYvidcD/IaeejF
	 wLx/7NzFQPn8bKSmemn6YyLPn5+/792jb6jx6xCJgImOXNNhQrUdMTGTrYBXYbCRjPczV
	 Ql1e/wai/qzogJcSeQOiMUpZ6Khy4I9McjIhieH8/ObOHm/Ylss0WDMiS/5QDYxoPmKTP
	 mR5mfJcM7/awtjSMfhqJH+Hcbxw+sCmGASlndpusDB2YoxLo4EcR0dZKuhwuR0er4ArXp
	 v1bEfms4ORZQ9OMvHto4XtKTX94sOVDxXxAkN2pEwHYjYeU0DX5IssLNfEyjs5YWALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="emmqe/mB";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="H69/4tta";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E39F60A5BD5;
	Mon,  7 Dec 2026 16:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E39F60A5BD5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=emmqe/mB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=H69/4tta
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659889;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iwIu14CGXTLU3+VF62CR3IcFP2T6CmnivGaT9yG/+3Q=;
	b=emmqe/mBzrIj10xta33K1FEpoBju4nd2h79nkAndcFVCABEmbc0afTkL8iNT3F0sic8MUK
	nLrsLaHBsaeZH5xAIV2euy4w4OkabUfR9gcHGN3ViX7WK/vBnu0w158kPTc2plMFpFb2Ts
	9rWUCgiNa1oi23mtXD3uPN4wglCsppkICRPJj03iHyMRwqbqgrLPWBBtG4ccWhVqHFIfQ1
	67s7aMZKEjgTm1cpSNd8T80jV6Hfr08j4ixYwyv+MB8Qwzui2ZMNVIULWHonu/FrMQeDki
	Ru+a1BZtRem+2NelvkaEXShDpnuy37u4OIy8SFmD800Bfa2Qoc1SCyF7WyaNIw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659889;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iwIu14CGXTLU3+VF62CR3IcFP2T6CmnivGaT9yG/+3Q=;
	b=H69/4ttaYL+End69jF6AWJdRow0qv5FeTiv+jh3VIiMQ4MRix9iKjNsz+lHBu2HdagUxOt
	BafGTTFJcaM4u7Bg==
Date: Mon, 07 Dec 2026 17:10:14 +0100
Subject: [PATCH 13/40] timekeeping: Remove the sequence counter argument
 from ktime_get_update_offsets_now()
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
Message-Id: <20261207-auxclock-nanosleep-v1-13-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
In-Reply-To: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Anna-Maria Behnsen <anna-maria@linutronix.de>, 
 Frederic Weisbecker <frederic@kernel.org>, Ingo Molnar <mingo@kernel.org>
Cc: Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=3051;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=WFVPhp2IW0EpHfFMuKTwz9IxDfbhNjWakg7eTj9hr7E=;
 b=3gLflfIicCACqNU7lk604RXvDfO9XSxXH5H5mvGXCGmZjCpqDcTl7JusjnmV8KPtPbokghpeU
 nD65H3pf0h8BWIZqppaoLOV84j6AnYxUYSC+wGB7GhV+iR8tIuyvc6U
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

As the only caller uses the sequence counter from the passed in
'struct tk_clock_offsets', the additional parameter is unnecessary.

Drop it.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/hrtimer.c     |  2 +-
 kernel/time/timekeeping.c | 15 ++++++---------
 kernel/time/timekeeping.h |  2 +-
 3 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
index c719a3567871..30f2c7d09122 100644
--- a/kernel/time/hrtimer.c
+++ b/kernel/time/hrtimer.c
@@ -684,7 +684,7 @@ static inline ktime_t hrtimer_update_base(struct hrtimer_cpu_base *base)
 {
 	lockdep_assert_held(&base->lock);
 
-	return ktime_get_update_offsets_now(&base->tk_offsets.clock_was_set_seq, &base->tk_offsets);
+	return ktime_get_update_offsets_now(&base->tk_offsets);
 }
 
 /*
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 4a0ed79f3e72..8421502cde34 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3040,19 +3040,18 @@ void do_timer(unsigned long ticks)
 
 /**
  * ktime_get_update_offsets_now - hrtimer helper
- * @cwsseq:	pointer to check and store the clock was set sequence number
  * @tko:	Pointer to a timekeeper offset struct to store the offsets
  *
- * Returns current monotonic time and updates the offsets if the
- * sequence number in @cwsseq and tk_offsets.clock_was_set_seq are
- * different.
+ * Returns current monotonic time and updates the offsets if the sequence
+ * numbers in @tko and tk_offsets differ. The latter are updated when the clock
+ * was set.
  *
  * Called from hrtimer_interrupt() or retrigger_next_event()
  */
-ktime_t ktime_get_update_offsets_now(u32 *cwsseq, struct tk_clock_offsets *tko)
+ktime_t ktime_get_update_offsets_now(struct tk_clock_offsets *tko)
 {
 	struct timekeeper *tk = &tk_core.timekeeper;
-	u32 cwsseq_orig = *cwsseq;
+	u32 cwsseq_orig = tko->clock_was_set_seq;
 	unsigned int seq;
 	ktime_t base;
 	u64 nsecs;
@@ -3064,10 +3063,8 @@ ktime_t ktime_get_update_offsets_now(u32 *cwsseq, struct tk_clock_offsets *tko)
 		nsecs = timekeeping_get_ns(&tk->tkr_mono);
 		base = ktime_add_ns(base, nsecs);
 
-		if (cwsseq_orig != tk_offsets.clock_was_set_seq) {
-			*cwsseq = tk_offsets.clock_was_set_seq;
+		if (cwsseq_orig != tk_offsets.clock_was_set_seq)
 			*tko = tk_offsets;
-		}
 
 		/* Handle leapsecond insertion adjustments */
 		if (unlikely(base >= tk->next_leap_ktime))
diff --git a/kernel/time/timekeeping.h b/kernel/time/timekeeping.h
index 7de3f5eac0df..f85053cec3f4 100644
--- a/kernel/time/timekeeping.h
+++ b/kernel/time/timekeeping.h
@@ -7,7 +7,7 @@
 /*
  * Internal interfaces for kernel/time/
  */
-extern ktime_t ktime_get_update_offsets_now(u32 *cwsseq, struct tk_clock_offsets *tko);
+extern ktime_t ktime_get_update_offsets_now(struct tk_clock_offsets *tko);
 
 bool ktime_expiry_to_cycles(enum clocksource_ids id, ktime_t expires_ns, u64 *cycles);
 

-- 
2.56.1

