Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352318;
	b=PI1OFMs8On8SBk46yYxBtZbLgzmQjME9GyGQ5aEHwILKj7M+bWqFGOM531uqdwovr1V0
	 FY/FwHaqoI/UgtA+/z1qq8kptF9id80rBmPgMWeKiOueVp6gyU+kNKCXhGEAvjuLLHI6v
	 7XTfHSQ/GlGWfE8rc2csmUopfj1Q4Lm2q79TMAr3FDyHQurVT7CQimWN/ccCsJbaBAK10
	 3xUT6UVQvnhmBi2U1tBSyONtIX5Lh1G8uIKkxWf+l75J3tWdENR+N/Zx8OtVZtqRsVFVE
	 P0ZK/t4rUpcorWOt4mxGm7kPCnBYh4v1McfJoZgv0WUYObOUyltBj5sYXWbME/IVL5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
	b=whctr6MEe4hqPeD7N4YI7t1b4MDRgdCSjy8hD6lD8QozCG5+2eUUm9yYlIzSoxELM/gj
	 oX7F1o+urx7QSzwmuGXNcgKO6zAJBSavEb5V8QI9l1tnWRovpIURBywiBO2/dMa1emBul
	 S46m+xN37z1N6YE6RnlvtjNhA1Mvd/dt5juRMfAdKSMx7zR4Mh9bvPSOhlEsgFJVZhqgp
	 2HR04hQ3L5Hv7BsRM8OPclJJdlQH/rhKyPFr0et3tX7ybCbriubgfPcI7sVDYphO1URZq
	 QGWFDqO4fmxyWT8A4NYo95qvUg1hKPJ8pE8iICQeu5BoY6PR29IjWL36R1pIazw9Vpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6uhivT+;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5DB606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6uhivT+
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1806208a91.1
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352318; x=1798957118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
        b=Y6uhivT+ksqySrqAPseq+uvtqcERmpQ0EvavjKUfDwJjwdolx5++QLQPnhCWd3kgLS
         juRui02MJsO46GQ3HWtSafaIRY2cPCwFpdSG7CCfFK2nXKGbWTMinwsS45spVSiAiIsX
         lDMG4CiBAeZYO1stC+kWvdWIxtNR75ECo3vjnRErCy5WYoEYl+vk0CStp5nDUkcJX2rg
         vBoEGNe7o5lX7Q3hnYu7ALs/4J35K5fejx0QHgpPbNc7iMMAXXWaUfUEDVMooR9LQ2nB
         KNhKus9ewuWjimT3YsBFRwwf10M5X46T7MTh/U2SykCAzYbQkObrRFY7znhZ6kSfYMZ5
         6CBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352318; x=1798957118;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
        b=yJ9cKNSPfeM1mdCJBK0oCvQN4PM5FMRQMxyVjznRM+L3Q9fJ7/f2gSxtbgQ3shmRin
         sXOJ+k5WzTN3mzLOdj3gaJG+ZVfjOQghyMH1QEkXGv+u/Pp/CdT6n1UrcrjWoFNmyorQ
         iY3H88NZVKN5N/YzJpkHb1Yv6vnnEDSmFOEc9wMvwXEL0P2qXTC0sgvYLYarlT4YC5pk
         NLZ2gwZEWD3ROS3zfRvp9a9Y0k15gxksBjG6NXde+2fHlxrKlxgWYGVrNWXGETtfY8gZ
         5SHR9BrK+Htjh4K0ZEHzoMHqzApLLYCfVipHQkbjtnKYbGYovERrWTuhPlviQ9d2/yCF
         2vIg==
X-Gm-Message-State: AB4q+uEeEqssSIY9dgWJW3AR9DwAwrG9i6cCm5ekEfk0tmt634hoy+vE
	/DYpQ7DoHrHyi/FjcWMnzCUvSLLsmfApF8oIMyzSyelG+Cn1f8bmRFflMzzfKP6x
X-Gm-Gg: AZFdTZeLTl1NXD+FFLNVO+eUj58/J9IvOkZkjxAWrpJAGBO7jPVb2ZFi40/a4XopM1K
	xyrpFpwr45xpyDvxiW4cK6a9FVLwxxLixhhjCc6dg4tX4BF+CPYDyBp/sge04H+5Y8Rpx55r2G9
	V1inhUYPxSWjEiF4OV8pGbWaN4LcfdnE7A/w4jD2CuizRLY3mjQJEZfm6cndkeegrd06Snqv3TN
	LFHsV5lE0uc4XN83UHtCFcmwGzVT0yIGArCPhWGJZmA0UQLyvLSGOqQ0YewcYwmPi8G6hvtXUSr
	y33Ml5YZo8yxCdtkE8OxQ6NSZ6W8lmJ2R80lU8DZTeS594fNkOdIz/aVI/aopV9g2sOsGLPMKdb
	BX/kIKXIj51P8cuA5So7B58QPusXhMIPPVEbLV48O90ecSfbscNejF1MUrA1iHFEZdBtyB5t0xc
	5FoFKgsaj7FUB6rYi7sCCn1DcvHFP8taDNx8/3X2IsIEej7rNsYhGwmULjpxwgZFiSIjm2Aq72d
	bGyKSg2XEJ/hudzGVp85LZ/8W16zrBFk2vTSRntXR0DqE/2v5khEvJ9aZjPWMOtdvZppzH/J8/H
	Y3bKT59cFBW32qAJyS88cqjzS3N0PfID5R6JMM8tBCGGbfe533E/RS3YLms1pkM=
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr5333116a91.56.1798352317890;
        Sat, 26 Dec 2026 22:18:37 -0800 (PST)
Received: from [127.0.1.1] ([180.154.13.193])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm17555572a91.4.2026.12.26.22.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:18:37 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/3] rtla/tests: Test the -d/--duration option
Date: Sun, 27 Dec 2026 14:18:00 +0800
Message-ID: <e260b2a97dbb068a23c116734ed2fcfe6ab86d49.1798352280.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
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


