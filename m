Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659912;
	b=eDQvO0+Vs289wznCsfkVfnUAENSDqcTwegOsCrINPprfqqPGSdOSB5fwf7Qv6E84Yzx9
	 7zaByWtXhtBzUPXy9BUHTaaoDFIGbf1jKTk6J8HHwX7zCOkNEn1haQbHmlP41KqKuExCS
	 DW3sOg62JCC8MEo2tYuwJ2Wd4DZN2sDHuKx9ILQsHGAydLstv6d2o5ASHr6/9SyN/G3rE
	 hlv0FXD4ozpUisUaMFc4xYwtauvrdQZi5PDIGvVlY2yzi2G1JbVmCgTcVfSKGC5zUB9wh
	 6GlXaXPvQFk/BeqsSNpQOEi7YuLCc7tIDxcEU6P3Y5a2YLiT1j+mfCsbofxQTtZuK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659912;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=F96o7q8LeIfUA4N7qz2qhCdmf3J8hdU7nBPXeXexAAQ=;
	b=qrNF8I3CjCZVQFfrLtcyol0MkpnOVVgjGeI7lt1LrAoBbngRSiwr1TSGRZg/pQ/IcInk
	 qRyv8ebhmLPr2mhR2BN31l0iHZiGw8RcYh0P9aAxPv3iNSa+S0ILCrioY5e+cAVZwMt84
	 1ZsG5Ids737BmLFMvQyFuW37hlAUZvQVais0/RV6C1bvk6VJc+OPEnRoSnQuXxVC3s1FL
	 cpWfzSoGkvO4b4DzF43kY5AFDxOullUb05u7Bi/z07J49NOw4sijnNkmb5K1nIpriUiT/
	 0cXI34WhE1ZUeVubafBKwlpvkxpOdk39Ct5lvotqt/TP9KBv9cWyYCQs7NhZDgyY86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QB1S7IIL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OoAB+6mC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856BC606A33A;
	Mon,  7 Dec 2026 16:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856BC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QB1S7IIL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OoAB+6mC
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F96o7q8LeIfUA4N7qz2qhCdmf3J8hdU7nBPXeXexAAQ=;
	b=QB1S7IIL/IBeqlMXzsM/kDRB/2xk2XbwDECzhcpp4EDvFSRxe7fbQiCpmrodMPAIu49PyR
	QpvyGGJuPhTQJ/jfk+RaGkiHEGeO6D7mzIMbACN3XwTKY5jiFmxNjBmJKNVPLQXhz6pbur
	3+P7Q8EQhNoClhJ/vTSlVcNgqsAeF7ARlSCXV36LYPx1+yQUaJbnxAdA6tjIvFd68E4UbX
	cWwNE7fmM/Gg4VsW4AkqsDX8fD/2/yK9atUgD0acXclHi+5siCgKp0tXC4ipPwgjCpYdkD
	oC3SBjxGC1hg8KJop54oPxCyUVoqRgXChLB+dzbGLy8iBIvHwD40C2pdqC5aDA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F96o7q8LeIfUA4N7qz2qhCdmf3J8hdU7nBPXeXexAAQ=;
	b=OoAB+6mCvoWedXS6b/nNmL8T/0ilHr67ZkdmMMmQ5XsXqu1kEazdiHARsovmpFTg+CMM8R
	+1rJMgNZJ8fY7qBQ==
Date: Mon, 07 Dec 2026 17:10:38 +0100
Subject: [PATCH 37/40] selftests: timers: nanosleep: Test auxiliary clocks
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
Message-Id: <20261207-auxclock-nanosleep-v1-37-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1173;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=wLqqNgxrt2amwx712zU8Mt8SMU+nEiojXu6mvw3tkhw=;
 b=se3PT5EohdF3sdvsA+Mh4/KJrDOojEaqlVC54EM/EQXs1LuW7aToYXZeuZW1Eqctb2vSPR0hR
 40eecn6hn2BDyzLgsuaWHHs0cEohkG2Kbi9zaC9MI0H/ioc8Kig2fHE
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Extend the tests to also handle auxiliary clocks.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 tools/testing/selftests/timers/nanosleep.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/timers/nanosleep.c b/tools/testing/selftests/timers/nanosleep.c
index b45e4c855259..3be7de68dd25 100644
--- a/tools/testing/selftests/timers/nanosleep.c
+++ b/tools/testing/selftests/timers/nanosleep.c
@@ -101,8 +101,11 @@ static int nanosleep_test_remaining(int clockid)
 		return KSFT_FAIL;
 
 	ret = timer_create(clockid, NULL, &timer);
-	if (ret)
+	if (ret) {
+		if (errno == EOPNOTSUPP)
+			return KSFT_SKIP;
 		return KSFT_FAIL;
+	}
 
 	itimer.it_value.tv_nsec = NSEC_PER_SEC / 4;
 	ret = timer_settime(timer, 0, &itimer, NULL);
@@ -167,6 +170,14 @@ int main(int argc, char **argv)
 		CLOCK_BOOTTIME_ALARM,
 		CLOCK_REALTIME_ALARM,
 		CLOCK_TAI,
+		CLOCK_AUX + 0,
+		CLOCK_AUX + 1,
+		CLOCK_AUX + 2,
+		CLOCK_AUX + 3,
+		CLOCK_AUX + 4,
+		CLOCK_AUX + 5,
+		CLOCK_AUX + 6,
+		CLOCK_AUX + 7,
 	};
 
 	ksft_print_header();

-- 
2.56.1

