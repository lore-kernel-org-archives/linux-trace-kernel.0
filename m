Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659914;
	b=uRq7AqO3pZKC9NqpKioHijxLu0mQqHEXmAzpZYhMPwYpOFR8EChQNLxO8MexwGabET06
	 WmeR/nspmuNokjF8AY1SNBOv25JSvwUrL0GR/rjqlyC8RGS9/xhJ/pNtx2Zc8FHrk9BNm
	 8yrhnhkcmwXujkX74A8FjMQBI5PnbSdR03bGjJbU5/FnXE2NzOfPAIFnRiTfe94LqOz9H
	 OSztNoBDDTWy7I+LVpUv0HPiEOQr5gYXgIUkl7esye2Hm6QJLB2qyM8eLnQkdckA6l8SH
	 D82yS9NW7YoTokC8ImKaPDnk03Uq5jIrVuXZBRDuIWqec5N8Si8GPElO7pkYGjSnvsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659914;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=tG/nayGgU+a3Ufdyt6Hjs5ZoZwxlM2jgtuVraGZO9yc=;
	b=2u9ScVYZ8rwWTPxL+7xQIt0UzrByH1gWKBZYgWYD/d9NlCMe5AcM4shMBkIByr894AGm
	 JQR1dF+9YOoK35LlFlzJPbqRUgJEZj8WJvQv4StWQk3l2kI8Ju2g8tr2gHM/8UNYJ+Fk/
	 6rM/K4iv5mE5OjFJNnRIDgYk3q3FplnRba/cDdes8d7pOUNGYiISiyvmbD6X7gCez6guO
	 Xa1w/yhtuq46udp0xDIFgKGeG+WJvlilYUkfNSDLLvlYNNEqdXV8c97M0tCrsppYAN7dM
	 dA0WDNkz4CEHKaaSIv8vVJ4J82AGZy569tdFaSMnmkG/YGIG5Ty7udVBl4i0sE7aftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S6A3p7J9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GQ4VK2fY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7B5606F0E2;
	Mon,  7 Dec 2026 16:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7B5606F0E2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S6A3p7J9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GQ4VK2fY
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796659911;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tG/nayGgU+a3Ufdyt6Hjs5ZoZwxlM2jgtuVraGZO9yc=;
	b=S6A3p7J9A1ZzDJf+vGv1dTd5baVGcq74jYX2t7BWc4DxgoaEPpJ9eh5dKB0eNxxGetkY42
	VOVXWGbVYav8ee4HfwXopxNTKpatf/gKk+ioisN0hKVouoTSYUilH9FGKRuWIwpgUIHL+3
	wWG2ZRh+P9RUcAp/REpCKIDjNe5+NCXkKqTHXu1KgUCUsZABGWF4Mhr3Hj+SSpiLh07/Om
	IXmomDHHRrj4vVujJXWuGiV0q3KJHrXcRe0wruJuH5P0NT0HvMnW9i2uRSL8QBO8Y0ablX
	3bLuHYG2Girg/fjuEaS1Pw+hZ4hv4PaUcfq84HEiTTazQZC1n/5dchEYZMGTqw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796659911;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tG/nayGgU+a3Ufdyt6Hjs5ZoZwxlM2jgtuVraGZO9yc=;
	b=GQ4VK2fYzBlDLmb5KeQLW0uUEy7dtdNC0AsUuQvityY8y4mlo2X2AkfcIquXV+LqgrpXZ2
	L/+hOBEARIbzTqCQ==
Date: Mon, 07 Dec 2026 17:10:40 +0100
Subject: [PATCH 39/40] selftests: timers: Add selftests for auxiliary
 clocks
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
Message-Id: <20261207-auxclock-nanosleep-v1-39-0cd360894879@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659878; l=7471;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=mIxnUADbq7WF+ui/VntsEkjQkUPyMKLe1byA+M/D46w=;
 b=07cmaGCBNVJ38IyN+Lyp8eF6fJ3vBtni7Al6I0OVDKtgZKqN3ag7qvl5OBG4JiUTCYqJdVmEy
 IlAG2ne2KXyDYYpVR3RUQuNHumm0fft9Ug+Z5Kf9YBKwTwS6Pn9ATPy
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Add a selftest for the special behavior of auxiliary clocks.
Generic behavior shared with the other clocks should still be tested
in the generic selftests.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 tools/testing/selftests/timers/.gitignore |   1 +
 tools/testing/selftests/timers/Makefile   |   2 +-
 tools/testing/selftests/timers/auxclock.c | 204 ++++++++++++++++++++++++++++++
 3 files changed, 206 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/timers/.gitignore b/tools/testing/selftests/timers/.gitignore
