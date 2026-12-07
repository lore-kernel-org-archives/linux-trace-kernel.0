Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659886;
	b=BVvYfgWC/upI4ZVUfNqKFkvWvHo+E3jWV1GlFAOBfelhm3bW7UNT9Ot05Lfkr5WhXSM7
	 QPunhD8bnIckdw8qfXTayQl56OtdoP8WHcr1WSnfnU3tLu4juoTO1nMeF9/mHFiDUWiFl
	 TXYGeskj2YLrYEBP+W163v6h3OuvzrNCL6TKAkxCcit87daMRl5ahLFzVKVojge0sWelL
	 9V3HuF97jbJ1kw3yWOeI3J8TOTg+Gg6lJIcoyc7vGNlG7sROjoF2LBLWEeVDnmfm8/T48
	 0X6QNMtTmfp8DEwdpgWAROd3ksJ5ZZHtTX/yiGiqYixJZkfafQfnCoWGnuNVdDnOhwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659886;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=EYTOcaBOriJQejAUeaYkU1iKKQHEN1nqfleA1BAniOU=;
	b=Lrk7lu3aWuJIRN9zF+A49y64LHHoxVOpwdUJLWeHSwhB6oBRG6qcDSunSha6xOeKGQy0
	 G2DDdGWch/YNW43H0OCIpXF523Z+DVnt6jcNWxHeYAD4nNekg9b+jBKHrWM6u5z6ERuxK
	 XD3Ub/4ya1micuVclMAqr1cWflH4ApQnxBUzCNJlkG06+USLq+f/bOKngcX3nA5irRBCn
	 /yYGvhlVqIYEfPMw9e9IN4yDMkZ1MvdqDiZ2h1hMG3HooZGurXsCzPz5p2AYZd9HiVJ/8
	 jpszq1OXiMZ20m+jrx7/XVhiKtfkkkZdQ9zmyONm9/YdusmHGd3qAx6j+EGG6LstY7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=R7l0ksvr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sTZDGXSM;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971F6606A6BF;
	Mon,  7 Dec 2026 16:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971F6606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=R7l0ksvr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sTZDGXSM
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EYTOcaBOriJQejAUeaYkU1iKKQHEN1nqfleA1BAniOU=;
	b=R7l0ksvrhdRyYOjmxwOMB9M5CdGlRelSoP2M9M8sQFVRHACSTv0efUx1XdbE9JE6mjfJar
	qSYsqsGJxYukEFFrzZUIj3v90VdrnwjhOLAVKdMzht/AqZOlcQX8VpJWK8ymcP5/cNVpIZ
	V8sJ4Qh1896uUzJneMTbbNzU3FRHDOPF/ouct56dx4r+rcotH+6A9spUmnuSd+fQ8+d4m3
	RfZF3czUK+G20cIhaJAtGweMLcmvoiDXp5sIy1VUgCE+GeWBWmOdngJzlwezE+dql8izxG
	9AmawjqoNcAdv+aVCP1E6mzIYrQWBopb7F1f+bKOsW6zjRCiaFdhv611ceAQjA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EYTOcaBOriJQejAUeaYkU1iKKQHEN1nqfleA1BAniOU=;
	b=sTZDGXSMSGuatUfK5Zz9GERqgjrFTK47zchs9p3H6z4T/D0BgvLpujElVTSdQ/+5batEi9
	GJc8QE9lZHU64ODA==
Date: Mon, 07 Dec 2026 17:10:06 +0100
Subject: [PATCH 05/40] timekeeping: Use per-timekeeper lockdep classes for
 their sequence locks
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
Message-Id: <20261207-auxclock-nanosleep-v1-5-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=1462;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=TpEFdw9tLEDTS6nJ7AAeyVEGvQ0pXX8XKs/CuBVF1ug=;
 b=EhUDrESNsMB5jUpCM3CYJ8yJgEVDO53VXTwFDG3FYAe1/4SvhKV4hmS2x14u0ncYxF4PNHYRq
 ttDmUD4eFkWBrjp1jqD/TD8sE3LPLsi8+vA4UUizW0lMJawjoVNlLzl
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The auxiliary clock update path will also write to the core timekeeper's
sequence lock while also writing to its own. As both sequence locks are
initialized with the same statement in the sourcecode, the share their
lockdep class and lockdep would report this as a false-positive
recursive lock.

Give each sequence lock its own lock class so lockdep understands this
scheme properly.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 kernel/time/timekeeping.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index e33f21cf2e78..e4457818f239 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -52,6 +52,7 @@ struct tk_data {
 	seqcount_raw_spinlock_t	seq;
 	struct timekeeper	timekeeper;
 	struct timekeeper	shadow_timekeeper;
+	struct lock_class_key	seq_class;
 } ____cacheline_aligned;
 
 static struct tk_data timekeeper_data[TIMEKEEPERS_MAX];
@@ -2124,6 +2125,7 @@ read_persistent_wall_and_boot_offset(struct timespec64 *wall_time,
 static __init void tkd_basic_setup(struct tk_data *tkd, enum timekeeper_ids tk_id, bool valid)
 {
 	seqcount_raw_spinlock_init(&tkd->seq, &tk_core_lock);
+	lockdep_set_class(&tkd->seq.seqcount, &tkd->seq_class);
 	tkd->timekeeper.id = tkd->shadow_timekeeper.id = tk_id;
 	tkd->timekeeper.clock_valid = tkd->shadow_timekeeper.clock_valid = valid;
 }

-- 
2.56.1

