Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678919;
	b=SQDsrRTHiBLw9eYVDD5p1Xrs+AiP2W1lSq/sMHPQN78wO3q1VY+lX+ijo5pmbf3QJara
	 K+Wr9i8EMtaNGow7oXDl/hEKojhD6W00eA1AyZXXSJv2lgNm0IssJd8EKtRpspz5wWHRx
	 ZcjX14O/tP2kDJ1BVOFUCO9rH6YCOCdj9E2uzrCZmUlqtzTjhKHDHOm+8icjOypK5tXlZ
	 +/afFkt1/Srpaar/nTyAoVI7WLt+njGEKIfjb1qvZ/UNDt+4I6f7EqYI/e/SRnz5NfOKC
	 3N56ChE6JafQiDTPdYHVej6Ge39mv6ssaSq04uFrQRd2cUvWyS6qKul+mF8PJbKSljw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
	b=VR0eRcELFydeAkNX/MArvf3+aVuGihFlvz6KkffzPvH0+r+TtwgOXSkxyl5OqXzWi0iZ
	 B/TCGz13vfm5h75hkFGRN4w4fm70nTR+ZTkSLtJt6V2h5BAYbdayT29vyn8claBbOMRWZ
	 xNSKdAG8JOfLmmUA4dHZeScZLS1vuOUet6UyRP/Fq5pkrlNVJBiEx6kL/8BEPwlARuIKp
	 Ho2pcK3mx+MR7CVVuh9G73xnIxJSZAh4Fk8X2bWK/OOCIRPT5QSAFirxv3KdjyCw5/YMD
	 +3uEdy2ROk1BpmUhgFRGxhyeKYPfWYqwqiCujnZE3E/46OHDr9llmvGvMq2u+XArUgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hr4L8nKy;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF93606A336
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF93606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hr4L8nKy
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4cc89e86e4dso4814377b6e.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678918; x=1797283718; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=hr4L8nKyETlifQ2C1I9r3BSqDWcODd+lTphg30z/HWb9Z80TMBoMxxTuJ743fIkKBR
         9Vw8gYLU5J3UbgQJoYswvuyMQxZ5i5nn87n/U4XYm7d1dclbbOC9ETOBShUBbbTYLVP4
         r7wvqS3nUFbSNXbWv2N1bmBqWOy40s407dEKv4kXQFol36a9f5X0HysEVcyZLhk5dHaR
         IkqOCXFR68vgC0q8JukGgC0tFNhgW1mv3GVvk6eANJ64YzdPwvDeuSfMDpVjT/3H1G63
         Z6h2j0/OLDJx5EF5ffNjVKN2OUQeWMjupMVt3g1S3o0O9Uluy+ldu+2m0mwzQ+UJUGwX
         TrHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678918; x=1797283718;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=CYkdN5SmLJS3AGZSXTLI/4s0meaisKabQba4ler9gT3WKF/bhlTPHiuLI2ZRT0akIo
         bOim/HTdEojLw2Lc7wgmN+ycdFteBR6r9LSNNGvh2jZnJ/s3DXnAYaoWWt2KT9gURehM
         lQmfvKV9k5g/lw0Hqdprgo/E0QLJLaLlZK9kF5PoFoskYYi0998KQ1mEgcw+vNhhbf+I
         FQWCOUsvAV71MuK2ZbxzGM2jc315mUcG476pjB1yfep7P1wUiWhLdvqsVnBrI/Aksa3s
         U3KQIN4ISebKfdHfsHMk9EdMpXfIS2jn5G9+r9+fd9tO5TDYqOTkf2S6x6ZKz2r0w+nD
         oUlw==
X-Forwarded-Encrypted: i=1; AL+hErHjxMad3cN2N9ECYyIAubbukrVUDhpvDEWvOakESZ/PyI4IuUAG12F/HIeF+OGASRIwUv0/NWByp0qQ3VDcYORCm54=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jGNhRHGgb4DaQQM5PDZI7CQ7A8VlGZ36rjEWs0DXnnBcBEFxA
	jn+LDj2+gqTEjrMTSIuT/MvYGypb42+s/b55dqsjgimV6x5Ojxs0xzhZIGCJw4buvCw1DzAeUsa
	W+Io50vJv+Q==
X-Received: from oigv2-n1.prod.google.com ([2002:a05:6809:6c2:10b0:4f4:549a:d85d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1986:b0:572:72d4:9ac9
 with SMTP id 5614622812f47-57f207be25cmr10369808b6e.27.1796678917695; Mon, 07
 Dec 2026 13:28:37 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:11 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-5-irogers@google.com>
Subject: [RFC PATCH 4/9] tools include: Add linux/uaccess.h stub for userspace tools
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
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
2.56.1.987.g2ec0ab4260-goog

