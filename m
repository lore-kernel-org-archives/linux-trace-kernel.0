Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659885;
	b=ipAwfTXBO3AhkCbbWv8/I8d222NRmqtBPkML2AeHK5GRHLNKm01UJJX3JlGZPISEELvd
	 2qptoFi0PcyX/rZjD5s1Hf6Fphxf7PMI43JLmVi9MHVgGDiHfxoaqSKo+GOx92NVqAZdB
	 3yfKn0H9MiR3AEhhpQzHrsf9Ch8oDqrA4onQ+F8tTl/n5WbL2Lrpc7JklVr1P5UE0iWmS
	 gNJmEiHb24/PGYRe3pVFBV3/rxo0xymOCKPRvo1PEApzXH0sZ9jdIjBJ41WBYdI06iyOd
	 C8wZZe/2Z5mxKsOtsChisPL2Xe8Myslz+/+ul7Z3kDnbcFX77kAphrUqBu867KOWiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659885;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=Gwl6HPjvTGet4CbyxL+8B/Lt3n80ElUVWgQGMHRlHuM=;
	b=2vQlcnNZ8PtFAJfMUvP3kw0B0GAOLVTjwtZP+TgdlT8l4RhYU/AGN2DMwsZBHCbWfKwO
	 0nteaBU5YNH+XuMOdQt5aQEhcjviAaIOyYg0VfYWyvFjquh5lp6WSSRrGYOo2x/WmKDhJ
	 ln6h1Dx+7Imf7ivCav1q/A0kVxqDChyu+pEdXz9P2CJ2s+kUFgqhlWQthxzhk5/ochZSK
	 tiQ7Xpa8JTKHhdQvHPsWDisGNnWtjL9fjcGFDg3HN79sMOGz5/qylIxiHdRu3N9AvuVRn
	 eYPe0z6wzw1unIVuXIAQv9n3dBFKS1CF8qjmrVcIU7a09t2XbzvtD1q6AHCBg0IknKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xv3qzwJo;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k9iySdPw;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD78606A699;
	Mon,  7 Dec 2026 16:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD78606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xv3qzwJo;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k9iySdPw
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659883;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gwl6HPjvTGet4CbyxL+8B/Lt3n80ElUVWgQGMHRlHuM=;
	b=xv3qzwJocExVu4gen/5Qcl07AbNYvVEq5BhyDPdkUYmXByPZmkHKSDkokVkUWDaVXu+LOe
	K8OtIF5p1a9uVZVla71K4LxjIP6cMoVHgFLL2gGhnkddTb/nk9yVoArM92c4AA+I0JquVC
	4QFGRT3lQM3ERZVE//4HuYpervjXwG+lGuBja1bQ1CTpClDQh7Zql51/fvwj9SK4iBIQQX
	6hIHdF6x8PsDzrF+b+rvXBJEpDxL+CHUVrW/ud060CKfuV5QORlimaUDq9eaoRUGYySjXg
	Dgcbk9eIRswQYxJWn6WO6FJriojueYlTIho7JUjFus/VgELkc/qvHiUe94gvcA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659883;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gwl6HPjvTGet4CbyxL+8B/Lt3n80ElUVWgQGMHRlHuM=;
	b=k9iySdPwASr3kJ1hz1UmjeO6FPzkaJ94wC9jWCYgEqyheP+mmjHSEJDRrFMGHTyddR1fPa
	WZP7F3vzwCGXbRAA==
Date: Mon, 07 Dec 2026 17:10:05 +0100
Subject: [PATCH 04/40] timekeeping: Move the timerkeeper lock out of
 per-timekeeper data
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
Message-Id: <20261207-auxclock-nanosleep-v1-4-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1451;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=JZI4Iv3Nx1Upv9PyRIflotJKw8npyp/Snfu2oFumCK4=;
 b=AlMyZ8qds4Rluy52AmcrZvK4eJxOCFucgyiAr3PNw3W8MBQnoqKEyYjADkWHsKTdy4Hr6Cdyf
 kEvRb7yoD1/CvywmHc3hCFcS1wlbqGe3KRASzCrSYcea3c14eq8ViYt
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

As the spinlock is now shared between all timekeepers, move it out of
the per-timekeeper data.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timekeeping.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index c551714cf21d..e33f21cf2e78 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -52,14 +52,13 @@ struct tk_data {
 	seqcount_raw_spinlock_t	seq;
 	struct timekeeper	timekeeper;
 	struct timekeeper	shadow_timekeeper;
-	raw_spinlock_t		lock;
 } ____cacheline_aligned;
 
 static struct tk_data timekeeper_data[TIMEKEEPERS_MAX];
 
 /* The core timekeeper */
 #define tk_core		(timekeeper_data[TIMEKEEPER_CORE])
-#define tk_core_lock	(tk_core.lock)
+static __cacheline_aligned DEFINE_RAW_SPINLOCK(tk_core_lock);
 
 #ifdef CONFIG_POSIX_AUX_CLOCKS
 static inline bool tk_get_aux_ts64(unsigned int tkid, struct timespec64 *ts)
@@ -2124,7 +2123,6 @@ read_persistent_wall_and_boot_offset(struct timespec64 *wall_time,
 
 static __init void tkd_basic_setup(struct tk_data *tkd, enum timekeeper_ids tk_id, bool valid)
 {
-	raw_spin_lock_init(&tkd->lock);
 	seqcount_raw_spinlock_init(&tkd->seq, &tk_core_lock);
 	tkd->timekeeper.id = tkd->shadow_timekeeper.id = tk_id;
 	tkd->timekeeper.clock_valid = tkd->shadow_timekeeper.clock_valid = valid;

-- 
2.56.1

