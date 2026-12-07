Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655605;
	b=HP4b3lVDYFGsm+dVmwVnOyKKDAOSjIgrLxqrNk8iNBP4+27+mVj4p3cT6UJxhLbLhXtK
	 JfeKBP3tSfwQT1Gs7hkAH6i3xFcOt8TQ9dkMeCD7VbiEU+vmYuUQQ7TFC7THJ94XEbDQL
	 K+YwJ2E8V6XVGv7kBXKNDzI7teTOIJ59Ydab1lRx42s1IhX4GmYmP2nNOBiuQusZrTOLu
	 2xzbJiha5NzuNem1H29jazmuJtdMWRRjZGLZX7Ss4VBcPFyMHxvt1AMdBMe6ClgXRBAMx
	 2DnUha1YQqzKVgFqiyhZm5dkRD28dXeQYg9m6M2RtnELIj2euXi/igq/XTGp7TDFpUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655605;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=qR+KHpMAZ/5cGt5NTSqyFcw7n6TulecSZJQITwZMz+A=;
	b=tmhLyRmBZhWqhabM47/TGM5Xfx0IyWvbhu8IcbcGIEerhQvXZ8B0/BSOdM38cukA4BnJ
	 6c8hS6XoModlmPEAeWdFCAEikOi3yQZqHjc4l7ZUSZVcc3kfLwvTFa+CPXMGWg8btzQvC
	 5Y3Cupb/4H4WJgrnoj9HmDCwT7Qd5P10sqU95QGx9PemJp1B8y+GyZpMdZ9OKdWzwlaVB
	 czW/Soi6LboXUT6ycqqermX4FL9AFl4DLY/JUSnqNCTvIiz/Cn8jW9YCCySb/LnFls29C
	 mf3vRTzrdgvaiT4V3pYWwGrCbhRyJIpjlotMwu7Ucz3roHAfW3dZa6jPW5pYeh03I6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YmJc1qTu;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833EB606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YmJc1qTu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796655598;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qR+KHpMAZ/5cGt5NTSqyFcw7n6TulecSZJQITwZMz+A=;
	b=YmJc1qTucmJ8G+8T5+7+tQ5nKUnUyMDxOhY6z09QAqDi4x2M4upSiG3wZL7YmjDu0ZDlNG
	pKahNjcS+rWyMNqhvNZ6w0di4oI0CDUiWKZTzbSkZqJZFR3SbKmCPT1jgMQkuXmnxzv5/u
	JTIBHtzfEUSXiXfljo9iilgy9VVC+co=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-367-gkLpNBnuPmayxW7lRToxnA-1; Mon,
 7 Dec 2026 14:59:54 +0000
X-MC-Unique: gkLpNBnuPmayxW7lRToxnA-1
X-Mimecast-MFC-AGG-ID: gkLpNBnuPmayxW7lRToxnA_1796655588
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E01601977693;
	Mon,  7 Dec 2026 14:59:47 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A18AD1955D9B;
	Mon,  7 Dec 2026 14:59:45 +0000 (UTC)
From: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Tomas Glozar <tglozar@redhat.com>
Cc: John Kacur <jkacur@redhat.com>,
	Luis Goncalves <lgoncalv@redhat.com>,
	Crystal Wood <crwood@redhat.com>,
	Costa Shulyupin <costa.shul@redhat.com>,
	Wander Lairson Costa <wander@redhat.com>,
	Chaosheng Qu <chaosheng.qu.linux@gmail.com>,
	linux-trace-kernel <linux-trace-kernel@vger.kernel.org>
