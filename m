Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659888;
	b=xwAeaMmBr3Mx26VceAa0HfataxcEjVWtgXfSryLPHV+hcznbI2+SJEGYPCqH+/MmJQ9P
	 6YWQvWFkn3MU51lUkneaFWis5/kNCOHfB56pk2v46G68NaSTy9J3M6RfeTSzZ8iQWqfjH
	 WYQo3x2Mb5/FAdyKmEN3LmHF/b5PQhfEviAuDXxnQ9OFCtRbwdlNDtWQURu2Vx/NjufxL
	 pyIED0pzL1VjBDV0Iw3GzHrv0+OnSTPJ3ZKdJdTR+yOiEPr8RwBWtFmkdVvWf3KjIpE8e
	 uQFCY+FCOowEKLymiYjIh94IoH9XQoWGaQGlEIGVbzTY+lOrxOWC4j9BU7keED8t82g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659888;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=gSjd1Z5oyTg741e3srsTBE02UzfMRbeKuKjPXi+h21w=;
	b=HzRprvV68w0wdbzvxJslLIZJt07DRXJ73Sll3DubrhqL0TlW3ULQP7ovhAIuVL5KNr91
	 Cfx6Z5kGsDVIScXfJ6N2cxy/uOfdYyuftXHh1afyGZTaXeO8nRTYtHCnyubvWOj3Z15Wu
	 wZvS2boAKNwJilqKuSDUEhAF6oiI6YTIGXuoPSSC/L3sygeBeXhYOW67Hs+3EVhuFQRfo
	 T0ruNZ/xM0nk9ZfqBIQ03pLTBMVJdfkJlR/66xrzY2nH+c4tKpzvnnEhhnmv0hd6f+OJY
	 TMkE0Hw80MSmqsbOz/odJirIFfpNoB3fRtEJbsI3W46qh3S0UZY8KBNbsdIX8+naOjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wsXIOksU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S8UC6kIF;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB7460A381A;
	Mon,  7 Dec 2026 16:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB7460A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wsXIOksU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S8UC6kIF
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gSjd1Z5oyTg741e3srsTBE02UzfMRbeKuKjPXi+h21w=;
	b=wsXIOksUulDsxF2dePPgrcfxnOPCGoPc88gemcGDEE6V/iHahb0pjNuv3a6xNHajnLkS9Y
	NRdng5cviVas2XhUQnrQCEmk/mYoOKCQ/RpAY/LsOIbz+lJuy+i34jv5T5QVZfoCUYNOhg
	i8CkzwU8QyEntuLvJL0MdHlwcpDk3tLPJoEaWYAlX+eyuVYyAGwj4sogabgP7oyp6wpTIL
	UZjVY86jj9o51zQpmXCf0slwJynlvqFL3XJohuVUie/buiW4WqMnnwA0bCr5gq2QYXasKP
	zKoGeHMh8mNEudmNaaZLCj9b30SrC09ZM3D9bO39CpofzMaRkl671IkwvLKlow==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gSjd1Z5oyTg741e3srsTBE02UzfMRbeKuKjPXi+h21w=;
	b=S8UC6kIF21pVbeA176OAADMw91xQUv+kuHYbrjqk6xigg4TK6EQRxa5anzqzN938dAYlIy
	UrC6vhFb260oaoAg==
Date: Mon, 07 Dec 2026 17:10:11 +0100
Subject: [PATCH 10/40] timekeeping: Maintain clock offsets for hrtimers in
 a static structure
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
Message-Id: <20261207-auxclock-nanosleep-v1-10-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1862;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=KxIdgEagCER0g5Fqd0W/6KHpgcf4JLfppmyV4TM9IsY=;
 b=MK3+QF2G8nZ9IecTuIwfo7XMG6pcZmOaNagSmZ8BrYi/7ORDzEtcsZDXE5EiqubJi4jc6EqGT
 qv7Uvtc5NEuDu7N0QgcJKmJXFSCC+stnCYqKE7o51S9Vrw3+JqUg51z
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The implementation of hrtimers for auxiliary clocks will require the
simultaneous readout of the offsets of all clocks. This would require
the access of multiple timekeepers.
To avoid this, store the offsets in a new global structure.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timekeeping.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 18948425d1ff..22e2f7034f05 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -61,6 +61,9 @@ static struct tk_data timekeeper_data[TIMEKEEPERS_MAX];
 #define tk_core		(timekeeper_data[TIMEKEEPER_CORE])
 static __cacheline_aligned DEFINE_RAW_SPINLOCK(tk_core_lock);
 
+/* The timekeeper offsets for hrtimer consumption, protected by tk_core.seq */
+static __cacheline_aligned struct tk_clock_offsets tk_offsets;
+
 #ifdef CONFIG_POSIX_AUX_CLOCKS
 static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
 {
@@ -876,6 +879,10 @@ static void timekeeping_update_from_shadow(struct tk_data *tkd, unsigned int act
 
 		update_fast_timekeeper(&tk->tkr_mono, &tk_fast_mono);
 		update_fast_timekeeper(&tk->tkr_raw,  &tk_fast_raw);
+
+		tk_offsets.offs_real = tk->offs_real;
+		tk_offsets.offs_boot = tk->offs_boot;
+		tk_offsets.offs_tai = tk->offs_tai;
 	} else {
 		vdso_time_update_aux(tk);
 	}
@@ -3059,9 +3066,7 @@ ktime_t ktime_get_update_offsets_now(u32 *cwsseq, struct tk_clock_offsets *tko)
 
 		if (cwsseq_orig != tk->clock_was_set_seq) {
 			*cwsseq = tk->clock_was_set_seq;
-			tko->offs_real = tk->offs_real;
-			tko->offs_boot = tk->offs_boot;
-			tko->offs_tai = tk->offs_tai;
+			*tko = tk_offsets;
 		}
 
 		/* Handle leapsecond insertion adjustments */

-- 
2.56.1

