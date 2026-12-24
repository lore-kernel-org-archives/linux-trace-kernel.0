Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119338;
	b=jch/CgaG96RlppSivc/v+sIgSVU9HR0NCMoIGeL0ZOJrNt1iN/Z9hLG5BpvhALuAOU5b
	 X07x1W4M8/02zTDESTQ3jXgx7hPPfJ4O7FQvXMwfegbs9wG+VbikmzZ/SA7yMaIAjw9fS
	 NxKYL0gGGyx8a/sh5Ifj3z0WARWfEV9NdLjF1WVRZXjyirBLvyhwUDsFx1hoNlUHwC5lw
	 Q2yPlL/FGYwTLrxu28ygJMoNZG2VevR5DSfZhxUSpI4KdGVllBiwnFglc8zE+51lh1yV0
	 rtM0FPbzPAztJKNpODp9mZCZwRyoYyEj7DQe5F1MhKd413WB8fLejEXs8w3d00eyU3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CzUoR0DU3oOuIWVldJ3dC4xKiXZOfd/ggUBlw9Pojms=;
	b=pHvqNyt+Ek8h694MLt+06HaI3p5hZorE+tRP3sAqzCn68jJypnZ4Z0F9WYyIQMi94WOK
	 uQdF4kMfELkvPD3xtUdcUN3W+1Tnkq/mTtyx68i1xq6L7ygblMveXcXakAhRuShN45t87
	 lU78GXLO/9pIvzVSs6kXAZRddM5zKNZLnxyHKzo1IcqlCJ/LOs59HxCWXncD+rRPlhurq
	 wbsccWtMrPzF7dUMRGduzn1pKygsrJtS01FUsf0PYlwaPdTI4ISWO1c1/yBTXQimCrOEA
	 x6KIXrMkS/esLmkFCSS/MbwpBI1sVvbQfVFVnWJjQ2xiBL6R/SCNDEYVDhfjOte/9DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojpdZ8EN;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBB3606A334
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBB3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojpdZ8EN
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so3207527c88.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119337; x=1798724137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzUoR0DU3oOuIWVldJ3dC4xKiXZOfd/ggUBlw9Pojms=;
        b=ojpdZ8ENcCeGhLK+T734WDtobeMoK/0eeiyHE7o3lRKeR5XJGst3q+HJlWpOf/v/db
         h26CLvxZcmQw9bPxTmYPXl4B/RQojH1Q7YLJzZRrfqtSYeQ2n18toMGbSwBjZYAxNEaj
         tgN1EUrvf9KyMVygTAm1md5VzXTqcrKdx8oV64/OmVMX3dFShEEnb4hCLyDfhXojVdEU
         JayvBUoBdPLvwSab6lqHsJW1y1IAu2f8d6RSRBwJp1ykoryqKnDxvzpXytFuxYFkvg9o
         8CQxz8ZDctMXqkCiFZOFiVq4QqAxLJx9Et2Ry9wcPJs49sO3ipZIYVApdBbLWw5YHAt+
         G9ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119337; x=1798724137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzUoR0DU3oOuIWVldJ3dC4xKiXZOfd/ggUBlw9Pojms=;
        b=FutG8OMN9ynpmFkScF85n1NuD5kqqmXVo8H5LrcP/dNP7v6op5iiCHddHyeP76a89u
         yAAcB6hlNMPSslCz3epvkdP11stb0mYwGNeDLSyF/J6zp1QEovK5/r+RMCqS+Ck5NZ6+
         k/WqZTu1g2o5tVRRBPgoUmcNG+kwzJf2sOtCCSpKmM53aDmXga49r7Byf9+dHKZZlOyC
         NHpAY/KjLI4kaH95lsp9PzLUV/b5+wDQ2iGwLUL1UOfbrs1IpPeScHUM2lazSR8Y8xQA
         7Vqu8lsfBLY/MzOORbMtuvNgnP4tkWX0NKaI9Tq2m8jJu9aDZI+0KL31MAXtLZKg4gUU
         rmiw==
