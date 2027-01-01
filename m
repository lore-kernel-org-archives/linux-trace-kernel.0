Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796078;
	b=Wb5MG5Pd45wqNn06R0WPNb0Jox4KIBayYeGygRbKeTScRd5lOqoegEspjIVlIl01Fk0d
	 lQemT416hVkjrs2gasFTh8HUkb1ORUFou6P6QdC6r2iISpkLyO57pfSvK9O30ENkgkqdO
	 0RicNV1jZhXeydP9fg/+qeZB/UYdUIl5CW1H4JAvdjNCHT4H/riugrlLuqka5J8NRV4Rg
	 +ZP6RNX1qhAlHoHXRq9SDkrJDxk4m3NI0dadGM/d8EC0hL/d5Dmy9eVRadDhvMKguefLY
	 OhWuzfVkWu4pvrN+bpwf6cyOMK7m0nK5MXz1TuRA34bXKM3Eiy+apn70bdLlmDiC55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7iEe61UDryFIE1JNxsr5Uo2KRxmCMWloJjWH+/ELn4=;
	b=dyN7TGWNFdvP+GUeeuqTm5mMQJZsDFePQ2OEqoCvqFxyTjWPX1jc1p1FyybsehhnNGlz
	 2cvgEgLhc+zkR7dycT60+nh+mO9mSVhlatJzSo2jkQ2jhlkzlFKRqTFxzC3mflZqxvuug
	 qGIdW3GHHeVz6552z/vYdYe+aDqDtKcxg/3w32udxKT2NZrNlWdGnfPvCfuMR/xaP1cnz
	 5s314ckD+Qo4dPgisdRT6+YtIMoMFygQ5T3WUMezY5pEv1xh3RoUfV8YrW07Px4U3KuCa
	 1qDPt9YBB6NQ5zRoFe5utgm94JABq2ZTifQvDVYOmKLRkYKTNCLAJPbUDVmv81ACm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7AZA870;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38195606A691
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38195606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7AZA870
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so13851458eec.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796077; x=1799400877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7iEe61UDryFIE1JNxsr5Uo2KRxmCMWloJjWH+/ELn4=;
        b=d7AZA870+vypmOFMxCMfiiUNT5YmY60KT49vT+IDsrLeqXkRJj2VwGp0WE4guZ4Esm
         owqW1CzRIHUeVxwx8nLC4Qbsp8IHNjQMBKeeu2vy8Rm92Pbg8DDMgwW0792l8Emv/asZ
         /iJtHSgDgknfEM3wLCIXPBZp654qwQRFek1WH8JOjtJFSyFPg74GseNYerwSube/aZj1
         onG2yfhMCV97AZT7mtB8TwUkEMC8m28Wsge0A+UGsLK5upgjxr/h5AIPRZTJlPoEY3nC
         Z7aDGbPzFuR6IwXkgxMTFpgy9ZWnGat3djeXPGvSIi6RWDSnK/qedxErYuNME9A+kx3B
         kKaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796077; x=1799400877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7iEe61UDryFIE1JNxsr5Uo2KRxmCMWloJjWH+/ELn4=;
        b=bDAC3C45DHkWarbNepmfJw5Kg5CI8hsJUt/ORF1fNdZHEp0aVKhIgfl4HPszDedHNA
         7JTb/6tpvhKs4zqg8cJvFm/sK9RWe+0GVJfGgnU/FTArAM4ts95FmhFl7AJwINm4MNkX
         OILMt/NpGb1F04byKKq6TFXrXZsfpf+TLqFEdOCPbFN+d/gUrEW4k1OU0ElYDg+M9cX2
         xgEXyZv5UOvGuSpEt3iyuy7PSYlswJcZsA6IE/vV6lS/1c5mQb7tgnMpwWGTkVvEiN3/
         +uGUfcyG02uAur6JUY7JVE0aFI83OkChE8j2ak1YcCm0E/C9NYMqUcxQBtg6ahRvXXgi
         uACw==
X-Forwarded-Encrypted: i=1; AL+hErGX4Bw/G1vr7olSz9FqVQQYGBKMxe6AY02n2uFrk7k2onzWakCelD21ymWAN8Y8IRuZPZ8sFKMqfyELbzaUP1ct4WE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEglYBVfbJhIFtMNKr4TTpGSJcgEfvPpBUqHrvt0PQQP8jedst9
	H80x5lGq8vyLwh8UkeZec9eVkLrZTz+0KBSfQln5hXPLgKhQ17xWYzzX
