Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798279063;
	b=2tTAhWiNWKIK/kOx4MPH5ws8mLnU45Yw9EQhCCM2CClGWKtiNKM5OfsBZxDMQEQ8dCOz
	 P9QjedjuKoMe1A9D8sDURR+34fSdVEcITTHJKKmA+m6frNJBoT8Do/0bxqFKFr6deTsyU
	 ZlqD7hVFZzbz5Lf3JPpZCe0B2fmlhoOFPwvGPwQG3P3Qqb8hjYyRW5qrx7Ybz8hGwFA1s
	 BmZhuM2POEJZCzobKwrEBoveCQPr+PSRPb0wWwMBd+duJKu5jQeM75dwQ50tyiwOAOuXT
	 Yc2EJYgzc2sEZeOw75Xni1/rMyaXIzw0DElJRCxQoGG4UxU4UYIaNVOJ9vsQuAfm/qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=igO+PrikV5oP4M/UCOlJaJcrkJROonOr8i54v/F7/sQ=;
	b=F9FpJcWB/OSlV+WIrBjn/fHbuDK3NrQrzbipdNpEqHy/pg1CkncULUI/u8WCdUJ/hY3G
	 BnT7lDfuzjBhe6Z4UgQ88M7wWnI9MSfSW5zXnWHXWLfQgRJ6G+LvwinUoF0ZdXdIxSR2v
	 28AIj/s33a0YxIdFuRPo1CkapSo/jM5Hs6QBO3OZ+c5XgFfF9BT4xmOuWsDooA+AOJJhA
	 9lCoPpuoMR4bshZMzTlVTkkphq7hSKvBU3jKEdzn8arZoUtJYOmZMcIJqJZzz8YWrSl9M
	 5Fhya2tThMY7HaQZa3omt6yp9jWJJNKtxibVUuzwrONSkfYlGTpayyznDQ2bPpd/Brg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mt+LSowj;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92621606A320
	for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92621606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mt+LSowj
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so32722915e9.3
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798279062; x=1798883862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=igO+PrikV5oP4M/UCOlJaJcrkJROonOr8i54v/F7/sQ=;
        b=mt+LSowj1NR5w30mJaj4nZ/YF+Vja5iFF2vwwZEfeSikmAvO4hC5R2QW/W2eH60xWU
         x0SmGUfcNzoGe2b895RlDhXbjSDmcGPp4Km+PxvUwwQ1jdtZX5hdWxusdfCtrQx1VCpe
         Ro6vobZoeRECxjdEXun4acd4FAq0hRlgMaCWvI6F+YGcuPp6LpfZYM9jqgXSKM1ZLYOu
         R54XQ4HkauVXdfxuP1mqiGuGi+MZHhueDFbynuldXYi79zv3NWwkm5hTCyUZabWVDCMt
         25IxhZQiE6SXJp/ivo34UqQQWG8OjcjVYDH8+RqHCmlr57WVwfKpXWDju/WBQ+HVzNw+
         oBaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798279062; x=1798883862;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=igO+PrikV5oP4M/UCOlJaJcrkJROonOr8i54v/F7/sQ=;
        b=CBPgX8QWXfNdU3B6e4kWWbhouTO965Mq6Xm1QiZNd2G9qMiPMyiqa2KbEXBIMzPivY
         Sh/Q3B+f9+m2CC7BMy2QadG7zPzvo8wqERwuFtquBKxI5AJbW37GC1S4nRZA+dpvbAVo
         cpWpw3fyxhKP8AMoqZYYrB7H11iFoW7/qOYjmdiUEMOHwIIW0YzykWt43gWcUrLdfM9D
         IfpQC2ruIuxS4VmPtJysDnk+IsXyRz+Uy1kZS239bbk7sN6PKyJs/VZ3phVcAoCFneZz
         raHzXrvHXeaaX7JTEB1gJWJJs3e5REzUqv80Xmg1qo557MtUOe/KHouXfKT8GG5Ko1NV
         A/6A==
X-Forwarded-Encrypted: i=1; AL+hErEh/1nE439+KN0/CLPYsWPq2ySS1bvoCjg4enSYZWSZhQtXti3fOGRt2nw7Q99tje2tK6kOLalSRA2ufnbWVdo0etA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLyiyaqIV26zpjkqUIFgYTkQCzPu255SPoxDzOt8clBCbRZq47
	AbM9TwIGXKUurI3DhUVtEvorapfm9LQYQOw1itJ53CwYrP8k/bHE/o3R
X-Gm-Gg: AZFdTZeYZ1QktpQ1nSkicvqL0LuBXr0Qn+I2+Lndc6UzE08Vs2BWWr73uNcbTpTL2ii
	p+5CqxsTfstgdCdFgPYlLVLFPg3V0F/0+iAGe9x8FjWb1PH2lv4GeBCT+Ztt7gP0MVOoO+jDnLo
	SDtxhjfX6bJJjr+T1nh5vCDbN95BUah1bZgqwY19R0xVf4+In4c84fHSQe6/Y+Y0X1iPpopPCnE
	PB99uvyz4o5U4IW7ZUi/ruOtESl/uf9u6CNBbtXi1qUMrAoduKmsBKcsHULWOWJHHaaIHEluUNM
	eERav44czyBMn7y/kufVWJPmLhKeeARJxO7++oQ4iETO1p+RZemF/H0m3tN5wdycp3cRAxOUjAH
	gvpcX9D79rW41TEk50ZH3OqzvdrbgH28t9JOX/R/oGU86hEWT6EQz6e2Bm8eEj0uo3x8CrseQm1
	3Gk2mM6QbjyQJIiL9iScVcLm997bko6fVDpoa2hpnjKjdIoueMMtzTL23S/lA86LNWlxP3qfuyL
	wfQkYY6ZH4k3AGh0Nb0Vk01AGOEk5MzqVo3K2YZDCTwx0pU+l7D08OtgNZvSpIJZCU3ngDPW9Pt
	BoKBTCDPzLzabGLicQzU/ApXSHDWdopue+Tv2FApNaUqbsTav0PYgRqt/PmX6I1zzaQbdeh1VWq
	WKZDjAZnddkW+kgj/+DE41YiL3GAtrznVmiA=
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr228524225e9.4.1798279061574;
        Sat, 26 Dec 2026 01:57:41 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm156045905e9.0.2026.12.26.01.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:57:40 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Fix inverted boot snapshot instance check
Date: Sat, 26 Dec 2026 09:57:37 +0000
Message-ID: <20261226095737.517185-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

tr_needs_alloc_snapshot() has its strstr() check inverted: past the first
entry, listed instances get no boot snapshot and unlisted ones do.

Fixes: 9c1c251d670b ("tracing: Allow boot instances to have snapshot buffers")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_snapshot.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
index 1d1edebf6f3f..dcbf1d13fa97 100644
--- a/kernel/trace/trace_snapshot.c
+++ b/kernel/trace/trace_snapshot.c
@@ -1044,7 +1044,7 @@ __init static bool tr_needs_alloc_snapshot(const char *name)
 		return false;
 
 	sprintf(test, "\t%s\t", name);
-	ret = strstr(boot_snapshot_info, test) == NULL;
+	ret = strstr(boot_snapshot_info, test) != NULL;
 	kfree(test);
 	return ret;
 }
-- 
2.55.0

