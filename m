Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659896;
	b=uSqLJ0cPWq2dGul+ZtxMPuXFjonJeCYuvZpyWzE5QohV95w2fhmrybtaYFwTlrf8oBJy
	 k3l4Q9fIiAPGxGRcrSjZOv4Xc7+zxeSXj2jLn3d8yR0NaZ1ILKzZxz6460AEGSKcJjJND
	 zKATF+iPi0ZlH6snYQy/WITt66bxKCz0XiZO8iInVnBddeGU4v//PU4lfUDVV9VO/AaP5
	 0dAo8Tpdgi8mYzinQaE5cZJYT5IZRZBccsz6EiYwLMZ4AnNm7ad73bV92DA4tnuHvr6yg
	 yJY3shoMH61ts6O/Tq3c5N13BINn4rR+ibWoGuyktOVMpIWDgJSXTKdt2TnTLtpuG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659896;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=rs+zIcgjg608BsxvxrrNaPU9rkDGTlLokjqs/M4yi4M=;
	b=2doDMwCQlhuba1uvRfZflTPR3ycsfKcgHN3HuvTHWw3nvGFFjTg1dDzlEJrcdwJyBxCm
	 fLaOmlLUrwYwutiWKng8x4XduiH6tYeHyKzkkgUh33XPr+mvCamU+Ne6xeLh5LiPLVxhy
	 JE1ujKBAWTnuMqQ0v5oJDsuwldtuvwbMwM9gcnt+Ze8/dwHW014DJatZumKGen3MTutiM
	 RnEyeb+fQq+pziNVVbr1GRPrK0z9+YxON53hjc1v/qx8aRswid0qwg1M+yQNbwjFACTTI
	 l3i9oJk7LMeuSR1knHOEXdmOSSEd6DHj8TEHAE7Xa298Ag3poM0HBHph9Pm+xvWMw5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RnHUtjo3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=G9fYztAF;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A5C6073983;
	Mon,  7 Dec 2026 16:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A5C6073983
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RnHUtjo3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=G9fYztAF
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rs+zIcgjg608BsxvxrrNaPU9rkDGTlLokjqs/M4yi4M=;
	b=RnHUtjo37n0fqWojN2ONOXdzksCM/RWrNzS5vBMwg+OxekVzHXzbsZHxBuzl9ocLvZVp7g
	WjVceAwNgwNRKTu9Kpu7GWWAmmkwopRuQl6VSmK82r+0U0K5KS9qZjcIiTC0BwbYHTnWSU
	/af3Xznix0fwIF73qYqQkT78BwiIzMhA7M5vIg9J8ErUry6bbZvOeIpd0s+i+l/Ua+WebK
	qM0P82M8TpH4MAOA2UAP5zkJ5xtfYifaSMO/h+D+WVXncoMmBFB6JZBDBaByZFN0TYdr/P
	+KJFLLFCchqPkywnySqRrZRCImwLfc6hYEnTAzkRl8GtKYsDGH++5GxmJgB4OA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rs+zIcgjg608BsxvxrrNaPU9rkDGTlLokjqs/M4yi4M=;
	b=G9fYztAFh/LB/ybKNkjcpe7r/K1If64DwiwWsMaIox4GVn/eT6SBMOQ2a0P3Rl7Tf0WGF4
	cwYtX0FP7I7PsgDQ==
Date: Mon, 07 Dec 2026 17:10:19 +0100
Subject: [PATCH 18/40] timekeeping: Deduplicate the frequency adjustment
 checks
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
Message-Id: <20261207-auxclock-nanosleep-v1-18-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1477;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=Wq3cdNu5u91F+SFETLzixrmlK4ZkP/Ltg0nRTp76uyQ=;
 b=iGgehog3h3fHg3HimU4uDc/r8GRS+C2hubheVqnf34P9teAaW8o4UPgX/Nl22MvCfN0IRxKKP
 OPM9Xdwqbd6BYAbRKR0Kq+cJSTRUsFQGQ5bJqjEpmrGGtWBrUwAzcCJ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The logic to call __timekeeping_advance(TK_ADV_FREQ) is duplicated
between the two branches.

Unify it, as the duplication would even become worse in an upcoming commit.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timekeeping.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 5f4c707e2dc0..06e3e515c277 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3519,14 +3519,14 @@ static int __do_adjtimex(struct tk_data *tkd, struct __kernel_timex *txc,
 	 * already sleeping on a timer programmed before the slew
 	 * began (not for the aux clocks, which are not bounded).
 	 */
-	if (txc->modes & ADJ_ADJTIME) {
-		if (!(txc->modes & ADJ_OFFSET_READONLY)) {
-			if (!aux_clock)
-				tick_nohz_claim_do_timer();
-			result->clock_set |= __timekeeping_advance(tkd, TK_ADV_FREQ);
-		}
-	} else if (txc->modes & (ADJ_FREQUENCY | ADJ_TICK | ADJ_OFFSET |
-				 ADJ_TIMECONST | ADJ_STATUS)) {
+	bool adv_freq = false;
+
+	if (txc->modes & ADJ_ADJTIME)
+		adv_freq = !(txc->modes & ADJ_OFFSET_READONLY);
+	else if (txc->modes & (ADJ_FREQUENCY | ADJ_TICK | ADJ_OFFSET | ADJ_TIMECONST | ADJ_STATUS))
+		adv_freq = true;
+
+	if (adv_freq) {
 		if (!aux_clock)
 			tick_nohz_claim_do_timer();
 		result->clock_set |= __timekeeping_advance(tkd, TK_ADV_FREQ);

-- 
2.56.1