X-Gm-Gg: AZFdTZcLk4RpjfL70DXDKdGxGntVytFw7w+vcAzqAycSAigzDo5KnQINs7IaPSH2ptE
	zr/L0ui/6xnvnJMgxI679PcWhvKARnhlSC0q5kvC5wMjx7b5TL91Q/hFdQJJV5nKyGCgYSRdMoo
	F2zdmQu83fXx6tY3TS0smpKbHsaKWm+szsAIur90za+O/lzsXqDY6Qi+zqO/KFBxHP7loZHFuYw
	7TfADKET+mGdIDkUton8yiLySB9qeDpRTDo65pvYBZTs43qCZ1dlkpDzImbyPStbnx+tErVVX8w
	5oc97Rs2jkx+JyNd/yjMEZeYAHp6qpUP/gmxpMHt9HLTe19VGebupEj0OKJEFPIY9OXI7lyFmZZ
	DGhfepdsrPp8FttRRqD6bfUeTdcp024tdPjCJ6TYaoYDEXd+xkrhBxm67GVKE09nLUrXFQK3esy
	GUgG8QyOleKUQJSHZ26zrdPYdJwEv+1fdRUPac82/YIpVxSnQa6YMjOgfPLIyHk+EzLBv2URxuz
	5o+czoxX9p2c6o2VO0pTQRR4oHsUOBZfoV5C4hsOLIbaNFVjbrlXXjpyvMkFNXoZCJjJ2Ljg89t
	HgCqmvpln11E2peMOFPezotJlronwnU/H3Hoiejo1J/zGw==
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr46139997eec.27.1798796077129;
        Fri, 01 Jan 2027 01:34:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:36 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Seokwoo Chung <seokwoo.chung130@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/5] selftests/ftrace: Loosen fprobe README requires checks
Date: Fri,  1 Jan 2027 16:34:19 +0700
Message-Id: <20270101093422.1854878-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101093422.1854878-1-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Existing fprobe selftests check tracefs README for the exact string
"f[:[<group>/][<event>]] <func-name>[%return] [<args>]", which causes
them to report UNSUPPORTED once the README documents ":entry|:exit"
instead of "%return".

Match "f[:[<group>/][<event>]] <func-name>" instead, consistent with
fprobe_entry_arg.tc, so existing tests remain supported across the
README update.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc       | 2 +-
 .../selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc       | 2 +-
 .../ftrace/test.d/dynevent/add_remove_fprobe_module.tc          | 2 +-
 .../ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc          | 2 +-
 .../ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc        | 2 +-
 .../selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc   | 2 +-
 .../selftests/ftrace/test.d/dynevent/dynevent_limitations.tc    | 2 +-
 .../testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc | 2 +-
 .../selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc    | 2 +-
 9 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc
index c0cdad4c400e..30bcd1ab8473 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc
@@ -10,7 +10,7 @@ FIELDS=
 if grep -qF "p[:[<group>/][<event>]] <place> [<args>]" README ; then
   KPROBES=yes
 fi
-if grep -qF "f[:[<group>/][<event>]] <func-name>[%return] [<args>]" README ; then
+if grep -qF "f[:[<group>/][<event>]] <func-name>" README ; then
   FPROBES=yes
 fi
 if grep -qF "<argname>[->field[->field|.field...]]" README ; then
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
index 47067a5e3cb0..bed943fe337f 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - add/remove fprobe events
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README
 
 echo 0 > events/enable
 echo > dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
index 89660a9adf44..e6acedddb032 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - add/remove fprobe events on module
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README enabled_functions
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README enabled_functions
 
 rmmod trace-events-sample ||:
 if ! modprobe trace-events-sample ; then
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc
index b4ad09237e2a..a5f63c22588a 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - Repeating add/remove fprobe events
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README
 
 echo 0 > events/enable
 echo > dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc
index f2cbf2ffd29b..51e8ba6bc27d 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - add/remove multiple fprobe events on the same function
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README enabled_functions
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README enabled_functions
 
 echo 0 > events/enable
 echo > dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc b/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
index dd5552727054..741759a030da 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
@@ -9,7 +9,7 @@ FPROBES=
 if grep -qF "p[:[<group>/][<event>]] <place> [<args>]" README ; then
   KPROBES=yes
 fi
-if grep -qF "f[:[<group>/][<event>]] <func-name>[%return] [<args>]" README ; then
+if grep -qF "f[:[<group>/][<event>]] <func-name>" README ; then
   FPROBES=yes
 fi
 
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc b/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc
index f656bccb1a14..46f4bdf1b998 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc
@@ -48,7 +48,7 @@ if grep -q "kprobe_events" README; then
 fi
 
 # Fprobe max args limitation
-if grep -q "f[:[<group>/][<event>]] <func-name>[%return] [<args>]" README; then
+if grep -q "f[:[<group>/][<event>]] <func-name>" README; then
   check_max_args "f vfs_read"
 fi
 
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc
index c6a9d2466a71..ceedc0099e72 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Fprobe event VFS type argument
-# requires: dynamic_events "%pd/%pD":README "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "%pd/%pD":README "f[:[<group>/][<event>]] <func-name>":README
 
 
 : "Test argument %pd with name for fprobe"
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
index 70751573e8de..2ca3280a883a 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Fprobe event parser error log check
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README
 
 check_error() { # command-with-error-pos-by-^
     ftrace_errlog_check 'trace_fprobe' "$1" 'dynamic_events'
-- 
2.25.1

