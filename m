Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926280;
	b=zpcXcJvDCVhAYv6OEOD8zreOxziNhFooMzZ9GuwRLr0JUv2pILOfS9qHyCtABP4h7Me2
	 cel4Rynu4sApZZ+sSGLbvkwEZQN4O56Z8UJz4MSWjn5rthEDcHurYc7+plhzjNLaSVcDb
	 wgD9gm0csN+6mQBjNhRaYkmxr3bAdxCH5BsiaWxMqFqlTiu+3/w7Kb7NLiJvdOceqd+bH
	 /O5iaC0XGJRcqbeb314XwSwjK1/YsAyq8K0/sWMQnF92WbbR+eXWagX+GqUDjC+GepJd0
	 CfhXSQvDy0fuaOA3x/0ywYSnc1oZib/PpRVqvV2aF5o9gcKc0U6BS6xjHTaQP5yeWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=go9IGQaVn2iM4xtQhSnkf265RMiB2hV5VeiEiey9pfs=;
	b=gQbV7bOHraYScx2DcJG6MXDicfKyMOjnEUO1md2Mozomgv5TMLdupZorGPd4YpjXXIqv
	 Jefjs85MrcMNE8hBPzbcgPUcxM+O6jrAUVtqG6PK/i7uo01nihYJocLtAP6ywQQR80maw
	 wU6CavA/o94pU6zb+TZqt3GrV88I/OGN3TJUapfVd2N0u0ia8GAuy8c7LmE55/x+jS4HI
	 Kwktcdts3z8CeKAwwrpE0UrOUITXvW6k0GB1TVQ8TKez012Qr+1RH1SfRQrOpvW22YPh7
	 shQcaju8DZomu4hv/wl5pARzdXWkOwyWxqQUhbOzsPIwk8kAisKTXJiyNf4ANi7AEVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gx83LPuD;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1CD606A6A5
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1CD606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gx83LPuD
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso503125e9.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796926278; x=1797531078; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go9IGQaVn2iM4xtQhSnkf265RMiB2hV5VeiEiey9pfs=;
        b=Gx83LPuDuiqhXac2dLM/F+cI3yIBe6MSbJo6lzk0uGBmvTAYFT/xL7wwXn0JFrQwRH
         wrmojSY1Ryeae8tSukqoR8daPag0dZLo9UfB6Cek0UUoZKSStS6ZmKXpeYvLl6w3n1tr
         Qn6znNjSnErK58Uljv8cAvdcB+E1y5lZMiTteIeQ2a3fSBFBLDGV97QbmgknTLUs9/sJ
         xGrRXd23LkjlE3dAvnnoVSOQm4ikJfX9OBjURHM2qJyum/iAHt8VSwk8umhz+bKOHt4b
         B7L9JhO8GK5Yscom9wU0pKBtNkk7N+K290fiT3YVfPYCH4dlqLK+I17MlLelVq4GC3KO
         24Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926278; x=1797531078;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go9IGQaVn2iM4xtQhSnkf265RMiB2hV5VeiEiey9pfs=;
        b=NCC5EF+Dhv5ffXVrYqC43+abBZDoFpPMU53NXTiA4sh7GJELoLRL1ow82LPZMsXIT+
         9E2oGO0ffdFee7cS8R5feUi/hZQYwMS+erXWoWGq6UxgzvQWFEzTu+h1XyZN+2YZTvoI
         ikHNOv0j+ieEFOeZbPzXaYRa4KtK2zHUv4cdNJCif1qv87qXk8c44tpUPw+rEG9mC0JX
         tpLtWFFOjHe4a+Y71Nq2AdJu8L/gtP0ZCxI6E3lXZBc3yYxpzcofwJqGTwqSCpQSir8h
         hN5qGJbjUxQ8RVNsVT69Nf5kaeqAg7JEvvmKmd1UKOlsWFl2e46CCamT4VH0uBNX+WU1
         aZCQ==
X-Forwarded-Encrypted: i=1; AL+hErGDybiw6pZL4KnBSQA7/LIOJa9+BKCGj1R1Sl3U5rhFGuDAa4oE2XkzJSG10UlSb/xJ9TYLaI5XRe1gSZS/wOsei20=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CesNW806JlwQSoifWqCVxtA2vq1RBZ8vY00OQYc89s8LCcJV1
	IAhCXWVX4ll1tvTOuBbCact1XarAPhR9BsKpZUDX/R/qrFaz60+5xEU66b6b7wJUJa1ppklRR5S
	2IO7RqwnBk6lajiIVwZ8CUA==
X-Received: from wmsm10.prod.google.com ([2002:a05:600c:3b0a:b0:4a1:fd11:6e58])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:350c:b0:4bc:2534:2e09 with SMTP id 5b1f17b1804b1-4bc27a2e38bmr2359385e9.19.1796926278156;
 Thu, 10 Dec 2026 10:11:18 -0800 (PST)
Date: Thu, 10 Dec 2026 18:05:40 +0000
In-Reply-To: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210180542.276431-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210180542.276431-3-vdonnefort@google.com>
Subject: [PATCH v3 2/4] tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>, 
	kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"

TRACE_MAKE_SYSTEM_STR() defines TRACE_SYSTEM_STRING[] whenever
<trace/define_trace.h> includes <trace/trace_events.h>, but only
DECLARE_EVENT_CLASS(), TRACE_DEFINE_ENUM(), and TRACE_DEFINE_SIZEOF()
reference it. Headers with only DECLARE_TRACE() leave it unreferenced
and trigger "defined but not used". Mark TRACE_SYSTEM_STRING[]
__maybe_unused.

Fixes: acd388fd3af3 ("tracing: Give system name a pointer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209140231.8CZpEHiw-lkp@intel.com/
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 include/trace/stages/init.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/trace/stages/init.h b/include/trace/stages/init.h
index 000bcfc8dd2e..13176d7c1954 100644
--- a/include/trace/stages/init.h
+++ b/include/trace/stages/init.h
@@ -4,8 +4,8 @@
 
 #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
 
-#define TRACE_MAKE_SYSTEM_STR()				\
-	static const char TRACE_SYSTEM_STRING[] =	\
+#define TRACE_MAKE_SYSTEM_STR()					\
+	static const char __maybe_unused TRACE_SYSTEM_STRING[] = \
 		__stringify(TRACE_SYSTEM)
 
 TRACE_MAKE_SYSTEM_STR();
-- 
2.56.1.987.g2ec0ab4260-goog