index ef56c8bbcc35..0f2e140dc24f 100644
--- a/tools/testing/selftests/timers/.gitignore
+++ b/tools/testing/selftests/timers/.gitignore
@@ -21,3 +21,4 @@ adjtick
 set-tz
 freq-step
 timerfd-tai
+auxclock
diff --git a/tools/testing/selftests/timers/Makefile b/tools/testing/selftests/timers/Makefile
index 7a978064e3fb..f21cb7d99133 100644
--- a/tools/testing/selftests/timers/Makefile
+++ b/tools/testing/selftests/timers/Makefile
@@ -9,7 +9,7 @@ TEST_GEN_PROGS = posix_timers nanosleep nsleep-lat set-timer-lat mqueue-lat \
 
 DESTRUCTIVE_TESTS = alarmtimer-suspend valid-adjtimex adjtick change_skew \
 		      skew_consistency clocksource-switch freq-step leap-a-day \
-		      leapcrash set-tai set-2038 set-tz timerfd-tai
+		      leapcrash set-tai set-2038 set-tz timerfd-tai auxclock
 
 TEST_GEN_PROGS_EXTENDED = $(DESTRUCTIVE_TESTS)
 
diff --git a/tools/testing/selftests/timers/auxclock.c b/tools/testing/selftests/timers/auxclock.c
new file mode 100644
index 000000000000..24d421e9f809
--- /dev/null
+++ b/tools/testing/selftests/timers/auxclock.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Linutronix GmbH, Thomas Weißschuh <thomas.weissschuh@linutronix.de>
+ *
+ * Selftests for auxiliary clock peculiarities.
+ */
+#include <errno.h>
+#include <fcntl.h>
+#include <inttypes.h>
+#include <sys/wait.h>
+
+#include "clock-helpers.h"
+#include "kselftest.h"
+
+static int configure_auxclock(clockid_t clock, bool enable)
+{
+	char enable_path[100];
+	int saved_errno;
+	ssize_t w;
+	int fd;
+
+	sprintf(enable_path, "/sys/kernel/time/aux_clocks/%d/aux_clock_enable", clock - CLOCK_AUX);
+
+	fd = open(enable_path, O_RDWR);
+	if (fd == -1)
+		return errno;
+
+	w = write(fd, enable ? "1" : "0", 1);
+	saved_errno = errno;
+	close(fd);
+	if (w != 1)
+		return saved_errno;
+
+	return 0;
+}
+
+#define CONFIGURE_AUXCLOCK_OR_RETURN(_clock, _enable) do {		\
+	int ret;							\
+									\
+	/* Disable first for a clean slate. */				\
+	ret = configure_auxclock((_clock), false);			\
+	if (!ret && (_enable))						\
+		ret = configure_auxclock((_clock), true);		\
+									\
+	if (ret == ENOENT || ret == EACCES) {				\
+		ksft_test_result_skip("%s: configure_clock(): %s\n",	\
+				      __func__, strerror(ret));		\
+		return;							\
+	} else if (ret) {						\
+		ksft_test_result_fail("%s: configure_clock(): %s\n",	\
+				      __func__, strerror(ret));		\
+		return;							\
+	}								\
+} while (0)
+
+#define CLOCK_GETTIME_OR_RETURN(_clock, _ts) do {			\
+	int ret = clock_gettime(_clock, _ts);				\
+	if (ret) {							\
+		ksft_test_result_fail("%s: clock_gettime(): %s\n",	\
+				      __func__, strerror(errno));	\
+		return;							\
+	}								\
+} while(0)
+
+static inline int64_t calcdiff_ns(const struct timespec *t1, const struct timespec *t2)
+{
+	int64_t diff;
+
+	diff = NSEC_PER_SEC * ((int64_t)t1->tv_sec - (int64_t)t2->tv_sec);
+	diff += ((int) t1->tv_nsec - (int) t2->tv_nsec);
+	return diff;
+}
+
+#define VALIDATE_TIMESPEC_DIFFERENCE_NS(_ns, _first, _second) do {			\
+	int64_t diff_ns;								\
+											\
+	diff_ns = calcdiff_ns((_second), (_first));					\
+											\
+	ksft_print_msg("%s wakeup took %"PRId64"ns\n",	__func__, diff_ns);		\
+											\
+	if (diff_ns < 0 || (diff_ns > (_ns))) {						\
+		ksft_test_result_fail("%s wakeup took too long\n", __func__);		\
+		return;									\
+	}										\
+} while(0)
+
+
+/* Sleeping on a currently disabled clock returns instantly. */
+static void test_nanosleep_disabled_clock(clockid_t clock)
+{
+	struct timespec aux_sleep, start, end;
+	int ret;
+
+	CONFIGURE_AUXCLOCK_OR_RETURN(clock, false);
+	CLOCK_GETTIME_OR_RETURN(CLOCK_MONOTONIC, &start);
+
+	/* Long timeout to catch cases where the abortion does not work */
+	aux_sleep.tv_sec = 100000;
+	aux_sleep.tv_nsec = 0;
+	ret = clock_nanosleep(clock, 0, &aux_sleep, NULL);
+	if (ret != ENODEV) {
+		ksft_test_result_fail("%s: clock_nanosleep() unexpected return value: %d/%s\n",
+				      __func__, ret, strerror(ret));
+		return;
+	}
+
+	CLOCK_GETTIME_OR_RETURN(CLOCK_MONOTONIC, &end);
+	VALIDATE_TIMESPEC_DIFFERENCE_NS(20 * NSEC_PER_MSEC, &start, &end);
+
+	ksft_test_result_pass("%s\n", __func__);
+}
+
+/* In-progress sleeps return as soon as the clock is disabled. */
+static void test_nanosleep_disabled_clock_while_sleeping(clockid_t clock)
+{
+	struct timespec mono_expiration, mono_now, aux_sleep;
+	int wait_status;
+	pid_t pid;
+	int ret;
+
+	CONFIGURE_AUXCLOCK_OR_RETURN(clock, true);
+
+	CLOCK_GETTIME_OR_RETURN(CLOCK_MONOTONIC, &mono_expiration);
+	/* Wait a bit before disabling the clock */
+	mono_expiration.tv_sec += 2;
+	mono_expiration.tv_nsec = 0;
+
+	pid = fork();
+	if (pid == -1) {
+		ksft_test_result_fail("%s: fork(): %m\n", __func__);
+		return;
+	}
+
+	if (pid == 0) {
+		ret = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &mono_expiration, NULL);
+		if (ret)
+			exit(ret);
+
+		ret = configure_auxclock(clock, false);
+		exit(ret);
+	}
+
+	/* Long timeout to catch cases where the abortion does not work */
+	aux_sleep.tv_sec = 100000;
+	aux_sleep.tv_nsec = 0;
+	ret = clock_nanosleep(clock, 0, &aux_sleep, NULL);
+	if (ret != ENODEV) {
+		ksft_test_result_fail("%s: clock_nanosleep() unexpected return value: %d/%s\n",
+				      __func__, ret, strerror(ret));
+		return;
+	}
+
+	pid = waitpid(pid, &wait_status, 0);
+	if (pid == -1 || !WIFEXITED(wait_status) || WEXITSTATUS(wait_status)) {
+		ksft_test_result_fail("%s: waitpid()\n", __func__);
+		return;
+	}
+
+	CLOCK_GETTIME_OR_RETURN(CLOCK_MONOTONIC, &mono_now);
+	VALIDATE_TIMESPEC_DIFFERENCE_NS(20 * NSEC_PER_MSEC, &mono_expiration, &mono_now);
+
+	ksft_test_result_pass("%s\n", __func__);
+}
+
+/* Sleeping on a clock in the far past returns instantly. */
+static void test_nanosleep_far_past(clockid_t clock)
+{
+	struct timespec ts;
+	int ret;
+
+	CONFIGURE_AUXCLOCK_OR_RETURN(clock, true);
+
+	ts.tv_sec = 86400;
+	ts.tv_nsec = 0;
+	ret = clock_settime(clock, &ts);
+	if (ret) {
+		ksft_test_result_fail("%s: clock_settime(): %s\n",
+				      __func__, strerror(errno));
+		return;
+	}
+
+	ts.tv_sec = 0;
+	ret = clock_nanosleep(clock, TIMER_ABSTIME, &ts, NULL);
+	if (ret != 0) {
+		ksft_test_result_fail("%s: clock_nanosleep() unexpected return value: %d/%s\n",
+				      __func__, ret, strerror(ret));
+		return;
+	}
+
+	ksft_test_result_pass("%s\n", __func__);
+}
+
+int main(int argc, char **argv)
+{
+	clockid_t clock = CLOCK_AUX + 0;
+
+	ksft_print_header();
+	ksft_set_plan(3);
+
+	test_nanosleep_disabled_clock(clock);
+	test_nanosleep_disabled_clock_while_sleeping(clock);
+	test_nanosleep_far_past(clock);
+	ksft_finished();
+}

-- 
2.56.1

