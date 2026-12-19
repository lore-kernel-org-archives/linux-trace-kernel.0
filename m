Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661737;
	b=lDaUps7an0UgFaEQ393i9CKh16vGlnhu5BluD6VdOGb5P+gbyc/wTe1r7KEjzhLnSX9i
	 kq0/ejYN59kwzWvQwUBPRA2H76OUbkj1p594mci0k5mO6xzXlku6yoFn6fCO3uHE+MBlN
	 rbNUyuunoMbKQOcy1lZluu7SdXvT/YH23adBjhBaH+eGi9sHce0SFmmTBR9m33b8YOJ09
	 0bBckIQMo7F980BtViSLvKUrnMN+z3PabaRmpqg3rogBNBp/v31w2y7SzNUorVpcAsGsq
	 XkCWgLZknKpmNNG81VKQHvvjG/DJr9StSdLRkUgYvZA8VuCfaEiLPJZ3cv78yeaXGRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MKk3aZiJBazlI92OUj8WfRW7IzbPsRPajF8yOCymI8M=;
	b=Hiwqody1pAugj8cjbNu2PoaqSHF33vVPFFVl01UP8hPWxP/CYBx4lMSptKxIX4Gxz5r2
	 ZJnsfQ0hF6gPFdFb0usrwd2V2/4dH0qG6vtFtT1KzcF2oyLH8jXGt+WD9PFr8eunMuaz7
	 zXiJkUNFq0+HAsHwoAYKjkkWW4dX9F2FT/RChv3oLgFrkJTScQ7M6u25RsuFkiWZ2RsFH
	 wntcewMqnb0eQEaQB1yTSu3m/HtUZ6Fz88tii62598PfyNyBsECqgPQ9j2kSviso6uPah
	 FkDa0KpRxs4TBShVcNDKexaDtTgDitO7WSObzsxhjIOj31Amj12o7nAVfxMGfVlBQ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gom+ssEO;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBBC606A32D
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEBBC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gom+ssEO
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f55f911e36so9373485ad.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661736; x=1798266536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MKk3aZiJBazlI92OUj8WfRW7IzbPsRPajF8yOCymI8M=;
        b=gom+ssEOErQ56sBqf63j4BlGEXabCB6yFTYvt6C06OZiZKrPJWen7sKV39+4YIRU+z
         CRR0ujuPtKSlVHRymkAH2KoIzwCCAiSEUQV4B/sasZR2lOM4YM5OTKSemZ1FU/6XfjJG
         Ihv17U7GOadFh1UMcghygW6MC+hPVCrSO/s7phSFfgcOhHzO6+OYATXTLyg9MFqSq6gt
         9sVDxBFLu9ig65DLYeB0IUSy7om5SctIETU9/mLP4ghk6mYfoOlR+mciIBwskHXFYw3B
         nPSu33zahF1ExcNdLOHQlhIEEiHesaF6cP4da3QB8K1JmNOxhZW8ouN6SKDsJczS9/jg
         kpAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661736; x=1798266536;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKk3aZiJBazlI92OUj8WfRW7IzbPsRPajF8yOCymI8M=;
        b=THWORWlH1Av7CJe4//lK3p/vJnbeXq9nlOf4eszB8Xq8622LcvRyDdjgutulDDNo9C
         5w55EXDSPPvLswdgVeKjI9ZNwDrbbYcv+L9BYF3oJM98AynIYeb/exKn7pO/NUxW+GSY
         /Z1l6l4ON4g94GPIMySxd34q4r2xztKD/F9KxjbAkOtRWm39oF2hwzLH61LXQ2lI29ki
         wSkEwzF/HmIxfiBW9byFW4JDQBrU1YVcn7Zyj2+86Hnp1+ha1klAJTrGmu//gfKjblDF
         dJeMI+Smsl6jrbiKc5Ty7sYjbn30M7e9MYkyQTcAGB6acUM7Ax6W63erMawGA9z19uqE
         2tTg==
X-Gm-Message-State: AB4q+uFBJ3JjAfx3prciCBwGZXmI30Vx/CGubZ3MlAUmsFqK+/0Kw3yE
	W1nHEqH8jajqetHAgv6ONxgis0dEmG9kW3JHt590U5SivlMmzo7s6WA6xC8tiMDJ