X-Forwarded-Encrypted: i=1; AL+hErFNiHv87V41Lb2S11bmdOxBG2fIiM9NEuFvne4dFGJUyscKAVQjv1nfGiUeuS0hkS57cMe9HXjBF/O7v/xUiwHwoAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaDHQG87gV/5gYRnv5rEXVmeAqyYWHGy0ngdZnvlEB4SBrKYkQ
	ZpAGrjGR9DqRKMcAfAGFBL1xMqp067eWE/yARXFu53rD+a/MWULBSeAL
X-Gm-Gg: AZFdTZcPje2/6gw/oMYEQsDfFDHim1aXxUBHxTQlEkL2yFmAf4jnRuyklUdNGBTaDc2
	VhOFqbn8L38pqI3o7UADPHUEctdnpJTlusDTSi3mDND5gudyR+CXlrQtyIMQBH0yYTYw0k/f912
	dTwSQcBUkXul+brK3NmG/V0teohWRYUFbFgwExR94DsuqB7zzSV5HQ2bbnGi4672wOAXRuBHP/X
	hrDTot9D/MiC/fKpzG2AUNZP+G3wSCEOaThFk+5Hc6k2NAidc98/jJLS41hZCyKNNB2Z9uPfq5b
	IRwO8f0dw0pOxlf8dGV56Okh0hAfoWf/8NnbYthWw0PfOpfm1hv7toCmzO7WgIU4f+fVJ/RSgrS
	9YGAHKtmaKWocsIdO/0kuu8pAWw+scdnWsR7seeUhz6KB5/iwB9anjVqZmFLajYF6HHNjh0ODyc
	emNOKP7ptTU5BHMNovmQ5NA+9kWjSCMIy3x9ZFnn20DMndyUh4+5QL0mMILKpSL+QcNzBT8htE4
	bLt0WAoAPRdgLLDdTv3Ep6gF67p3Mg2Xeq2mTLxtXoFj2/zsYjVHqvhFF05rvrnc39ZZ/UGPNNa
	skQ5V+siIGv1M2DcxZnuP2/CO8M9FkhTKYMHtnnJcc6LQQz1NnqhTkWVw5lB4rBeSIw=
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr7318971c88.1.1798119337267;
        Thu, 24 Dec 2026 05:35:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm48603738c88.12.2026.12.24.05.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:35:36 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] selftests/ftrace: Add test for kprobe event on module init function
Date: Thu, 24 Dec 2026 20:35:29 +0700
Message-Id: <20261224133530.1386156-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Add a test that defines a kprobe event on an __init function of a
module while the module is not loaded, then loads the module and checks
that the event is recorded. It uses trace_event_init() of the
trace-events-sample module, like the other module tests.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../test.d/kprobe/kprobe_module_init.tc       | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc

diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc
new file mode 100644
index 000000000000..f0513227cce0
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module_init.tc
@@ -0,0 +1,35 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: Kprobe dynamic event - probing module init function
+# requires: kprobe_events
+
+rmmod trace-events-sample ||:
+if ! modprobe trace-events-sample ; then
+  echo "No trace-events sample module - please make CONFIG_SAMPLE_TRACE_EVENTS=m"
+  exit_unresolved;
+fi
+if ! rmmod trace-events-sample ; then
+  echo "Failed to unload module - please enable CONFIG_MODULE_UNLOAD"
+  exit_unresolved;
+fi
+
+MOD=trace_events_sample
+FUNC=trace_event_init
+
+:;: "Add an event on a module init function while the module is not loaded" ;:
+
+echo "p:event0 $MOD:$FUNC" > kprobe_events
+test -d events/kprobes/event0 || exit_failure
+echo 1 > events/kprobes/event0/enable
+clear_trace
+
+:;: "Load the module, which means the init function should be recorded" ;:
+
+modprobe trace-events-sample
+grep "event0:" trace || exit_failure
+
+:;: "Remove the module and check the event is not locked" ;:
+
+rmmod trace-events-sample
+echo 0 > events/kprobes/event0/enable
+echo "-:kprobes/event0" >> kprobe_events
-- 
2.25.1

