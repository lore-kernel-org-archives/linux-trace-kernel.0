Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563484;
	b=u9oQOI5Uka8xZpjzIldxOf6dzPDWEfpVnIoQ3POo10Rr/YsmUHa/iqJwhbCmsXh1FX4T
	 /u9jJ95sUc8wrFJHz8RCbyslSf9nb70djsHgTD2QJrvIjYu5xaXvoO65Evdc7fVkgBZf6
	 ctrpvNVxuF9GdSsymNUYkMjPz7bMEqObZKowMsdbTJ2SpnRMEJt3OWIYo0bKmkmEw53Pq
	 InOotLGGfN6jmX45UVbGP6Kzuk0DyKXgpAY2ih7f8J9Kk/aw/Z+uaAZCRxHwiEZIqpvc1
	 Hfc8QZTmTXSSeTLvJB//fqdoOwllTdNXvvhBjdSV4KHtVJCg7AnbzqsXmc9DoPeZQRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aLrCIVcmwnoM5fb6ya6BSAtM3MJ24JM/Pm12dHgrHVc=;
	b=GCQbXRr7X/pXjRqYPcHqmuDVgZ0k8GV0IfrCpUXxWyPFYoiNqMfJ6vAHu8OZrNRsD6FO
	 DR4syQPj6eGq14VPEti+2DQ0XfZxICYLUF78GKE0am5J49jbA3vpFCq8qotv8fiJ1aRpS
	 40oxBEpxT4//XVJLrh21y16fPXlB01zrKmmLhDnqmMuYolRfSPqANgBT8M+Chmd2mPyvT
	 7VEwuscpXV8F17wZoA1DwWxIQ/G1E8HHZRAN6Jbcar2eOKUUTrkhsbioan/3AH3YbFHWy
	 zR0/k4o6EM+vGpiUXMUQpIxi/C0G/VRizJNLDb3D0ndCrbFbZZfYtbfkn0acNpC9u5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8RnAZk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E994606A687;
	Tue, 29 Dec 2026 16:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8RnAZk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F08181F000DC;
	Tue, 29 Dec 2026 16:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563483;
	bh=aLrCIVcmwnoM5fb6ya6BSAtM3MJ24JM/Pm12dHgrHVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L8RnAZk+UMsRNoGBV8ezhuECDboz2koRjE94M5FH80eCPPDUAfwZm2CBYxtOiGxl7
	 E9L70im45x1mMoWQ+nGEyAfMnvehafqiAFooZc/emikCnn/AGxg3P4G5kKx/SJIcXu
	 9B1w1N+/1ctCdlFYkDXzh+9jukShUt9UKK8RM7J07oC5tJsA5SntuPzpvmMHAoMm5k
	 HQ1eaLqCarQwimymXR+B4uSvZZmlpnAYXXoTagftxV5HYwjdOxuYTgt5wjvoUnEiOH
	 otLcliX7bm5PRDgNyC5ms/9mwpSNzHEupguZkUFMIUozBa53pvwiVKYgDJGcn7/Lyw
	 IGG0CIKJ8q7PA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 25/26] selftests/ftrace: Add fprobe module unload filter leak and syntax tests
Date: Wed, 30 Dec 2026 01:57:58 +0900
Message-ID: <20261229155540.78182-26-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229155540.78182-1-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Add selftest coverage for fprobe module teardown and command parsing:

- In add_remove_fprobe_module.tc, test unloading a module while both
  entry-only (ftrace) and return (fgraph) probes are active on the
  kernel and module, and test disabling a wildcard fprobe (simple_*)
  that spanned kernel and module functions after unloading the module
  to ensure core-kernel filter entries do not leak.
- In add_remove_fprobe.tc, verify deleting a return fprobe using the
  SYM%return form printed by dynamic_events.
- In fprobe_syntax_errors.tc, verify bare '%return' is rejected.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 .../test.d/dynevent/add_remove_fprobe.tc      |  2 +-
 .../dynevent/add_remove_fprobe_module.tc      | 41 +++++++++++++++++++
 .../test.d/dynevent/fprobe_syntax_errors.tc   |  1 +
 3 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
index 47067a5e3cb0..2de3fe3c2cae 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
@@ -47,7 +47,7 @@ if [ $cnt -eq $cnt2 ]; then
 fi
 
 echo 0 > events/fprobes/myevent2/enable
-echo "-:myevent2" >> dynamic_events
+echo "-:fprobes/myevent2 $PLACE%return" >> dynamic_events
 
 grep -q myevent1 dynamic_events
 ! grep -q myevent2 dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
index 89660a9adf44..d1f202b75985 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
@@ -89,8 +89,49 @@ echo "-:fprobes/test2" >> dynamic_events
 funcs=`count_enabled_functions`
 test $funcs -eq 0
 
+:;: "Add mixed entry/return events on kernel and test module" ;:
+modprobe trace-events-sample
+echo "f:k_ent vfs_read" >> dynamic_events
+echo "f:k_ret vfs_write%return" >> dynamic_events
+echo "f:m_ent foo_bar_reg" >> dynamic_events
+echo "f:m_ret foo_bar_unreg%return" >> dynamic_events
+echo 1 > events/fprobes/k_ent/enable
+echo 1 > events/fprobes/k_ret/enable
+echo 1 > events/fprobes/m_ent/enable
+echo 1 > events/fprobes/m_ret/enable
+funcs=`count_enabled_functions`
+test $funcs -eq 4
+
+:;: "Unload module and verify both ftrace and fgraph filters drop module IPs" ;:
+rmmod trace-events-sample
+funcs=`count_enabled_functions`
+test $funcs -eq 2
+
 echo 0 > events/fprobes/enable
 echo > dynamic_events
+funcs=`count_enabled_functions`
+test $funcs -eq 0
+
+:;: "Add wildcard fprobe spanning kernel and module functions" ;:
+modprobe trace-events-sample
+echo "f:k_keep vfs_read" >> dynamic_events
+echo "f:mixed simple_*" >> dynamic_events
+echo 1 > events/fprobes/k_keep/enable
+echo 1 > events/fprobes/mixed/enable
+grep -q 'simple_thread' enabled_functions
+ofuncs=`count_enabled_functions`
+test $ofuncs -gt 2
+
+:;: "Unload module then disable mixed fprobe (no core kernel IPs should leak)" ;:
+rmmod trace-events-sample
+echo 0 > events/fprobes/mixed/enable
+funcs=`count_enabled_functions`
+test $funcs -eq 1
+
+echo 0 > events/fprobes/enable
+echo > dynamic_events
+funcs=`count_enabled_functions`
+test $funcs -eq 0
 
 trap "" EXIT
 clear_trace
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
index 70751573e8de..8d08f4c13495 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
@@ -94,6 +94,7 @@ fi
 
 # %return suffix errors
 check_error 'f vfs_read^%hoge'		# BAD_ADDR_SUFFIX
+check_error 'f ^%return'		# BAD_PROBE_ADDR
 
 # BTF arguments errors
 if grep -q "<argname>" README; then
-- 
2.53.0

