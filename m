Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399179;
	b=bahbcO6V/4lg3jzAo4zInudvxI8qq+I8PdbI/J8em/AZnThbuape1vS8KICvFHLKy0J0
	 yKsP4eJ9Yz37g1J/XHsSW2RrKlJAfiY8r2UOrSKrSPkK5t7r2g4Nx3FJ+A71eXeRzaKL4
	 r9GbR3VdxxQ3XBknPbhE1QJJ9o5wEixWke7UdqMByasHdR49mXrDDxPpdIJWgS7iNzfwV
	 YHFRGOFUvG9Y/8l6vtLrzNcWNg2hWmr72+QSo1LYKZKD1voacNjxbE4I8BbKFw8nRnIVO
	 OKfJQUzV/axtacFHimroH02XEW+xBSfnV8lINNMXhoJhKZzYRvgqqUXx8WXscf8fxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
	b=a844YKCi4cKqQSOOx0nR+CRZRu1W7m3NLX1Kr7OL1WeaWPkjw7upvvmxZMyplmt8FB3S
	 XKfgOX0RcD3lMskJ79gxxr128jJMVUuKovIy+939fK9aSUlbOxctZ+zzGxF2G3cEQrbv0
	 bQaMDZ2vcq9xXXZULEr2ndp87cLb97JDJpNCDd8k83XX7n85MAYHByVOwVj8+JqGjUV45
	 E0aW7Wr8jHk4GEswTlYFxnRsxjd8L32HRdVYbi/d49IsKO2JcqUi9dxuFnGcOUcJnueyY
	 sQzWpAWb7vOzqt5WexudFB/hacSbO3xmWgg9W30uxJdalBUUTP14e0QtlxBvEf8leRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jszXWvD3;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FA8606A332
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FA8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jszXWvD3
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso2178459eec.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399177; x=1798003977; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=jszXWvD3Zb+BSsZWrn3L7wZCGF+ULiQx6E/werm5XvLUx4uB/kXQO7AGJ1mlJjm3dh
         s4M/ypSu3Dy2Gji5jCoxzdBEbCAQ8Zc3PC/5hDJ3Gd8puU6ZlNccMPvH2UshtmjQiiIy
         k7SSs7z+JiTPbTM3F22k8p5EsOJGiNRTRVuAwVV9zToEbxhiBjoSs8hK5dSn9IEW6esd
         5DDC1r4iilRVoK0k3P8pugoXPzJDiOKOKOKaQQkylrTouGcSloMbA3ga2eiymyhj0XQq
         XiSAXiFEvvbstENZlRUIWRkuFMtERqJBaFYbpP3MpNvpV8p7zE/mLLoVluY2Tce5hl0W
         Mpow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399177; x=1798003977;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=WxNvSktOTh218RuQrWomM9KSMK3ocXj/KQHS5gKs77nowiAF1j42VIEg+qUcxMWC/B
         SgUxwHdHA0Ady1BpHeE3kZEmSzjxV2NNxlWgfPWHWVKcl8Ucc9/2oLlFvu2/OrQ9MAK+
         3XocIxqrjUiDXoU0+ypkq09GLTiX5nt2z9Ldtn5mEqOyc87JHqFcsob6fhKJk7cwAE6N
         RLHywoijbItMTT1rg+2jLNNrjeobHSuxklVURKqUTWjcjzh4wykq3FN2rYH2eqh9brxD
         oVfuHt+ad7Ads8SA4V09T2saHG0Y2l4xFaBHINNko3PjjdJKNQZJyH3hhrMs5jevE01z
         vXyg==
X-Forwarded-Encrypted: i=1; AL+hErHmStz2YGVIPAnMsDUTvdrDgJ8qp1KrQXswHHS+ww8gk7odxhZlJ6Z9znEtaGB0hBxr0ypJyl9TLL7d7FHurL1g6JM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzfUzWsLWOOjJtTxAz235RzDi+3eCmJxGJSWFHfFuE4QK5BQHZ
	JYCoxz/VQ1JJdfCY3xDtiPX3F+gz5nEigmzNaqHxHO5sKzjMFg2TU9hFnJNb3Calw+MNV+t0vIq
	HIRILKCkNQw==
X-Received: from dybdr15.prod.google.com ([2002:a05:7300:b28f:b0:386:9d73:d06d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:220b:b0:386:959c:11ac
 with SMTP id 5a478bee46e88-38a54377462mr2504471eec.6.1797399176926; Tue, 15
 Dec 2026 21:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:22 -0800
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
Message-ID: <20261216053228.145757-11-irogers@google.com>
Subject: [RFC PATCH v5 10/16] s390/vdso: Keep function symbols in vDSO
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

From: Jens Remus <jremus@linux.ibm.com>

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

