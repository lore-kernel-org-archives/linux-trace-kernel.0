Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720956;
	b=qFsXIXFodhHH8xrTssR2su97EtRfJVbgFbVwknK5QrCROi2PQBkmFEtR/9QfMRMFh69f
	 WY2vQE/YtWJGAH1XR7MmO1JEXSser1cJGMDFFB+SiZpws4mpSJNhKeVmZ+twraS8ONkRT
	 1WCyTAoce8qrOrLFTA+AmzPckf5o8SCRgVngEwOPh6lIeUvGf/9lJ32G0iAh15vzLtdLH
	 zlSIdUE44T6jkv9JEyy1La+ysrpqPj1mbPmaIceyzuWKWajowtFAEU7lij5ZwFudrggHb
	 ECvK96tjKDHjYn8G8Bhz73G5T8Th2DFz2QJeiOn+ioOXV+VFET5H3QB0Z001WTe+WVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720956;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BD+8mVv340LBTheEW4TeTTMYUcOlVwpVE3uNIZg/vWA=;
	b=Mt9+PMHzVJS/e++mYEbltFuDhpAalnquSPxJgan5WsoO+I5zytkbPmd+u6Nv8WTPleUZ
	 G3Bn8cjGGxfCYXy7O9JIxF3/8243mIXsPp4oUkrznciPDwyKWpxbv1nUJ2z9gTLssVSHv
	 oTf8aILzIcwhAtwrU0nVKzhLSvVaRt4+BNPKWicF1oRjPuuuYG0HhphLgBJaqa+tyerJQ
	 aXnt61ODeFFp7d0/dJ6dkA6M/ukHn560uE/FoZvmsovSDRQw9D1a2iNpD/itl1AsxhQa6
	 hK/1PqS9T+8Z7AtB6XBlwhv8144Zrt9PfEeEst/gziQd1wYcrHYx7GOFBthr0xiMsYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgsN10KL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DDE606A31F;
	Thu, 31 Dec 2026 12:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgsN10KL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172141F000E4;
	Thu, 31 Dec 2026 12:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720956;
	bh=BD+8mVv340LBTheEW4TeTTMYUcOlVwpVE3uNIZg/vWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JgsN10KLWzY/nJAzj1GR9486bmUys8bue5Vm3pNiJJl5Ak/21+z1klri/6PSAyuLG
	 e8klo/9KFqW7zR6xNaxscecFVE2o7TqdhEtmMhL8hNjfE/uQeCtUVt8Z31Yk11efub
	 KYLkHrkW4XISkFDC/ZK6LDnKqYdJYQl6nE81y8pcejdUQ5sxFLap87/8m8JMlGa6f4
	 AEEStlPz9tyuFczOBP3VGGw6CJHyA4z0QzUkIk2Pih5/2s1SmPejOs3SNqls6i2k2E
	 YIBH0y64yAeJLzOCYdUT7ejMVkA0xxzaYl5aZPOeix5rIY+zKw4zf/1Z+Th81tsAoV
	 u294p4WpIVrhg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 25/26] selftests/ftrace: Add fprobe module unload filter leak and syntax tests
Date: Thu, 31 Dec 2026 21:42:16 +0900
Message-ID: <20261231121228.93954-26-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261231121228.93954-1-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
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
Changes in v2:
 - Reload trace-events-sample while kernel probes remain enabled in
   add_remove_fprobe_module.tc to detect leaked module filter hash IPs.

 .../test.d/dynevent/add_remove_fprobe.tc      |  2 +-
 .../dynevent/add_remove_fprobe_module.tc      | 47 +++++++++++++++++++
 .../test.d/dynevent/fprobe_syntax_errors.tc   |  1 +
 3 files changed, 49 insertions(+), 1 deletion(-)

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
index 89660a9adf44..62fa01f01721 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
@@ -89,8 +89,55 @@ echo "-:fprobes/test2" >> dynamic_events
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
+:;: "Reload module while kernel probes stay enabled to detect leaked module IPs" ;:
+modprobe trace-events-sample
+funcs=`count_enabled_functions`
+test $funcs -eq 2
+rmmod trace-events-sample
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

