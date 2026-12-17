Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486459;
	b=ZWYRnIzcVkzrycF5gKXmAdu99pAgtEl1EPmHp3ZLQvfXDLJz/TVfYZIkqlXQiBBxWXKv
	 XV9ZrXqj2sOeRbaubYSeFuqUD2Y2Q77lEN279SgojR540FbmSo+j5C3k+GCF25bt4X/tn
	 kM9l2v5lg/rxspE6XdEWlkge5b9J3k+UeWOLJrLUVdwXd5ET1/EMZx7pssDr+MzEvgBNr
	 a9Ly13/+TSa5uwAVH9LkbSKH9OZFneKGX8qiRf5kPtox8aUdK/yD2AFsCEyiX2GWcvzTG
	 dhj7xZXieDFX+0S7ggx2pRIuuEodlgOZASyNjooGD5hEnp7r+rRrboDqwMBKYLgLnkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
	b=SUPig6dDV0B1fwlD5dkrab83PiQpLxGGgr7GmW1iRwMX+2FJqJW0ghv3/Gv6BsRQabL9
	 hu+rObX7HUsvp3CSw/1SxIR5PtIF55uhOrEpq4LYXz5e6vvQa4PSvH+hJNF8Xq+SpjzWO
	 G4H7taE1xcZnTuUAurHyyZ9/Qn7hU9bu52BktE6EA3zkOdni7xdAQAbcfY4WGWf++r6hh
	 bTm5FIDeZKDOTkMhAZ8xCLZccZXxfCg4pvwxL5yYq+S59hIgK5RK+loQ8acxXMVI7xJ90
	 7O+T/vu46cfQTOPQg1WC8hS7Bj4Axl0LujBJvPxg0B2cTqbIPOJ8SE+ajvxnfLUfi2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i90J4NEq;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF0A606A33F
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF0A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i90J4NEq
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f81059so288469c88.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486459; x=1798091259; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
        b=i90J4NEqLui6lThjSdTN3UfHXS995W+gTn2O2dt0OStEsahc0KoJ1qBz1DRm39dsup
         7z6K9w9vl47wdyx4Gt2ZAo3Cm9A23GEtifpSWTqIJxvSX+d03BijHiE+kXW+xkM1wItb
         pcRUD1G2XDxG+NSkTvAr9f95RNDKEFGLJdzPeKKIrPY3/NLhwIFoXbfwo5bBloOB96O2
         o99HSXcffesjRUB0mvhrKF26UN2qCkVIPuakBYjST3iGzR4dXw0xuTK7YkSCLBJE1neJ
         r2VKX04m4Cik/yhFtB9B4uIGvIrDLuaHzAnfrKJbKviC5rFgwP4nCHKBPk4wesAJ9RZn
         dHPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486459; x=1798091259;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
        b=chKcHitz9+UjKdHazeodY0MYfmBikYwjxgUflbpgMiOYMiOmevOdJ5u37aOmjXuYCd
         aTqWiBMS0/Dt2AHW2c/j/0WbsKW2sZS0LbeQ4ghJvCKl+yQ5NiX3uYaJFuOyPUudXDAu
         0WearTA2Pcc1pbO5O0x3Z521hkbV8s/1Fcd1V7sFY6jrcX/T8F6dqaTvJd1dh47HvEf9
         00etFNwc33MWdQxmdEYW665QiEljXHGMU0hxdmamzHBzbXIBy/9skV8UeC0e5leHawus
         pElRICEY6UfXTOWGCVWjIiPwK1//S7GfyolcMXdMu9AdNC+WTZ6b5r7v7Y0p81kp/pxd
         s60Q==
X-Forwarded-Encrypted: i=1; AL+hErFASwVPT/YQx0jw1wrRTYtuj8qY8r0KTOIgidx6bPtUIWW/K7G0vTUNKVbRatBA/dJLQGWBfwGr9+TjW4w3xQ4hOv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uESBmyz+j5HDtyyAggUBMJ4RaI06l5g9IqZszKLfBRfJDq1gByv
	rQrawlWem4EHEINew7mrR2JOI8lGeTZfrsVXcE2Q4Xol5ZEpq73cI5GgOGX9r3UBODXn2VT/f6f
	G1xmp3tURBg==
X-Received: from dldz15-n2.prod.google.com ([2002:a05:701b:418f:20b0:1b5:55a9:d18a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6942:10b0:1b3:abd2:2eb2
 with SMTP id a92af1059eb24-1bc0a41061cmr634533c88.10.1797486458192; Wed, 16
 Dec 2026 21:47:38 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:29 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-15-irogers@google.com>
Subject: [RFC PATCH v6 14/15] selftests/perf_events: Support s390 in
 unwind_user_cfi test
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jens Remus <jremus@linux.ibm.com>

Enable the Minimal DWARF CFI deferred user unwinding selftest on s390.
The s390 64-bit (s390x) ELF ABI only designates r11 as "preferred" frame
pointer, so clobber r11 in cfi_clobber_fp().

The JIT frame-pointer stub sub-test is not applicable, since it relies
on a standard frame-pointer record, which s390 does not have.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/testing/selftests/perf_events/unwind_user_cfi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index 217bf2051fd8..79620cb985e4 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -511,6 +511,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -563,7 +565,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

