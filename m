Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324437;
	b=wpSRJNiIu2Oo5/u1z7bJUDEtO5DDuSMkWfMVnmQp46W12wMUN+NuQV81v31gfr9OBzYL
	 ASZm5BL8hbDCgQqzll1pkP/T93RwYssNe1Zt106wFMMx5WUhfmVhJpbucXfGCAL9meZ61
	 /1aptAGEvbo6OAr4BbxcUOTvny0IhwWuRvG4tfqRJ+jzok9bxamXSWrPCp3sfTpQcMGI5
	 KoSafLEOf1gRS2YFJWPQ0nU+NqKNTM9nyEON1Sa0eKofkHNO8fuArDOc+drEWw4bpbsD4
	 2pk8yVwO9fgY+CVSb0r5ZuQRE8U73N2R37mgsGjoFlvelPuROK36FacVUV1cJcZ62lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NqK2gBHPJyRBn2YxjY64rIjFbE1l6YT1GEbm6337qOc=;
	b=L+zrrugx5uOdZH3QydwHl8mODYP2xmwasT4O8GqY4w4wSoHtRxGmvv5pXL9AeT9FOuFz
	 H7Z6z5m98Sp+Zy4k4Yh9IWNLNio/GSwrDsJVbl/Z9CldcVMZQFySekl4mWeMGC72Wdd+0
	 eZeuBBgkIDLNWwMlxx1AcZ5x1KbSRHyD28mFd1yl0UMKDen8MYDt4XqRkIdevx1JVcgXK
	 FNULg5HIMqcOBXB+HBO9p7AtBRZJyU4YAv7466QV/LjC3VJrRlBYDLQbgd9Vqjqc+DzfC
	 VaWqEF/GOB3T6o9tLUW3gfOyQbNb3f4wBNGx/1wbPUvfMXtOA07ulR23gI0VSCRDp/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UVfAKJlg;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F3060A5BFE
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F3060A5BFE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UVfAKJlg
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb6bac1e84so817595e9.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324436; x=1796929236; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NqK2gBHPJyRBn2YxjY64rIjFbE1l6YT1GEbm6337qOc=;
        b=UVfAKJlgEJsxmt6pFNvB1DtR02KdjeJI6ooxvg56+KzdHSoVQ8j7JHrzRfiGkXlz/i
         vuM/FWx0kbxF7T6OB+R6P/mKS0EHQ1aE9yT4KcedCS9AY3/BQhxtB5fTRqrDtPH2smPG
         YVyX0wod7iKoAYHpgZwIbQm14MH8KrmpzEzEWvR+Y6n9tgAzVZt9+RWJgccIM25RiHos
         NjWVBMT/ZD9M1YaYVOH6Ryl892aibWAUbLA2CkjH4UG3ezyquG+56k5eiBfybKBuyu9X
         4f6tQs5b+JjvaiE/LQsQ0wJumpb6K2/F0//a/BCAQR5vwb732+Lw2ZAB9q+4A199f8Na
         WBSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324436; x=1796929236;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NqK2gBHPJyRBn2YxjY64rIjFbE1l6YT1GEbm6337qOc=;
        b=RscfEsR6RLvQsfer+7nM14kUJu5Qe4uxIcEYnj3ECGDKO7Ge5uW4dTOAFaP5Br/p9A
         vssefdpCwk11FEmcaWdmLPrKMTszMVdQCARJsHW5uRG0Qe9kxDH7hT0J++gaxjG6yZ22
         DqYiky6v3yc8Ytu59ajTRSME+Rq925w9NvXWJAn7QdTK0aHI6UtwWzhikkJ8SK5d/Hxk
         Z7CZII6RJxzWq7esfJT93o/2t1AIJDED2PXdTGS3bmy13kMOYhIhSLnPOvloKB1UcSXY
         7I6mL+bCT79S7mBgpqRFC6Ysk7h9iVV6mNJycRx2wd91aOron9tIcClRO0mQOUxhrPS8
         lSjw==
X-Forwarded-Encrypted: i=1; AL+hErFkQABOLp1km86b/iYW3FpvDBPaQhR9ATVnpxwlZFjpzFl62eJu3rZcY1QBYmpWJTNNEWv3Pl0BS2pGpMpm7zc2MOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xA2oWRdQ1lAgT4Yl8rDbzHZm9+NQMeCdv1Cqrqaw49vspkoLZ
	L43Ic90UUG+TOr2/owK13MFRHFLltnWDZ3iZW+h/tw0tt0ONpV/F/GclSp1UXHW+1sE8T2CtOwu
	4GZynBJL8e8kBTBjyh7/Fcg==
X-Received: from wmbgz8.prod.google.com ([2002:a05:600c:8888:b0:4b2:2ec5:89f8])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr894581375e9.16.1796324435527;
 Thu, 03 Dec 2026 11:00:35 -0800 (PST)
Date: Thu,  3 Dec 2026 19:00:07 +0000
In-Reply-To: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-20-vdonnefort@google.com>
Subject: [PATCH v10 19/19] Documentation/kernel-parameters: Add trace_remote
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

The trace_remote parameter allows configuring a trace remote on
registration. The syntax is similar to trace_instance.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 .../admin-guide/kernel-parameters.txt         | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 176648941aec..d000bd5ed61f 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7848,6 +7848,25 @@ Kernel parameters
 			See also Documentation/trace/ftrace.rst "trace options"
 			section.
 
+	trace_remote=[remote-info]
+			[FTRACE] Configure a trace remote instance at boot.
+			Format: <name>[^option1[^option2...]][,event1[,event2...]]
+
+			Supported options:
+
+			dump_on_panic   - Enable dumping the trace buffer on
+					  panic.
+			dmesg           - Redirect tracing output to dmesg.
+			buf_size=<size> - Set the trace buffer size (e.g. 2M).
+			poll=<ms>       - Set the trace remote polling interval
+					  in milliseconds.
+
+			Events are a comma-separated list of events to enable.
+			If events are specified, tracing is automatically enabled.
+
+			Multiple remotes can be configured by specifying this
+			parameter multiple times.
+
 	trace_trigger=[trigger-list]
 			[FTRACE] Add an event trigger on specific events.
 			Set a trigger on top of a specific event, with an optional
-- 
2.56.1.915.g69d5ec7298-goog

