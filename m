Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678819;
	b=IpGLZ3JLaMG8ckA+mt2Ay7VaOy14XK3Y81dBsfuzY36SgOJDzpdxxK6nd5CzYjiH6Lm4
	 Z06DbaVretCJoWbJsjUPV8pekDxn2ndlV30zMmXqpB2NnjVxys1tob3mTVGY5SKbofPXK
	 8kLkh6PApjeEj6sdyZ9DDk5uK4ziknMBphhh8bfbK2Gmwkjkc+2x0N1R3Wmlrt4sdhLms
	 j97/yD68hRLdAjNedHB1IASfkoALDSkJv7c/cOi1/I19urFDZ3c9+c2NM/eKG1DFr1kLr
	 UnbI6SmIKuNoz9rVEdFkpreARjxW2nOyWtz0e9+BEvJKZvVDFYSyG54HpwXA+iFQLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
	b=4rQzROBX9U6p5nRLHiFHwmrmLAXxnGI1yst6TXV8060U2LerLm4HJKawxC5BLpeeg0bC
	 osI5Q25G2cHcgxyh4hJIc1K8CmPuIjCBaf+PxLeVeT0xSAACq2hRtxi3iitXaKxTGIpEl
	 7dLBxHM00tYq0q/xo5zCYl5rRkSIWNDvFdc73vT7w8V3inefEjkN+p7cIzbSv250OOsfY
	 Pa+NgWt6GvD13VIg7SdSHd8UPRJeFAOiwo71N0M/V3fxQJ+/KdnVtiFl6CZMKteSgRrEO
	 2CC8u1CWRCMFZW2A/fJaeaGsuZATxMOESb2Q9fA0972NJvaaenOEHu+EBMhqOqc1hZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8aqhiJM;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3855606A6B0
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3855606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8aqhiJM
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so224259eec.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678818; x=1797283618; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=Q8aqhiJMmhDvsU9OGDtq+SxW9oY85ZxfshKqz7ESshUIjndW2a+Njkv+kmBfgAaMGL
         3rSrRQ5YqIGmqazMB6sL2fnwxgRhPbOCz2zkUqFc/dvSkUxSIt+jSpJVHn7g5xPCQ5GE
         7O6UrPO9kyO9SjGLMfVnt7r74MufMi+p9XaRUYFgqjR4Hs2jDvSYWtSt5DFY1iHUvs7e
         CXWfn0RQtkn+PaDU1cFWaNIjiTx1zIbijQ3t3v9KmQw85nSYgk9n8yibBZCDdhivLNjV
         8dbO9y2fCNXH1yR1XxjxVfIZMgtcAJOsP0GJVBR556JOLl4JORlx6TwK1AVOUm+3nBSU
         3TSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678818; x=1797283618;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWazz0tGGXjarvba8sqkC02qPkhvWBQU7f8zXzcNn+g=;
        b=HefLPRJbq892l0uo+NmeFdX3trciOJtHXYtRxrGsdmQT6iYvbmpPJlAatXsXJk2KIw
         +3v/mIomMKy+25WDkmt8Js00bkHgQcbYKHXcLIPJTw2xm9RLyRix59TzIO6bFxzK3kkY
         RiRSgOnTZcrNJ0o3kn6awsRZ7LKFaMYLjCHYyGus8c/yDy4zSjOPIsWo3iqqXqTvlGS+
         7X8Mi6RFgpPDMHVhbVGPspSwJHmxOR0G5rj3o8lKl2zP+f03KhOeSGWk0WDTfHYVunwo
         oG2XVS9Y8ZiJAH5oqxgSddL1L7FLMTOIcBZiHHUi0Epw6L3UC/o6l080bZ9DL2ALo0TS
         XpQQ==
X-Forwarded-Encrypted: i=1; AL+hErF+mZi/X83wNzm2O1PHtdVWXYBm8RBtYXuSuAhfVyUi1vjwX7kgV2CRn7b77ifodIiAt5L9/BvMFe35nXBvtvv7MPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DkPv0P56DAQG1n9cC+FohkJ97gCyfN20uYNfz+bEQell4tQtH
	eCta4khLtM5IkIzZgaLDKzr2A9pMyzrMONu1VOu5BFfPKsbtURWyAvuRVOlCwGfzC3cBszmCvkM
	IewfPoATZZg==
X-Received: from dlgj7-n2.prod.google.com ([2002:a05:7023:e47:20b0:1b5:b49b:ce13])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:438d:b0:1b5:c1c7:6a48
 with SMTP id a92af1059eb24-1b5d72399b2mr18509327c88.26.1796678817601; Mon, 07
 Dec 2026 13:26:57 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:25 -0800
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212625.1532012-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212625.1532012-9-irogers@google.com>
Subject: [RFC PATCH v3 8/8] MAINTAINERS: Add Minimal DWARF CFI stack unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, jremus@linux.ibm.com, 
	indu.bhagat@oracle.com, wnliu@google.com, dylanbhatch@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, and future
ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..d127c53343fc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9497,6 +9497,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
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
@@ -29285,6 +29295,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
 
-- 
2.56.1.987.g2ec0ab4260-goog

