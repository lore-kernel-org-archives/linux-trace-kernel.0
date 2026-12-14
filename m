Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291439;
	b=da6DsfQgVQfvdnf4RT74In8kow+7sx+ypeEhN7+t6ggMaN8fG+KEuDzuFfFdWcO3rQ+S
	 D/9mHyKqLoVFn0Hv4ese1tfBj3RGXvVI5W0nPwXbOe3ZuZGWNtlL7ezaItZTiFan6jXYw
	 7kLi+u1OyoXxK7Nt3OINUV7ppGyYVZaBKnWxlJYFRhbERBFMcTqN1Q6cpNk3pAUKYlh/L
	 w5ryp77lgSDK088DrqmrryqnhMn7dJ+aBDRytaJGgIl4BivlMpYcNanea2P+C9xrirq27
	 NNPbantgIPHm8jIjzf4H9tU9Ii4Ed3f/VeamXN3mTgyWgeBm3FnP2Nbtm2NzZO0nWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=;
	b=NrSho5Zw2Ae0pxUSLAXH3UQIXK2344sKzpDUaZBaD4XD48ECyOHDPn7ISZ8ShDJgnWLe
	 JfjRh3fOPLkQPKN7nLWBxE4NLaVVzuKul0TMOuVKFvRJa2xH1/Jivv4G24mH015EnONux
	 CpohO8zHM3fe3mtBja6tfMUCHiw5uG6vY/pORvjJvtyt4rayf21UG9C9cYqkyTGvArHE5
	 amV2TavGhx1iHEfpx1lq98WHxjbPuN8ZPwZjpyLgI1Ct81iRXI3PqJ1xBHRkz925DiDdl
	 AO2dhbPWzNvNoAJK0yP+SW9yRikOSwfUrJQMXIyIKcUweKfvTu9Ui5NUG6TbxL7ZOsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VXB42XJi;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCE8606A691
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BCE8606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VXB42XJi
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e9eso204549b6e.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291438; x=1797896238; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=;
        b=VXB42XJigAPPribYt5Yw/NExKElVbtRKzLmPA175c7QtQ70G1IguoZoePVJNHojUVb
         Oe0cLIiQWVVyIR+wejyEFTmn6CRVQ3y/CNb9J/fWx+dNgqZLqNR1wRzv6DWLXOpmS5cg
         PmPaj83QaG+ttesf5uW5PQWe0KaldkQv993qKi2XCUz387Tdq0nDcygdzKtWN4ELp6sh
         SdFkWhfMjX3vBhQ40vgMvG/fpZLe07TaD7KSJGAppGsdoJ/wdrsgYHfW+pYL73saiZbc
         61VBvVtQrktXLfHNo1qAQA3SUWPOfdiUNfMGq8aq3pko92yN4Xk7MQ8x6mx8PRs+e1S+
         wM6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291438; x=1797896238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=;
        b=fLZv7PhBqyhA1oRNPzY2Pq0CQTvVp1vU4fk4P/YGKbibCPHopSqFL06uSZRLE2iCUt
         WdJFllm90PrrszkSV6WKTt+drYc4Mfbs904aaT2cG/RPFFTXqwoUfBW/1rFdUV4i7+XR
         3wARfeNOVmpjs+2Wtduke1C3VtOY7YcqP5QNMiWm/2V7xfJFILug2I+sldTBL33ufq54
         hPCrvzFb08S/5B0kIifmaQ0ovFdNVXlpxSzQUh4zf3/MOBr4MELkyMZZXtH3dCpQrq2s
         UXGuwJhaKKv8KQuHmO6hkah+2sKLUDTylXbWN0y9DwCyes4ruLD8+hvA9YSGoz7biad5
         pLrg==
X-Forwarded-Encrypted: i=1; AL+hErHJ+pvt3vxjkAr6dFcydffp35fq4UColnV59Ajs8TY0UyuI5x9gaa+fdW0hUh4GIhUmXq86GEE007NNBAPm8uoTECA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Jo8HBlw7ZWp4galmC4+9PYsDOJy/qp3jHVBLqpR467twlYBbj
	9hWe6aRT5i5mAv7VOd2pi3fQR3e5iKuL/BZCbcmbzNeTo8V6Nn57tDoZU3/Z4IlEHdNyKer/iNo
	OYmWFZak+gQ==
X-Received: from oocjp20-n2.prod.google.com ([2002:a05:6820:a714:20b0:70b:9242:11d4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a4a:e907:0:b0:71a:f390:ae50
 with SMTP id 006d021491bc7-71c624f5eeamr7230743eaf.84.1797291437863; Mon, 14
 Dec 2026 15:37:17 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:27 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-15-irogers@google.com>
Subject: [RFC PATCH v4 14/15] selftests/perf_events: Enable FDE-less PLT stub
 test on s390
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Enable HAVE_PLT_STUB_TEST on __s390x__ in unwind_user_cfi.c by adding
synthetic canonical 64-bit s390x .plt and .plt0 stubs lacking .eh_frame
FDEs and clobbering the preferred frame pointer (r11) in
cfi_plt_caller().  This exercises signal-interrupted PLT stub recovery
via s390's unwind_user_cfi_plt_frame() hook.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../selftests/perf_events/unwind_user_cfi.c   | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index d67eea2346de..d8574eca1be6 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -4,7 +4,7 @@
  *
  * Verifies that deferred user-space stack unwinding (PERF_RECORD_CALLCHAIN_DEFERRED)
  * accurately walks user callchains compiled with -fomit-frame-pointer across:
- *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0)
+ *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0 / r11)
  *      explicitly clobbered to defeat FP unwinding
  *   2. Dynamic alloca()/VLA FP-based frames (DW_CFA_def_cfa_register)
  *   3. 64-byte aligned stack-realigned frames (DRAP on x86-64)
@@ -157,7 +157,7 @@ static __always_inline uintptr_t caller_return_ip(void)
 }
 
 #if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || \
-	defined(__riscv)
+	defined(__riscv) || defined(__s390x__)
 #define HAVE_PLT_STUB_TEST 1
 
 static uintptr_t expect_ip_plt_main;
@@ -256,6 +256,30 @@ asm(
 	".option pop\n"
 	".popsection\n"
 );
+#elif defined(__s390x__)
+asm(
+	".pushsection .text\n"
+	".p2align 4\n"
+	"plt_test_ret:\n"
+	"br %r14\n"
+	".p2align 4\n"
+	"plt_test_plt0:\n"
+	"stg %r1, 56(%r15)\n"
+	"larl %r1, plt_test_got\n"
+	"mvc 48(8,%r15), 8(%r1)\n"
+	"lg %r1, 16(%r1)\n"
+	"br %r1\n"
+	".p2align 4\n"
+	"plt_test_stub:\n"
+	"larl %r1, plt_test_got\n"
+	"lg %r1, 0(%r1)\n"
+	"br %r1\n"
+	"basr %r1, %r0\n"
+	"lgf %r1, 12(%r1)\n"
+	"jg plt_test_plt0\n"
+	".long 0\n"
+	".popsection\n"
+);
 #endif
 
 static volatile sig_atomic_t plt_sigsegv_hits;
@@ -286,6 +310,8 @@ static int cfi_plt_caller(int x)
 	register long bad_fp asm("x29") = 0x2468ace0L + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x2468ace0L + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x2468ace0L + x;
 #else
 	long bad_fp = 0x2468ace0L + x;
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog

