Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659911;
	b=oamf+Yo3LKz72lyrNP2rVGdOrR6YhdxmOr3XTwg/kVJE9acvUZ1sXvcniiF2iRKGvWOw
	 MruXTlbxm57ONdkLQX0Kf0MACrFr9ZagyVwrzoISICiux1a9pGhvNYXl6otAti8Qn5rTG
	 5rhnfpyJou4Z6UW1615qJPTNosUmbRdU1u4sgsbqCwwwwIv0b9Hx5FcIcw9aRgIF1hjpt
	 EFCrMUz526vL7Djew3RcjKZTbMKJo4b53p/KNbc9i2S0VOdb+LGwtcesWtlVAEqjEP1m+
	 RKXfQXkmCtd3dc+QGGDE7357slM+1vUdo+aZrUGBrO3rz+3Y/xsLEkr2mlFvrlhFHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659911;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=nyoYXC3ppLHJgMmIo8WxGsrgW2E0TysHvyo6Ihtem3o=;
	b=K+DbjGZg3KNX13SeD87PPBvTA9s4uFCsUMXTCmE9g4m6FhdJPQgJrhwnlcb5SRnyrT1u
	 Xv5+L4JXwIwgAUi113tvA3aBxmsNhgb1g8C1in6F42DWwHe5TdpM3Vz5bhjWHw/kQhwGw
	 e+XRqa5G2fiP97DqD/fyi4vxLiUVHzXqGsqQycN8frf14lX2GVpHS86UQqbxyv2uJ/gsM
	 NUqCVemMd7EGWMP8oT0rg7WpuKat4DBPr2kkgDGLz71MBbzYfPiJl2siHakTPdft91bYu
	 GXqMJFmoMur2+F+4YggfkwD5MEJ4/AQ0qZTkBSgs2D2FUULxwyHQIypoYjGVumu7CjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0d0avI8A;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BieEM96s;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F75606E486;
	Mon,  7 Dec 2026 16:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F75606E486
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0d0avI8A;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BieEM96s
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659909;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nyoYXC3ppLHJgMmIo8WxGsrgW2E0TysHvyo6Ihtem3o=;
	b=0d0avI8AypLCwyfisQAMfzXX+4HovUy7l1Mb7wZMkBaFrscm2bJQEmtfDOFtROFZtvQtSt
	yUYE2b3Q+g/z7KR8jMMxxJuDkVd9lYBFwEZAi0kWm59T88lvoMvpozIHVO/WGKlbMYg0Yx
	BZ17xv4wuqKx+bTpP45G4MwkAA3W/Rx3MnHAfUqonTLVgsk64/d25ynjqd0b2q/4q4tuT2
	HfbPpyMsGuQEtp3edctaxWDOdXIQGF96ywDMTaYm/LRhQMscxnKdjFFwHuusx9QRfd2ehU
	LE3Fn5ZMQx33pX+zXY7WFEqdS3kIRZftV4wElJ5NPoMaT1EfAMKw93jguKGYxQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659909;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nyoYXC3ppLHJgMmIo8WxGsrgW2E0TysHvyo6Ihtem3o=;
	b=BieEM96s8RcWUTVKoS0cxfYyj4s3AsA0x5kFO1QKGwaZtT+w1174oExQZQm/sGN3arNfpt
	vLvKz9Qc03ymQlCQ==
Date: Mon, 07 Dec 2026 17:10:37 +0100
Subject: [PATCH 36/40] timekeeping: auxclock: Implement clock_nanosleep()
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
Message-Id: <20261207-auxclock-nanosleep-v1-36-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1179;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=WaBgzNU1J4sMBMVK7G6oulsgaXpUrPIUec720nRuVtI=;
 b=89sbr/76S1pebLqtxLgjFEFALPwnaYpRCHi/CYWgXhLvdtRLAOKelceL4duTe10KoGuW8Lh8T
 0ONxh71Kz1sAxpte1fVjBo6YKy3r1xJIzcKj8zv9syOF2kTkArrgKbg
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

hrtimers for auxiliary clocks are now implemented.

Use them for the clock_nanosleep() implementation.

Disabled auxiliary clocks are reported with a ENODEV error.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timekeeping.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index d29768bf6d33..e1760df5332a 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3795,11 +3795,23 @@ static int aux_clock_adj(const clockid_t id, struct __kernel_timex *txc)
 	return ret;
 }
 
+static int aux_clock_nsleep(const clockid_t which_clock, int flags,
+			    const struct timespec64 *rqtp)
+{
+	ktime_t texp;
+
+	texp = timespec64_to_ktime(*rqtp);
+
+	return hrtimer_nanosleep(texp, flags & TIMER_ABSTIME ? HRTIMER_MODE_ABS : HRTIMER_MODE_REL,
+				 which_clock);
+}
+
 const struct k_clock clock_aux = {
 	.clock_getres		= aux_get_res,
 	.clock_get_timespec	= aux_get_timespec,
 	.clock_set		= aux_clock_set,
 	.clock_adj		= aux_clock_adj,
+	.nsleep			= aux_clock_nsleep,
 };
 
 /*

-- 
2.56.1

