Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351051;
	b=KCNO93N0jYuoiskwpOnWoaW5kCV2hY6nuMYaQYa0W7gEzOsCcXW56VBQmJYCq19Hdnn7
	 R1pD2DV0i9PPQBR0WY3n14MlwvNaReHc/8r2Hbluaka/XH2lg++3nomkUsDMLAvR27SFu
	 lZuRkz1J2CHpEpCjBblaKrUx2FOc7ruQt9SDEg3tvmiLegftGvQ/6WKLkpnNmoHVNOsda
	 HvuNJhXkTjNnRVIOpGPVyQUb46YFU+sipn0OkWVbwHEdpe4g2vohEHgRCZBYfMkJO5cjl
	 XX5RM7Fpz5xOjf7mLJH77FR29FCh+3ctrpmIdXUj/1UI64b9Bd0+Bvjk23EXbTm1vRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
	b=JEkUopQ2KjO1LuaTIy2Qw66TbO63IcVAyvR1+sMFz7aaK0iZ3Fq6UlMaSsZcfZ+7HDhs
	 g/7t/36ef4sWKIyD3lr+Pgb2aM1bu4BO0O0SpQRBEBUrQpUMhXrsW8tRf1JrQ731mhJOx
	 Ctk6Yfqdcrx/KSsIclDhY13KMapax7BQxPnNM5Tl5sXa3hu+xVtWoaJTq5yiWAa54KF91
	 X8XGhGs2VioGLrH6RNbLZE8MPU9BnPvT55vXvrTSwPh8BdoFv2LGEIz8GVglMVGCjEXXY
	 EONDJweAsaqFWfbxKaCVJ1sQmi+Tv9evYtYdmHAT24M83dJ8igyl/xBKoWme7CZew4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjAw15uu;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CF3606A321
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CF3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjAw15uu
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f712c0186cso26040325ad.3
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351051; x=1798955851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
        b=sjAw15uubd/U3xSwIeaR/zSjOyVxZ1JeNREyaspG97LZsQenoqsNuZQjV37vz5h9E3
         cnE+ZefngQBjwE1bafGscOnIIxw+E6CvldX9A13+rBH9ycJigy1FYwEPrW5DYPRYUbJk
         0iIiKR/ro0DDm04x3m44SuqlvYubBTEJ2KMtoPlIPsIm1WXyqBvLwBqixu6ZytvarLJF
         LA/WYEHSIR4Q/OMpTvE2olLkq/IOvxyEC46WPW5rUucrrE+cWFI1vn73vmaWKqWgzbtT
         BDpvIjN38lrADTztTlWgEXClnWTKA1e8D6D1EC4Lg2kYpu+bBAYn1djdwNdriLPqo+5y
         2zvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351051; x=1798955851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
        b=wT4SNR8y47bW9Br4JnbRS6KP/CpIlmPL5hNs8vKPCYbady6KGZ4ufDrljMTnKPVpfT
         yC9LwaxPQFh2BDQqiqb+XoMUkE6WVN4UcwcfkxuJL0NI62Q/bv8Qr2ZG7b/KYNZgFnb4
         +uZSQeCZUkqbisF96tkJ+Do34OYKbHZnhYsPlHmH5K/hi9o9cEIbsO8DpvwCnSXEcp0X
         /HCz2O4vAy/IBS2obRuZXbe4tdrSPuhoJFxgFoq6ba8IG/XJ2be4wYjDNkSn1JElKVPu
         GZPGa+3q/xTa8sLvu6ZvltjcNM4nUbxQHnX+r2xp5kQzMf/VmJRa5+LO6FDRSZ+haqTA
         QOrQ==
X-Gm-Message-State: AB4q+uGpVNZbXZUNejx225dRoqNUhpJIAG7FMA2aoqDfm153ih041AVj
	KpwV7/WUGNBLpCPYhXjAM0MtjeuOJUxAXJ6HH0cITfRFx1q5hJMulLOA/NuzpDFx
