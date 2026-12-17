Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486775;
	b=xV0oaEm5gopuVy2L13LFURlRRuEnOT5lHxC/NA4Sdm8/jIHozX7pDj4PJm2/N2ZKASzD
	 FbfcxEpo5OFB26p2eLEKEzRF7lnFXiK1KD7XqTifu+zBFx3Dcs5/ZI7ve98cPTUxSF3mf
	 E13kB9jDZHaw6Hu/cZPhSsikoQJeP7aCzT+SCEZ44MJNpPkAv1zDX6O1By11bYmRCu0Ft
	 ysPY5Y7NodbCoqmzzVAps7qP6aTZRJmV+9myy0AEIxIHwhi0OOng/fTJnokGPVqZU7KkP
	 1tSLVucndmRoVKgfMVbNdVZpMeLM97jBJg+QZeqP+hTYzZPjDkSCHMB4NUL5KTVovwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
	b=AznkoFe0333GlZUCT/Rga8GUofiriNSja63eyMsCR/J1yz6sEenJQwoXsoQWeYTefv6R
	 RrZVGlLtvNnuGUmfmqvaeX3yLm1DkvW+AtZirxXZ1c2ZRhfvnUzroTiAYus176KDX+oqn
	 huv2rC5+vEsSWNwS3s7fElyFwMaq7ZlT1GQIrIcqMP5Iy18LW1coq269JLR5Khm/BEkr7
	 cnIEY2kR0bpKQgbN3DBsZi8FfQFOlM5HqpaCOsrc0GhDaBYAhnas3oSyvi2Cm0RYUUSCz
	 iUtGNQp0JdBojmJGIMVTbvqiW9ae+t5kbYSKC7hToJrBfQLp9q26y1Bwt42uKZ/4G/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCgjgBe;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF22606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF22606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCgjgBe
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5804343488cso991729b6e.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486774; x=1798091574; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=UiCgjgBeC+5FgIkgXDfZZFVRjMUcQL/SbYu7EIrQQfG3xGCOyAj4QjcFsawyaibJIg
         n3Xm8nBT9xyL+4cY0uS/uBBUyfru2fVE4IstkajZUIThrfcrYd7Ef+RybszqZyeKPQ9T
         BsFAW5Z8gsvqr0Vi+OXKVK0Kf6eeodnRbKpQ+h6k8QvqcG8c4/F0P/K4n0sffdpn+7os
         nL3xRVk+dzyyunFUIW0ckAjlp8/LXtnyVPthXZkGlpxwau9vfS5Wd9/f8q3KXiIRaBSO
         T0JvLiy4CMBaOPKQprmmk6TrKmN2L2Qtumj7wQqe6TsZ9pqXLcsQ1kg+msQjW1WrVhiU
         ZrEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486774; x=1798091574;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=sS6vv8oApEm4K5t+J1Puu7Js2X08qsCcyHECdVryH/SSwe9uJrZT0J+E83M4227UxC
         Ue6CHUlPjoh0xrB2loCcHDr+sVSxnSCcp7YNExpi7YnVfqchH1h52at+Gj3Ettd7MHVb
         TIeeqee/Uwv+yMJBlBO2AB7iKmRQnOyMt0zEzjna+bkgQDU66OqtA2vWxhcQ97/G9To+
         L8BKPfCG+7xWR2ABdt5+5mxQF82SwiguBO1ykPF18fLUxjuzPcGAkeO6V8YB3xF9qsY2
         ZniA6TDL726MblXkPWBOdG+VZoyK0CtLoXvJO3wSGQkc43Sfqwpe3K81bP0TrGL7phf2
         3tXw==
X-Forwarded-Encrypted: i=1; AL+hErHb0fWSmcXI0rCx9VX05xZUHzBrUtg/NIHJ/KjIhbfysa8MID6NdCJJ/HmMUIS3+G7+EM51EVKLjQtxiu8+/oiQ0Ss=@vger.kernel.org
X-Gm-Message-State: AB4q+uG38Dq0PxrzQE/TYYdBoyUVNlVnQWbeGAy86qdogerrzIkJbtPU
	e3V+DP17ao2cwfyqqoq7llSY917C/5GsW+dzROGPmTFVspBP++XpHAbLUzwBLZUcVSnospQUgO3
	IASUgW3TuBw==
X-Received: from jabf4-n1.prod.google.com ([2002:a05:6638:e104:10b0:624:3efa:b1f9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f07:b0:550:6056:aa66
 with SMTP id 5614622812f47-58253699fa4mr1411497b6e.16.1797486774230; Wed, 16
 Dec 2026 21:52:54 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:19 -0800
In-Reply-To: <20261217055226.1748829-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217055226.1748829-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-5-irogers@google.com>
Subject: [RFC PATCH v3 04/11] tools include: Add linux/uaccess.h stub for
 userspace tools
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