X-Gm-Gg: AZFdTZcvpdlMB5+tl58B0BC2plgXnERDuoAFSWYuW8oyARUN+xNOB6mHQFQHsLT0hme
	l7ULiwxksCb+7bebL8+nnigZYohnrKk/wxwItHSnxIxS/JJtptjclnj5XpBf44V9RRLS6gLfwGy
	nrEkq+mlHJBK8+eVoEWMJMGd3L9S/Sqfl1wfOTmWEXozVrQDvFHILBcvD1hGrRXrY58kBiAItr5
	5Ju/ed1JKIDR+4fysijTn5reZAwgPys/n+lGX7DXmFgYBQyiYlaknKHpV4P/I0Nn9OSpjqz3BS+
	oA3E7MO57qxRePjAHvpW/7UkljJ1WN1XevDoKWQwMH0vwBRl68xvgLWesJ1rYVvOdPG1AtPCKPU
	kn7yrSXLY2jnHwmOAsVoxtx21givmevVBbilwlaA9OdydZHZhmfxRCpFEz8LxWI4REFvy8YDsMM
	BgiR54hFZhOO7sf1fWzJ/G9U2J87Zh1Kn10zNzU8HZabaUfuSRrI96fIFcHAEzeWPXTg7HlP3CP
	GSn+yVJl1CMEZM7aI5chXYasmQwdCJ7XBQr+M+Wlzvb/P46iIMIstsaFlGno8zWt3EGtMXYU1K2
	sLAvts0aK8aShGbxwE302ENIhYtgMcMKdvDwZ7C/iR2Z4XyiQSNWGS0B6JufrA==
X-Received: by 2002:a17:902:fc48:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f5805b4ea6mr13863745ad.0.1797661735899;
        Fri, 18 Dec 2026 22:28:55 -0800 (PST)
Received: from [127.0.1.1] ([221.130.58.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dc98sm5121185ad.42.2026.12.18.22.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:28:55 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/3] rtla/tests: Test cleanup on SIGINT and SIGTERM
Date: Sat, 19 Dec 2026 14:24:47 +0800
In-Reply-To: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
References: <cover.1797661487.git.chaosheng.qu.linux@gmail.com>
Message-ID: <54b7954622ab517f4099b31ab4fd091f5baebcd0.1797661487.git.chaosheng.qu.linux@gmail.com>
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

timeout sends SIGTERM by default, which rtla now handles by going
through the cleanup path.  Add tests to osnoise and timerlat that run
the top tool without a duration and let a 10 second timeout stop it:
the SIGTERM case uses the default timeout signal, the SIGINT case uses
a new set_timeout_signal() helper.

In timerlat.t the tests are inside the BPF/tracefs loop, so both modes
are covered.  timeout exits with 124 when it had to stop the command,
and the cleanup check in check() verifies that the tracefs instances
were removed.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/engine.sh  | 4 ++++
 tools/tracing/rtla/tests/osnoise.t  | 9 +++++++++
 tools/tracing/rtla/tests/timerlat.t | 9 +++++++++
 3 files changed, 22 insertions(+)

diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/tests/engine.sh
index 1cbc7b9f0..97114ca4a 100644
--- a/tools/tracing/rtla/tests/engine.sh
+++ b/tools/tracing/rtla/tests/engine.sh
@@ -179,6 +179,10 @@ set_timeout() {
 	TIMEOUT="timeout -v -k 15s $1"
 }
 
+set_timeout_signal() {
+	TIMEOUT="timeout -v -k 15s -s $2 $1"
+}
+
 unset_timeout() {
 	unset TIMEOUT
 }
diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index c7ac5b0a9..3c93bf4cd 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -112,4 +112,13 @@ check_top_hist "with trace output at end" \
 check_top_q_hist "action with no threshold" \
 	"osnoise TOOL -d 1s --on-threshold shell,command='echo BAD'" 0 "" "BAD"
 
+# Signal cleanup tests
+set_timeout 10s
+check "cleanup on SIGTERM" \
+	"osnoise top -q -c 0" 124
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"osnoise top -q -c 0" 124
+set_timeout 2m
+
 test_end
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index fe53950ca..c46ca7e92 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -166,6 +166,15 @@ else
 		"timerlat TOOL -T 2 --bpf-action $testdir/bpf/bpf_action_map.o" \
 		1 "BPF actions are not supported in tracefs-only mode"
 fi
+
+# Signal cleanup tests
+set_timeout 10s
+check "cleanup on SIGTERM" \
+	"timerlat top -q -c 0" 124
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"timerlat top -q -c 0" 124
+set_timeout 2m
 done
 
 test_end
-- 
2.43.0


