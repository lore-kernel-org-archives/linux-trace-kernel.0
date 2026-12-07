Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678934;
	b=TYzelDCO13YxtdQ56mP0rCnmj7MVHo+D/qXQkQcpC/u0U1RGyH/3Ee7JQsjuXek74ofB
	 j1jbuBgzOTjCnob0DhbaKAMzV5mgw3N9gyx3sa3GGkUZEDvRn6gZCgQM/ZqX3+RZcuM43
	 7LSF0b7lHk4pmsub00cj8MD9e4M3UeML55nqz+DH4t6ZhpJpGHy4+9AYqvRNV3FqTK58q
	 9fhd2PXbxKTOkJBJbNWBCT/l3/92D9Nb8181pl7rKAeUFowHKD++D4tnlus4S7N4xfzGm
	 QPk7rHN3CPSYw05h86JOHLsL26MUK6hpYJt7pmD1hQWvZXxAizHrdW4oHfuSVHG5Aaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
	b=qaI7RtTQR843urxcS3qfyVxth+7AlWhANnMmduKX/UsdaYvAlOld7ZEJPm6pN4G2iN9G
	 YQE9naTUPh5gA70QLKf/gsIfbZH2F3M0fqcxuOZlPAvKQishdRN8IInJFbDgK1ISkh+3F
	 tINeYOGMIvNRAoRYkDI9V6gokDvL0H21wsIssVC05SsHGNdgKOvNOWI+zO80mWIsYC5uG
	 Bs3aC9iz5WMKvvMQVUpw8HSQnPW6DDUYpJouKG6O3/HycinQy+miY4nLW9iT093pHyHx+
	 4fTTt4LJbJrCo+L0D9QLSO5UxiTiTP1Y24SSsoTrEW9Cb1d1Io2v43e9kcPC8415s3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H+pdctpa;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF766606A6AA
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF766606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H+pdctpa
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ae9b6983eso4512285eaf.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678933; x=1797283733; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=H+pdctpaZjftPpoYQdVdfErm1m7k/7TzIiaylb7Ey3SQ1fgnjepZM3JKVM/VeaF0gF
         OXGp0zaYIbCOJQx6KSpw8NhhLPUGBjnmJxxsbSjFjQ99RPVWnm/xAl55G7kAqGTsKkB/
         DqSH1E3ZQ09KIscxNAuQ7mKJXLniky1441AvJJq0Ux0BxV+5JIzkagHyxBMNKVj7Atiu
         7JiIUba62lxas46FYLcK20dgBT6PFS7uXFtmsxJAnzk3IX3IWCK+7dUjNneBAs1hmHAV
         iHAbKp/zHOubHuQ4Whp+6KBSDwGE9Gd+G3V9xQii/2/0vBo3UPoH9bPkv0NiE7hzX8EQ
         zbpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678933; x=1797283733;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=Om43/ZNyKW3z7wv/6TX64nnji5ZnmGtGsVYc0JwgOGYET0s6yDTIzZebiFDWHWi87D
         q4Y7L9NgXLolnzvFXXjXUT6FcpPvX/KnQcfrrsDH2CLD//VAJs2JYf04y45JThNLAkDF
         4Oed9fFg8lnMxVlRPOXR1+zY8BKx09gRCyQeubWKbnYo0dku2RNKjehDSJ9fS/lh4afE
         qB0JD7BCpT/UkVEjq/3A9bT6T9hfTA9GuPwEg0dJvCfGOYA0PXDx7DYLELztUC4Emd4l
         lGwZ+bL+QeUWoghOY36lEyzS126y8wI58M+bJXZw7L07JxhaOz6Cc7svO9FzDc3DZEcj
         m4NQ==
X-Forwarded-Encrypted: i=1; AL+hErEa2Oy/SqCDbVYN7hAFovSiXujT4ZkY1+YSdToK4CmF1TvRI6gYOaQdXJScp1/e1ZEY6rtuhtEJrZCX3jXGezCBsxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YTaUi3/jirBuuwMRHGnozYNHmLSf+Bvbym18BDMV0Lklj1Uyw
	Qk1j8vXqQgYo80X5ak+si71cgLJG2sFyXfaQx+LaSe+R1+TR8Pz04+YZOEiybvj3KPjNthiZ2Lp
	+5CR27nvLhA==
X-Received: from oatm18-n2.prod.google.com ([2002:a05:687c:4492:20b0:4ad:867b:6ccf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c745:b0:71b:d05d:6a43
 with SMTP id 006d021491bc7-71bf1ad7142mr6570342eaf.7.1796678932470; Mon, 07
 Dec 2026 13:28:52 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:16 -0800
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
Message-ID: <20261207212817.1541814-10-irogers@google.com>
Subject: [RFC PATCH 9/9] MAINTAINERS: Add tools/unwind/verify_unwind entry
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

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index d127c53343fc..dac13a324543 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9505,7 +9505,9 @@ S:	Maintained
 F:	include/linux/unwind_dwarf_cfi.h
 F:	kernel/unwind/dwarf_cfi*.c
 F:	kernel/unwind/user_cfi.c
+F:	tools/include/linux/unwind_dwarf_cfi.h
 F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+F:	tools/unwind/
 
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
-- 
2.56.1.987.g2ec0ab4260-goog