Subject: [PATCH 2/3] rtla/tests: Pass non-match argument in check_with_osnoise_options()
Date: Mon,  7 Dec 2026 15:58:52 +0100
Message-ID: <20261207145853.727801-2-tglozar@redhat.com>
In-Reply-To: <20261207145853.727801-1-tglozar@redhat.com>
References: <20261207145853.727801-1-tglozar@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5pOCr9Sjw8Y2IoOqKCucOTGDkFCiy5IBL6sVhM1lVOY_1796655588
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Since commit 3cd6b18d1025 ("tools/rtla: Add test engine support for
unexpected output"), the runtime test engine's check() function takes a
non-match string as an optional fifth argument.

check_with_osnoise_options() was not updated for the new argument,
preventing test cases using it from checking for a non-match.

Pass the non-match argument also through check_with_osnoise_options(),
moving the osnoise options to the sixth argument position. This allows
future users of check_with_osnoise_options() to use the negative match
feature of check().

All existing users of check_with_osnoise_options() are updated to match
the argument shift.

Signed-off-by: Tomas Glozar <tglozar@redhat.com>
---
 tools/tracing/rtla/tests/engine.sh  |  7 ++++---
 tools/tracing/rtla/tests/osnoise.t  | 10 +++++-----
 tools/tracing/rtla/tests/timerlat.t | 10 +++++-----
 3 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/tests/engine.sh
index 395b472921a7e..df98a7d8ec3ae 100644
--- a/tools/tracing/rtla/tests/engine.sh
+++ b/tools/tracing/rtla/tests/engine.sh
@@ -116,19 +116,20 @@ check_with_osnoise_options() {
 	# Do the same as "check", but with pre-set tracefs options.
 	# Resets osnoise first, then writes the given tracefs option=value
 	# pairs before running the check with NO_RESET_OSNOISE=1.
-	# Arguments: test_name command exit_code expected_output [path=value ...]
+	# Arguments: test_name command exit_code expected_output unexpected_output [path=value ...]
 	# Each path is relative to /sys/kernel/tracing/
 	local arg1=$1
 	local arg2=$2
 	local arg3=$3
 	local arg4=$4
+	local arg5=$5
 	local opt option value
 
 	# Apply tracefs options (if not dry run)
 	if [ -n "$TEST_COUNT" ]
 	then
 		[ "$NO_RESET_OSNOISE" == 1 ] || reset_osnoise
-		shift 4
+		shift 5
 		for opt in "$@"
 		do
 			[ -z "$opt" ] && continue
@@ -143,7 +144,7 @@ check_with_osnoise_options() {
 		done
 	fi
 
-	NO_RESET_OSNOISE=1 check "$arg1" "$arg2" "$arg3" "$arg4"
+	NO_RESET_OSNOISE=1 check "$arg1" "$arg2" "$arg3" "$arg4" "$arg5"
 }
 
 check_top_hist() {
diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index 352b302372453..ae920b893bf35 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -46,19 +46,19 @@ check "hist with --no-summary" \
 # Default tests: poison tracefs with wrong values, verify rtla resets to defaults
 check_with_osnoise_options "apply default period" \
 	"osnoise top -q -S 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/period_us\"" \
-	2 "^osnoise/period_us=1000000$" osnoise/period_us=600000000
+	2 "^osnoise/period_us=1000000$" "" osnoise/period_us=600000000
 check_with_osnoise_options "apply default runtime" \
 	"osnoise top -q -S 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/runtime_us\"" \
-	2 "^osnoise/runtime_us=1000000$" osnoise/runtime_us=100
+	2 "^osnoise/runtime_us=1000000$" "" osnoise/runtime_us=100
 check_with_osnoise_options "apply default tracing_thresh" \
 	"osnoise top -q -S 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh tracing_thresh\"" \
-	2 "^tracing_thresh=0$" tracing_thresh=999999
+	2 "^tracing_thresh=0$" "" tracing_thresh=999999
 check_with_osnoise_options "apply default stop_tracing_us" \
 	"osnoise top -q -S 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/stop_tracing_us\"" \
-	2 "^osnoise/stop_tracing_us=0$" osnoise/stop_tracing_us=999999
+	2 "^osnoise/stop_tracing_us=0$" "" osnoise/stop_tracing_us=999999
 check_with_osnoise_options "apply default stop_tracing_total_us" \
 	"osnoise top -q -s 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/stop_tracing_total_us\"" \
-	2 "^osnoise/stop_tracing_total_us=0$" osnoise/stop_tracing_total_us=999999
+	2 "^osnoise/stop_tracing_total_us=0$" "" osnoise/stop_tracing_total_us=999999
 
 # Non-default tracer option tests: verify CLI options correctly set tracefs values
 check_top_q_hist "verify -p sets period_us" \
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index 1d317c851a0fa..d81f1bed85069 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -59,16 +59,16 @@ check_top_q_hist "verify -u/--user-threads" \
 # Default tests: poison tracefs with wrong values, verify rtla resets to defaults
 check_with_osnoise_options "apply default timerlat_period_us" \
 	"timerlat top -q -T 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/timerlat_period_us\"" \
-	2 "^osnoise/timerlat_period_us=1000$" osnoise/timerlat_period_us=999999
+	2 "^osnoise/timerlat_period_us=1000$" "" osnoise/timerlat_period_us=999999
 check_with_osnoise_options "apply default print_stack" \
 	"timerlat top -q -T 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/print_stack\"" \
-	2 "^osnoise/print_stack=0$" osnoise/print_stack=999999
+	2 "^osnoise/print_stack=0$" "" osnoise/print_stack=999999
 check_with_osnoise_options "apply default stop_tracing_us" \
 	"timerlat top -q -T 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/stop_tracing_us\"" \
-	2 "^osnoise/stop_tracing_us=0$" osnoise/stop_tracing_us=999999
+	2 "^osnoise/stop_tracing_us=0$" "" osnoise/stop_tracing_us=999999
 check_with_osnoise_options "apply default stop_tracing_total_us" \
 	"timerlat top -q -i 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/stop_tracing_total_us\"" \
-	2 "^osnoise/stop_tracing_total_us=0$" osnoise/stop_tracing_total_us=999999
+	2 "^osnoise/stop_tracing_total_us=0$" "" osnoise/stop_tracing_total_us=999999
 
 # Non-default tracer option tests: verify CLI options correctly set tracefs values
 check_top_q_hist "verify -p sets timerlat_period_us" \
@@ -85,7 +85,7 @@ check_top_q_hist "verify -T sets stop_tracing_total_us" \
 	2 "^osnoise/stop_tracing_total_us=2$"
 check_with_osnoise_options "apply default TIMERLAT_ALIGN" \
 	"timerlat top -q -T 1 --on-threshold shell,command=\"$testdir/scripts/check-osnoise-option.sh TIMERLAT_ALIGN\"" \
-	2 "^TIMERLAT_ALIGN=disabled$" osnoise/options=TIMERLAT_ALIGN
+	2 "^TIMERLAT_ALIGN=disabled$" "" osnoise/options=TIMERLAT_ALIGN
 check_top_q_hist "verify -A sets TIMERLAT_ALIGN" \
 	"timerlat TOOL -A 100 -T 1 --on-threshold shell,command=\"$testdir/scripts/check-osnoise-option.sh TIMERLAT_ALIGN\"" \
 	2 "^TIMERLAT_ALIGN=enabled$"
-- 
2.56.1