X-Gm-Gg: AZFdTZc1o0qX8LC6KYIgcdqnecfCejObVWWffsvWzIAdYzv60H+C0wlAmLAiUw/Pawl
	t7wqsIZFHCPQ1/hh50tQLcNrghkKoWfrcCuY4x1aFtKJHdIilt1vYrIALGpG2U6SOzcec3H/PUh
	UMmpADOzK48HFUe6QnoUps1/oYSCkiDDgg7zh5GXdpAAe1N/gRWRK14zLeE1mj/3Dt3fFO6X8NL
	LQa9lXT/H3TQrQMWdw8swLAVSaHgOtGiXpCEQ6lqnwLM+KHM0P6aScLJtgG859a00jZrUoT2Eir
	db6LqzXtGd963A9BBo9Md/C6znF9wgUES88+tWiuoh+mbfRvvLpYMQAoDoht0F2zxJUoO98weLc
	SDy0VnsCby4DiLYmPihYzu6u0m1M6WWQ/F8hEpZyjhpwL59Y1MbI/uZWkFv+CNh6XJorwDV3lUX
	7tHAQKj/T2HmyFmb1xU1j/bzKN0p9wJfSDqsMuEZflLJ1GauqtL8jaipf+/sUiuaoFRTJfW53OE
	UyQpjPnACeQatpED/u0WL1SkJ/TNubVd4HLLHocwjswhANwpSALm89o0GM43O29spyu1HWFoaZZ
	1HpK6hinmbbJjAPdFuhku705qyTvjGQ2HNKflkCqMYs+e8Rt8v6FczQP4tiPyC9V
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr136545925ad.36.1798351050760;
        Sat, 26 Dec 2026 21:57:30 -0800 (PST)
Received: from [127.0.1.1] ([61.173.158.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm133987875ad.57.2026.12.26.21.57.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:57:29 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/3] rtla/tests: Test the -d/--duration option
Date: Sun, 27 Dec 2026 13:55:57 +0800
Message-ID: <e260b2a97dbb068a23c116734ed2fcfe6ab86d49.1798350957.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Add an explicit runtime test for -d/--duration to osnoise, timerlat and
hwnoise.  The test timeout is 10s for a 2s run, so a run that fails to
stop on its own fails instead of waiting for the usual two minute test
timeout.  Combined with the cleanup check in check(), these tests also
verify that the duration exit path removes the tracefs instances.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/hwnoise.t  | 7 +++++++
 tools/tracing/rtla/tests/osnoise.t  | 7 +++++++
 tools/tracing/rtla/tests/timerlat.t | 7 +++++++
 3 files changed, 21 insertions(+)

diff --git a/tools/tracing/rtla/tests/hwnoise.t b/tools/tracing/rtla/tests/hwnoise.t
index b53d8d440fc5..21eae115e8fe 100644
--- a/tools/tracing/rtla/tests/hwnoise.t
+++ b/tools/tracing/rtla/tests/hwnoise.t
@@ -7,6 +7,13 @@ set_timeout 2m
 
 check "verify help page" \
 	"hwnoise --help" 129 "Usage: rtla hwnoise"
+
+# Duration tests
+set_timeout 10s
+check "verify the -d/--duration param" \
+	"hwnoise -q -c 0 -d 2s" 0
+set_timeout 2m
+
 check "detect noise higher than one microsecond" \
 	"hwnoise -c 0 -T 1 -d 5s -q" 0
 check "set the automatic trace mode" \
diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index d196e72c9b24..c7ac5b0a952f 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -9,6 +9,13 @@ check "verify help page" \
 	"osnoise --help" 129 "osnoise version"
 check_top_hist "verify help page" \
 	"osnoise TOOL --help" 129 "rtla osnoise"
+
+# Duration tests
+set_timeout 10s
+check_top_q_hist "verify the -d/--duration param" \
+	"osnoise TOOL -c 0 -d 2s" 0
+set_timeout 2m
+
 check_top_q_hist "verify the --stop/-s param" \
 	"osnoise TOOL -s 30 -T 1" 2 "osnoise hit stop tracing"
 check_top_q_hist "verify the --trace param" \
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index 34f59dc1336a..fe53950ca58a 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -24,6 +24,13 @@ check "verify help page" \
 	"timerlat --help" 129 "timerlat version"
 check_top_hist "verify help page" \
 	"timerlat TOOL --help" 129 "rtla timerlat"
+
+# Duration tests
+set_timeout 10s
+check_top_q_hist "verify the -d/--duration param" \
+	"timerlat TOOL -c 0 -d 2s" 0
+set_timeout 2m
+
 check_top_hist "verify -s/--stack" \
 	"timerlat TOOL -s 3 -T 10 -t" 2 "Blocking thread stack trace"
 check_top_hist "test in nanoseconds" \
-- 
2.43.0


