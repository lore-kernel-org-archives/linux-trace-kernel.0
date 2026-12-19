Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661685;
	b=XHsiJ0Bk3BUjXVfYO40KoVM7TXGApOrl8/jMloc4p5P/qLW6hBol6YzqlCRiAmOwb7u4
	 CVv37eOZWCCooepUu5Q5QcwOpbaaQkpcdZuatk6WBfUBO3lmUDCkM70HMnd7i8jCgtKH9
	 RNqqoSxjxUlLyuacYPCrFFllLm4aycVjPelkcuXYmqOh4gkR3vGIpdk/dWeou1tXJ/kK/
	 1EhD8VEpQG+WUneWvg0htHvX7wabEfUxdXoOx+WclgEI8CLa53WNc6eOfPnczCSMx2uSG
	 dTNmki5n5nwdt89LS1oLppBk9CB9M0lYr3fHyg9wOJIDBpXlm3YQW50Oti5LtLm9aXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WmoC9xj8It23QhHArfBNNLWnfCe6805tItfZOzF3GLM=;
	b=JBaruWatBHZ5hpn8gETR3CNBYryHV8B7/8G5ETf+/QvqxeCcaGrq9QrFMbURrSrcIh2S
	 uyI/ueDyAqA1+3+n9H95rizSk3TaBmY2lxyzjj3hZ+ZNWPwfyEZhyn8VGToQQ+kRGHwkv
	 ptVqm3/x4W5VUB7rPhOiUs4cg8d+mvdEHRTmpIjIV2D9dBdNBGFGycjkiprBDCDGigHGU
	 lDP98kBAXqSPYjqiBKTcyvA8mlkP1Jwbi96RqVbOCZB2+7HiVvaKzjfYppKnl/6ldo6JX
	 5QPT6hyUgLnq1uL7z8VMgIVrFmv+HSOHgqatyeNBkOC3uHccQJaFUWaUDOG7OSv9A6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8drbZlf;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FA2606A32D
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8drbZlf
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2468a852dso68491b3a.3
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661685; x=1798266485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WmoC9xj8It23QhHArfBNNLWnfCe6805tItfZOzF3GLM=;
        b=K8drbZlfW9X7/qwI/OhGm/qQ1nI9hKl1nWInhaoePzimr2Qflq+tddMAleMO190mZS
         C2mfjyMuSLiQS5cGG9nwm6/iySqV4otIJ0CQ32oOBoOk7DVRDm97+onrf/0B8TCIMKkW
         l9lLdtqq1PuK/fIF8WeWliOGq1kxm3YKQhqWCRY1zpZhGbFdBQ+z60O/2nEEBXV6PN/E
         fn7E6kUf/EorG4/osoDPSXGOH8NIrIdoB9X4JmqtGQ9FyznLeMDePZyjZl49WM6Jcvv5
         nvB0nUltFnt7sLIOPraAJffcamP7GWaQD5Z5JhYtFBKzPQSMB251/9lMTV/v6A89VSre
         9lhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661685; x=1798266485;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmoC9xj8It23QhHArfBNNLWnfCe6805tItfZOzF3GLM=;
        b=zndZP+yYOxeREwyipR1vp70MGgbAfXB1zgK2hIjMcYhHXvFpSPwi85lEm9rynZ3VJZ
         pR24FIwYN4izJ2V5GJqGVPP0FN+4Y4oB5mvZ2iJlc2F7epXC0ZZqYVnXRfcwFOSD6pIa
         Pb28c3M8+Hdmk2Ji7Q4OgzrpAiLODJQwub9qErQcmw3nCfhwznr5k6UmaGCfYy/mkp4u
         CKLuGJUTNrxvT1+dYi9X/gaYj2w4sDWDHz+MIsecUpWauXNWKyPtBdbjyygsAujkAzeF
         fwGgyzDZ6/G7g/utu0VBtlf+SlDPD0vVsJ0rNRgi420vqjBKIYYJcR82qu9mkT/kOO1l
         uoxg==
X-Gm-Message-State: AB4q+uFSzumES2BYjTCSyJJHxt86mZPloj1YE0/Mes3EqGT1w/aGb3dr
	TBecb6HNUQ7ISSG5Ladvrg5RfBQAgRayuZ69NFo9cylbTfZKvra7ayhgrk/3V+0Te6g=
X-Gm-Gg: AZFdTZcL3DSjvU1Q8+si4NEnsuYpjNFBsTuw5Ag7CUKTr7GQ015g4DD0ki/oqz5y1HD
	On06NqvEntkKpuci0W3qshGtk4LRliaVrLMygMKUxnnp2NzCgQcI/IzFBUxrBupnss8bDqasTB0
	SVTIM6P+BP6V1fdKZ0Dg63VCrbSqz/eHWgdrd7R31PGHiqg6E/bro38iG+TFZxm5bPqRN1DSxkh
	F7qP+x/MBxU3xzXXt0DJ0cq9K74YOGL6muqNdbTdQdJRzY2tXkBKKRS65YevsIGpqdRlGiSBl0Q
	kru0HSMzJ/noyHZMRkdIIJwJriuDMYqiqG31nJLwKaIfDtVIeRYdV71NvLYxlOXJJJwqqN24Fue
	sSJ+gNZrpenWMCdxiPmwgAMX3pUYDx0/lgxHnwtM6pzCNXp0VN8eTUzo8DIZAaHs2xyJ2Yqx/xg
	PcURDI2gtwfqqCrSvWY+tZgo5tWsOORFZ74Rjv7yRbD/w2g1H4xBnaOEc8v0XIPIpqZWb54LC8t
	Df/ylyd8eyjQaIS/BG1JDJEodAVbe6qxPNo2GcqkckBeo00odHr1E4V4DTrbOAnSzcS73nebzh7
	r93RQU0iqcSRMV7MWECqgmSpEfqVOUxT8d5ihdURuhQudc+pnxh4n2//V98Vjg==
X-Received: by 2002:a05:6a00:8f0b:b0:8e0:5b4b:309c with SMTP id d2e1a72fcca58-8f246dad134mr523212b3a.44.1797661684660;
        Fri, 18 Dec 2026 22:28:04 -0800 (PST)
Received: from [127.0.1.1] ([221.130.58.82])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm522273b3a.27.2026.12.18.22.28.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:28:04 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/3] rtla/tests: Test the -d/--duration option
Date: Sat, 19 Dec 2026 14:24:47 +0800
In-Reply-To: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
References: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
Message-ID: <c1c3911f30602e1c9d7993aaf27b9073c373680c.1797661487.git.chaosheng.qu.linux@gmail.com>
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
index b53d8d440..21eae115e 100644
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
index d196e72c9..c7ac5b0a9 100644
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
index 34f59dc13..fe53950ca 100644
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


