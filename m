Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399195;
	b=2cZsh1320/rBW8Dz/XVFCyP8oIxcK2XAOlkQ9Kp4jZ73JoRZHiunlB0coxvWU3297rih
	 hK6+gyTvIlpkljVTUXYfWmNdKix6uBoQ9QQsA7/3IVEjpypbSoa2AE7yTZ8zkfKw7sRxJ
	 NRPYyvnkg7YuA3SsmD/uOHcrlV2N6EsGScaYIzn6qMR6/t9EPMW35KHNiOmD7i/z6phbF
	 epsVj21QnwTg+xKK27RO3DvjLVDqyHqY/2iSnH1/g0ox9cSjKYnZ5CZXqB5DulLf/qLRQ
	 2uiLL7FuhAMeMP7p1M5fbNSsJQAZFJoNGaNM5FXE1mj1iZCIxU4e1crcrbdNWxMRv5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
	b=pNvij+YXsB2Tg69A+dRHbam62Lt5twn/2OFRJS8mIKj4DO74a1fb8vg60Zoy3Au1g9mo
	 WZ8DC5rSPXD343oYMjUkvKlPYTeaIncL/I7EmBkrHdGL8GP2sEIpT5K5+OaZ7Njm+ha7i
	 eWH6QJ+k5qaZZbc4huJvrFNSARMlxk7Uy6fQag7zVk0waiDavBjoIuCdpgv+/H0USKDkk
	 MFN7JLKFSaWfuup+uorMoDDJNd27QYieV5CAI5ubsfPHF3S/rxh4qyfS0oJyW8i5v0TcZ
	 E03RDMNfDBxCbALUkR/6NzcO9I2Z7IFwRCyanH/s6TWNAURXiwzieCPUivfHQ55dHBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e4FckVc2;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD280606A326
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD280606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e4FckVc2
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so2654706eec.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399194; x=1798003994; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
        b=e4FckVc2B69Vofw8JmPSpX7sWHW4f43fFvH/jZgijTrjh3WDOg2MFpXEy6LxsLerTX
         ikjl5I+EiZlHt1CyyCCtZYSSS7bYDmDN01PeDz/IOqMxtagQomtXGL7DdNh3Ez4X029F
         7Gy/QneHO6NXnLpTcCJOQn7EOKljcxwA8LKyvm7kh2o2OvpEWnL7IrVqVnphJpW31CNO
         9cHEMrB/J24VYlkHod5X/PHWdaPLRxpFqOQVeri5k+USDCztws2rSTK16pHKxbkvSJnM
         7qWooxMincxO6uBRJYPMsSqRNKxrIW1a6qhOrPUgC8ab3RQcrKfycfINgF2S8+J0pZkw
         2ebQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399194; x=1798003994;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
        b=WyLIdeMr7dvccNjecvnWUl/fi49fTY34r7M+t0QSnBKE/OOWOzILPc94zivvjWqAAI
         4IHN6SSFEBO8Vx6l+iz7loQv1a3LOxqBFsM6RweIhtBnWrisDSin+UQH6aX0XNaQ9Vab
         X5dyhitorX32x0kSnDRLABbhIqaJ9TxRqO3np1MfeJcfofq45iRxt58RS6Igg4MtToKw
         dMUDAL2wmXjtiBO8M0VQKmzsipZLk2cHfdcByfGDlhWZHJUV18B2BTQhOJHs1lG/Zikc
         RuwTWor9zF8LMD128GCtjZEdp5ymX0numOijkw2Ufn6buN7zxJxkoleJn/xN0PWXFq0/
         nsPw==
X-Forwarded-Encrypted: i=1; AL+hErFCecvCu5zVmax2s+grkt0b/FskBML/EaoDgA6JryBFwC82/mh4JhipPPIgxyLCC8+2972/7lsq8A0GfdkwsI8GxF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3lIV/BE6J++lI6ieP6CcI8pS6Y6X29mBzfOPIXkNr2kpqPMq9
	87gevDn2pEVsWHQKxC5ZhC1h3P+85mvGdYh7LAinJi4Y1i8J58rgx6j3E+dr79O+QwQXmbsCDVS
	yG4Z3xzvFIg==
X-Received: from dycoz6.prod.google.com ([2002:a05:7301:fc86:b0:385:d2b9:379d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f691:b0:38a:474c:f835
 with SMTP id 5a478bee46e88-38a577f772cmr1304252eec.31.1797399193790; Tue, 15
 Dec 2026 21:33:13 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:28 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-17-irogers@google.com>
Subject: [RFC PATCH v5 16/16] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, s390, and
future ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aa5ea0090cb6..efab106fe510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9487,6 +9487,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29280,6 +29290,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

