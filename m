Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659899;
	b=kKZ5U0TTQy01fKvN4/+fowRvgPfoBkSpwE3J4kOKABwc4oNttPwrikMgdJ/lGDB+Yx/3
	 1y7yJZ74urU6/yyK29Rnuju6cN9NNFUVs/K+dzXhafRBKc8MOb5OV4KZOamMVR2fi0DfF
	 yhHGIXwbhQJfWlBv/geJTvBIfoewveuaz/+CrN3EBrV8LNN7i4VnNRTV40CR28xODqXBd
	 ElhzcX5v5afwjh08VY0DIGiFN7MqRXIzqyu+xU36+b4js9fp7e0I+B5i2uAYX6LmzLqp6
	 xPdJoKcKHk5L8HnVxu4RROq6Zss6Sxgh1Ipp1Td8PaZGky+dUiYaaJgB34+pyvJxWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659899;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=S64gj7yAwmcfG4v7V1vG3d2oAfa4NCC+8FW3VJxR+f0=;
	b=amNjZj0LQvJPkTK5IdtKOA06eSnb9NqlSsz/9yqHLtM4kBn62nS3kV4DkfIWFH4FvaZq
	 S7o2/T9TqWEaKxmMLBCoqde35AxsFL0Ahssx+4EUYvTsfFTDFXCfxi6vIOJHg/Gn/AiAZ
	 Tz/Vvh7+BYCHNMxB5HXpEU0Yvk3nG25446xNShdqJaXoBH3TCCBT+qI3gZMr7NEUood8R
	 kAtQYetCH1iKnVQafkaBOinVBW/zAb1yg5wuvHHSKcmkhucg310HY9MT83QcDoLU5G2Ua
	 5m04a5F2rDmX3t2whlAgETe9NuOq643Ni8rcbTjvPsoAFLlPN+DjILwT9lSiFIXMwww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GLOdzLt1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MbMu43pE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8832B60739B7;
	Mon,  7 Dec 2026 16:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8832B60739B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GLOdzLt1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MbMu43pE
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S64gj7yAwmcfG4v7V1vG3d2oAfa4NCC+8FW3VJxR+f0=;
	b=GLOdzLt1q8r2Ib5XPnm3sAO0mhcayPNcTEsE+ugqhyNhb2MJBELl57jK2o+WVo4m4Pz9Sj
	OBhbCBrD4KdHQxh9imZqUjWI7Ddfhn80mY8AnLTXc4Zz0+OxWKfgRl3c97vFCW5GRhZG5c
	NS9LnDDhwbeV6PIkZslchC5ygF1zcfi/wLdtEbQbVDUlEu2creZB/XT5gt9uXKXPH+LWuF
	PHRypf8kdU2df2DmRE/hGlrac8tdaPVffNRZYU2lL2ZIwGe2yR862ntpLZqe8uH/Yuv4JP
	LElWSm92weUP3xxt3rXJRIxigVJjAQe47mnSs6V4gjJanGtYgPNeGILAkBs79g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S64gj7yAwmcfG4v7V1vG3d2oAfa4NCC+8FW3VJxR+f0=;
	b=MbMu43pE4QY8aQ9hjdTnMvRlPPhwlB6n9t5pXwaNC5bxCkLzxlnhsRuuUGb1w2akBEwOcr
	eSN5da0O5OmAdyDA==
Date: Mon, 07 Dec 2026 17:10:22 +0100
Subject: [PATCH 21/40] tracing/timekeeping: Decode auxiliary clock IDs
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
Message-Id: <20261207-auxclock-nanosleep-v1-21-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1442;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=RpSb3uj9iP61fr7gQB56irGLzGcarBlXoZrhzlRnTec=;
 b=STffFvropSLw6FB1h1o1gZVHQlJaehnjDjVS2sWSb/scJHwI3tlKMN002y/doCBINW69ZnmMy
 8aCunKJwC4DDUbgIiAaPbOcQfyXW8ut2SZB4hXZXl+qoAx7UBh23HZj
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

These clock IDs will be used by the timekeeping and hrtimer tracepoints.

Make sure they are properly decoded.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 include/trace/misc/timekeeping.h | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/include/trace/misc/timekeeping.h b/include/trace/misc/timekeeping.h
index 28b23a23d385..c1e76f454753 100644
--- a/include/trace/misc/timekeeping.h
+++ b/include/trace/misc/timekeeping.h
@@ -5,10 +5,31 @@
 
 #include <uapi/linux/time.h>
 
+#ifdef CONFIG_POSIX_AUX_CLOCKS
+
+#define _aux_clock_clockid_symbols					\
+		{ CLOCK_AUX + 0,	"CLOCK_AUX0"		},	\
+		{ CLOCK_AUX + 1,	"CLOCK_AUX1"		},	\
+		{ CLOCK_AUX + 2,	"CLOCK_AUX2"		},	\
+		{ CLOCK_AUX + 3,	"CLOCK_AUX3"		},	\
+		{ CLOCK_AUX + 4,	"CLOCK_AUX4"		},	\
+		{ CLOCK_AUX + 5,	"CLOCK_AUX5"		},	\
+		{ CLOCK_AUX + 6,	"CLOCK_AUX6"		},	\
+		{ CLOCK_AUX + 7,	"CLOCK_AUX7"		},
+
+static_assert(CLOCK_AUX + 7 == CLOCK_AUX_LAST);
+
+#else /* !CONFIG_POSIX_AUX_CLOCKS */
+
+#define _aux_clock_clockid_symbols
+
+#endif /* CONFIG_POSIX_AUX_CLOCKS */
+
 #define decode_clockid(type)						\
 	__print_symbolic(type,						\
 		{ CLOCK_REALTIME,	"CLOCK_REALTIME"	},	\
 		{ CLOCK_MONOTONIC,	"CLOCK_MONOTONIC"	},	\
 		{ CLOCK_BOOTTIME,	"CLOCK_BOOTTIME"	},	\
 		{ CLOCK_TAI,		"CLOCK_TAI"		},	\
+		_aux_clock_clockid_symbols				\
 	)

-- 
2.56.1

